"""Occupancy grid built from LiDAR scans, plus a layer for low obstacles only the ToF sensors can see."""
import numpy as np
from scipy.ndimage import distance_transform_edt

from .geometry import transform, wrap
from .params import HALF_L, HALF_W, TOF, TOF_HALF_FOV

RES = 0.05
BLOCK = 80                       # the map grows by so many cells at a time: 4 m
LARGEST = 1600                   # and no further than this along either side: 80 m
HIT, MISS, LIMIT = 0.85, -0.35, 4.0
OCCUPIED, FREE = 0.6, -0.3
TOF_USE = 0.60                   # beyond this the cone is wide and starts to graze the floor
LOW_SEEN, LOW_LIMIT = 2.0, 8.0
SAME_THING = 0.25                # low cells this close together belong to one thing
HALF_CELL = RES * 0.7             # centre to corner
AROUND = 30                      # cells to each side of the car in which the ToF sensors' readings are compared with walls
BODY = np.stack(np.meshgrid(np.linspace(-HALF_L, HALF_L, 10), np.linspace(-HALF_W, HALF_W, 9)), -1).reshape(-1, 2)
# what a cell knows, and what it holds before anything was seen there
LAYERS = dict(log=(np.float32, 0), low=(np.float32, 0),
              low_from=(np.float32, np.inf),            # the nearest a sensor was when it still saw it
              bumped=(bool, False),                     # where the car ran into something nobody had seen
              count=(np.float32, 0),                    # hits averaged into each cell's centroid
              cx=(np.float32, 0), cy=(np.float32, 0),
              checked=(bool, False),                    # floor the ToF sensors have looked at
              forbidden=(bool, False))                  # where the owner does not want it to go (home.py)


class GridMap:
    """Cells are numbered from the map's origin, the pose of the very first start, and keep their numbers while the map
    grows; the arrays begin at cell (r0, c0). Row = y, column = x."""
    def __init__(self, r0=-BLOCK, c0=-BLOCK, rows=2 * BLOCK, cols=2 * BLOCK):
        self.r0, self.c0 = r0, c0
        for name, (kind, empty) in LAYERS.items():
            setattr(self, name, np.full((rows, cols), empty, kind))
        self._bumps = []                                   # (t, points)
        self.zones = ()
        self.version = 0
        self._wall_dist = None

    @staticmethod
    def cells(pts):
        """Row and column number of each point."""
        ij = np.floor(np.asarray(pts) / RES).astype(int)
        return ij[..., 1], ij[..., 0]

    @staticmethod
    def centre(r, c):
        return np.stack([(np.asarray(c) + 0.5) * RES, (np.asarray(r) + 0.5) * RES], -1)

    def at(self, pts):
        """Where in the arrays each point is; those off the map count to its edge."""
        rows, cols = self.cells(pts)
        return np.clip(rows - self.r0, 0, self.log.shape[0] - 1), np.clip(cols - self.c0, 0, self.log.shape[1] - 1)

    def holds(self, pts):
        rows, cols = self.cells(pts)
        return (rows >= self.r0) & (rows < self.r0 + self.log.shape[0]) & (cols >= self.c0) & (cols < self.c0 + self.log.shape[1])

    def make_room(self, pts):
        """Grows until all of `pts` are on the map, unless that would be more than it may."""
        rows, cols = self.cells(pts)
        h, w = self.log.shape
        need = (self.r0 - rows.min() + 2, rows.max() + 3 - self.r0 - h, self.c0 - cols.min() + 2, cols.max() + 3 - self.c0 - w)
        up, down, left, right = (max(0, -(-n // BLOCK) * BLOCK) for n in need)
        if h + up + down > LARGEST:
            up = down = 0
        if w + left + right > LARGEST:
            left = right = 0
        if up or down or left or right:
            for name, (_, empty) in LAYERS.items():
                setattr(self, name, np.pad(getattr(self, name), ((up, down), (left, right)), constant_values=empty))
            self.r0, self.c0 = self.r0 - up, self.c0 - left
            self._wall_dist = None
            self.forbid(self.zones)

    def near(self, x, y, most=4.0):
        """Is this place on what is known, or not far off?"""
        rows, cols = (np.nonzero(self.known.any(i))[0] for i in (1, 0))
        if not len(rows) or not np.isfinite([x, y]).all():
            return False
        (x0, y0), (x1, y1) = self.centre(rows[0] + self.r0, cols[0] + self.c0), self.centre(rows[-1] + self.r0, cols[-1] + self.c0)
        return bool(x0 - most < x < x1 + most and y0 - most < y < y1 + most)

    def forbid(self, zones):
        """`zones`: convex areas, each a list of corners. Every cell they touch is one the car keeps off."""
        self.zones = zones
        self.forbidden[:] = False
        for corners in zones:
            p = np.asarray(corners, float)
            (top, bottom), (left, right) = self.at(np.stack([p.min(0) - RES, p.max(0) + RES]))
            rows, cols = np.mgrid[top:bottom + 1, left:right + 1]
            spots = self.centre(rows + self.r0, cols + self.c0)
            side = np.roll(p, -1, 0) - p
            turned = np.sign(side[0, 0] * side[1, 1] - side[0, 1] * side[1, 0])
            to = spots[:, :, None] - p
            off = turned * (side[:, 0] * to[..., 1] - side[:, 1] * to[..., 0]) / np.hypot(*side.T)
            self.forbidden[rows, cols] |= (off > -RES / 2).all(-1)

    def forbids(self, x, y):
        spot = np.array([x, y])
        return bool(self.forbidden[self.at(spot)] and self.holds(spot))

    def was_checked(self, pts):
        """Has a ToF sensor looked at the floor there?"""
        return self.checked[self.at(pts)] & self.holds(pts)

    def known_at(self, pts):
        log = self.log[self.at(pts)]
        return ((log > OCCUPIED) | (log < FREE)) & self.holds(pts)

    @property
    def walls(self):
        return self.log > OCCUPIED

    @property
    def low_obstacles(self):
        return (self.low >= LOW_SEEN) | self.bumped

    @property
    def obstacles(self):
        return self.walls | self.low_obstacles

    @property
    def known(self):
        return (self.log > OCCUPIED) | (self.log < FREE)

    def add_scan(self, origins, hits):
        """One update per cell per scan: hit cells go up, cells the beams crossed go down."""
        self.make_room(np.concatenate([origins, hits]))
        on = self.holds(hits) & self.holds(origins)
        origins, hits = origins[on], hits[on]
        if not len(hits):
            return
        d = hits - origins
        r = np.hypot(d[:, 0], d[:, 1])
        steps = np.arange(0, r.max(), RES * 0.8)
        inside = steps[None, :] < (r - 1.5 * RES)[:, None]
        ray, k = np.nonzero(inside)
        pts = origins[ray] + d[ray] * (steps[k] / r[ray])[:, None]
        rows, cols = self.at(hits)
        from_r, from_c = self.at(origins)
        # only as much of the map as this scan saw, however large the rest is
        top, left = max(min(rows.min(), from_r.min()) - 2, 0), max(min(cols.min(), from_c.min()) - 2, 0)
        part = np.s_[top:max(rows.max(), from_r.max()) + 3, left:max(cols.max(), from_c.max()) + 3]
        log, count = self.log[part], self.count[part]
        rows, cols = rows - top, cols - left
        crossed = np.zeros(log.shape, bool)
        r_, c_ = self.at(pts)
        crossed[r_ - top, c_ - left] = True
        hit = np.zeros_like(crossed)
        hit[rows, cols] = True
        # beams that graze a wall cross its cells just before their own hit; do not let them erase it
        for dr in (-1, 0, 1):
            for dc in (-1, 0, 1):
                crossed[np.clip(rows + dr, 0, log.shape[0] - 1), np.clip(cols + dc, 0, log.shape[1] - 1)] = False
        log[crossed] += MISS
        log[hit] += HIT
        np.clip(log, -LIMIT, LIMIT, out=log)
        count[log < 0] = 0

        cell, back = np.unique(rows * log.shape[1] + cols, return_inverse=True)
        cell = np.unravel_index(cell, log.shape)
        n = np.bincount(back)
        old = np.minimum(count[cell], 40)
        for store, axis in ((self.cx[part], 0), (self.cy[part], 1)):
            store[cell] = (store[cell] * old + np.bincount(back, hits[:, axis])) / (old + n)
        count[cell] = old + n
        self._wall_dist = None
        self.version += 1

    def surface_points(self, middle=None, reach=None):
        """Points on the walls; with `middle`, only those less than `reach` metres from it along x and y."""
        part = np.s_[:, :]
        if middle is not None:
            (r0, r1), (c0, c1) = self.at(np.array([[middle[0] - reach, middle[1] - reach], [middle[0] + reach, middle[1] + reach]]))
            part = np.s_[r0:r1 + 1, c0:c1 + 1]
        m = (self.log[part] > OCCUPIED) & (self.count[part] > 0)
        return np.stack([self.cx[part][m], self.cy[part][m]], -1).astype(float)

    def wall_distance(self, middle):
        """Distance to the nearest wall for cells near `middle`: the numbers of the first cell, and the distances."""
        r, c = (int(v) for v in self.cells(np.asarray(middle[:2], float)))
        if self._wall_dist is None or max(abs(r - self._wall_dist[0]), abs(c - self._wall_dist[1])) > 6:
            top, left = max(r - AROUND - self.r0, 0), max(c - AROUND - self.c0, 0)
            walls = self.log[top:max(r + AROUND + 1 - self.r0, 1), left:max(c + AROUND + 1 - self.c0, 1)] > OCCUPIED
            far = distance_transform_edt(~walls) * RES if walls.any() else np.full(walls.shape, 99.0)
            self._wall_dist = r, c, top + self.r0, left + self.c0, far
        return self._wall_dist[2:]

    def bump(self, pose, t):
        """Something stands before the front bumper. Where along it is not known, so all of it counts."""
        x, y = np.meshgrid(HALF_L + np.array([0.02, 0.05]), np.linspace(-HALF_W, HALF_W, 9))
        spots = transform(pose, np.stack([x, y], -1).reshape(-1, 2))
        self.make_room(spots)
        self._bumps.append((t, spots))
        self.forget_bumps(-np.inf)

    def forget_bumps(self, before):
        """Drops those felt before then. No sensor can tell that such a thing is gone."""
        self._bumps = [b for b in self._bumps if b[0] >= before]
        self.bumped[:] = False
        for _, spots in self._bumps:
            self.bumped[self.at(spots)] = True
        self.version += 1

    def add_tof(self, pose, ranges):
        """A ToF reading says "something at this distance, somewhere across the cone". Readings the LiDAR
        map already explains are walls; the rest are low obstacles and get marked across the arc.

        The sensors look up a little, so what is low vanishes under their sight from close by: "nothing there" takes a
        low obstacle off the map only from at least as far away as it was last seen from."""
        self.make_room(pose[:2] + np.array([[-1.0, -1.0], [1.0, 1.0]]))
        top, left, wall_dist = self.wall_distance(pose)
        w = self.log.shape[1]
        changed = False
        self.checked[self.at(transform(pose, BODY))] = True              # nothing can be where we stand
        for (look, x, y), rng in zip(TOF, ranges):
            c, s = np.cos(pose[2]), np.sin(pose[2])
            o = np.array([pose[0] + c * x - s * y, pose[1] + s * x + c * y])
            seen = min(rng, TOF_USE)
            a = pose[2] + look + np.linspace(-0.7, 0.7, 7) * TOF_HALF_FOV
            reach = np.arange(0.02, seen - 0.07, RES * 0.8)
            if len(reach):
                free = o + reach[:, None, None] * np.stack([np.cos(a), np.sin(a)], -1)[None]
                rows, cols = self.at(free.reshape(-1, 2))
                self.checked[rows, cols] = True
                # Erase a low obstacle only where the whole cell was inside the cone. A cell the edge of the
                # cone merely brushed may still hold it.
                held = np.unique(rows * w + cols)
                held = held[self.low.ravel()[held] > 0]
                if len(held):
                    to = self.centre(held // w + self.r0, held % w + self.c0) - o
                    far = np.maximum(np.hypot(to[:, 0], to[:, 1]), HALF_CELL)
                    off = np.abs(wrap(np.arctan2(to[:, 1], to[:, 0]) - pose[2] - look))
                    inside = (off + np.arcsin(HALF_CELL / far) < TOF_HALF_FOV) & (far + HALF_CELL < seen)
                    held, far = held[inside], far[inside]
                    # at about the distance where it vanished it may be either, so that takes longer
                    beyond = far - self.low_from.ravel()[held]
                    sure = (beyond > 0.02) | (self.low.ravel()[held] < LOW_SEEN)
                    less = np.where(sure, 0.5, np.where(beyond > -0.04, 0.1, 0))
                    self.low.ravel()[held] = np.maximum(self.low.ravel()[held] - less, 0)
                    self.low_from.ravel()[held[self.low.ravel()[held] == 0]] = np.inf
                    changed |= bool(less.any())
            if rng < TOF_USE:
                a = pose[2] + look + np.linspace(-1, 1, 9) * TOF_HALF_FOV
                arc = o + (rng + 0.01) * np.stack([np.cos(a), np.sin(a)], -1)
                rows, cols = self.cells(arc)
                if wall_dist[np.clip(rows - top, 0, wall_dist.shape[0] - 1), np.clip(cols - left, 0, wall_dist.shape[1] - 1)].min() > 0.12:
                    rows, cols = self.at(arc)
                    m = np.unique(rows * w + cols)
                    self.low.ravel()[m] = np.minimum(self.low.ravel()[m] + 1, LOW_LIMIT)
                    # seen from here, it is tall enough to be seen from here: that goes for all of it
                    n = int(SAME_THING / RES)
                    near = np.s_[max(rows.min() - n, 0):rows.max() + n + 1, max(cols.min() - n, 0):cols.max() + n + 1]
                    self.low_from[near] = np.where(self.low[near] > 0, np.minimum(self.low_from[near], rng), np.inf)
                    changed = True
        if changed:
            self.version += 1
