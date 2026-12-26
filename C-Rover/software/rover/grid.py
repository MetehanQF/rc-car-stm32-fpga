"""Occupancy grid built from LiDAR scans, plus a layer for low obstacles only the ToF sensors can see."""
import numpy as np
from scipy.ndimage import distance_transform_edt

from .geometry import transform, wrap
from .params import HALF_L, HALF_W, TOF, TOF_HALF_FOV

RES = 0.05
SIZE = 400                       # 20 x 20 m, centred on the start pose
ORIGIN = -SIZE * RES / 2
HIT, MISS, LIMIT = 0.85, -0.35, 4.0
OCCUPIED, FREE = 0.6, -0.3
TOF_USE = 0.60                   # beyond this the cone is wide and starts to graze the floor
LOW_SEEN, LOW_LIMIT = 2.0, 8.0
SAME_THING = 0.25                # low cells this close together belong to one thing
HALF_CELL = RES * 0.7             # centre to corner
BODY = np.stack(np.meshgrid(np.linspace(-HALF_L, HALF_L, 10), np.linspace(-HALF_W, HALF_W, 9)), -1).reshape(-1, 2)


class GridMap:
    def __init__(self):
        self.log = np.zeros((SIZE, SIZE), np.float32)      # row = y, column = x
        self.low = np.zeros((SIZE, SIZE), np.float32)
        self.low_from = np.full((SIZE, SIZE), np.inf, np.float32)      # the nearest a sensor was when it still saw it
        self.bumped = np.zeros((SIZE, SIZE), bool)         # where the car ran into something nobody had seen
        self._bumps = []                                   # (t, rows, columns)
        self.count = np.zeros((SIZE, SIZE), np.float32)    # hits averaged into each cell's centroid
        self.cx = np.zeros((SIZE, SIZE), np.float32)
        self.cy = np.zeros((SIZE, SIZE), np.float32)
        self.checked = np.zeros((SIZE, SIZE), bool)        # floor the ToF sensors have looked at
        self.version = 0
        self._wall_dist = None

    @staticmethod
    def cells(pts):
        """Row and column of each point, clipped to the grid."""
        ij = np.clip(((np.asarray(pts) - ORIGIN) / RES).astype(int), 0, SIZE - 1)
        return ij[..., 1], ij[..., 0]

    @staticmethod
    def centre(r, c):
        return np.stack([ORIGIN + (np.asarray(c) + 0.5) * RES, ORIGIN + (np.asarray(r) + 0.5) * RES], -1)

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
        d = hits - origins
        r = np.hypot(d[:, 0], d[:, 1])
        steps = np.arange(0, r.max(), RES * 0.8)
        inside = steps[None, :] < (r - 1.5 * RES)[:, None]
        ray, k = np.nonzero(inside)
        pts = origins[ray] + d[ray] * (steps[k] / r[ray])[:, None]
        crossed = np.zeros_like(self.log, bool)
        crossed[self.cells(pts)] = True
        rows, cols = self.cells(hits)
        hit = np.zeros_like(crossed)
        hit[rows, cols] = True
        # beams that graze a wall cross its cells just before their own hit; do not let them erase it
        for dr in (-1, 0, 1):
            for dc in (-1, 0, 1):
                crossed[np.clip(rows + dr, 0, SIZE - 1), np.clip(cols + dc, 0, SIZE - 1)] = False
        self.log[crossed] += MISS
        self.log[hit] += HIT
        np.clip(self.log, -LIMIT, LIMIT, out=self.log)
        self.count[self.log < 0] = 0

        flat = rows * SIZE + cols
        cell, back = np.unique(flat, return_inverse=True)
        n = np.bincount(back)
        old = np.minimum(self.count.ravel()[cell], 40)
        for store, axis in ((self.cx, 0), (self.cy, 1)):
            s = np.bincount(back, hits[:, axis])
            store.ravel()[cell] = (store.ravel()[cell] * old + s) / (old + n)
        self.count.ravel()[cell] = old + n
        self._wall_dist = None
        self.version += 1

    def surface_points(self):
        m = self.walls & (self.count > 0)
        return np.stack([self.cx[m], self.cy[m]], -1).astype(float)

    def wall_distance(self):
        """Distance to the nearest wall cell; only worked out around the walls, large elsewhere."""
        if self._wall_dist is None:
            walls = self.walls
            self._wall_dist = np.full(walls.shape, 99.0)
            rows, cols = np.nonzero(walls.any(1))[0], np.nonzero(walls.any(0))[0]
            if len(rows):
                near = np.s_[max(rows[0] - 8, 0):rows[-1] + 9, max(cols[0] - 8, 0):cols[-1] + 9]
                self._wall_dist[near] = distance_transform_edt(~walls[near]) * RES
        return self._wall_dist

    def bump(self, pose, t):
        """Something stands before the front bumper. Where along it is not known, so all of it counts."""
        x, y = np.meshgrid(HALF_L + np.array([0.02, 0.05]), np.linspace(-HALF_W, HALF_W, 9))
        self._bumps.append((t, *self.cells(transform(pose, np.stack([x, y], -1).reshape(-1, 2)))))
        self.forget_bumps(-np.inf)

    def forget_bumps(self, before):
        """Drops those felt before then. No sensor can tell that such a thing is gone."""
        self._bumps = [b for b in self._bumps if b[0] >= before]
        self.bumped[:] = False
        for _, rows, cols in self._bumps:
            self.bumped[rows, cols] = True
        self.version += 1

    def add_tof(self, pose, ranges):
        """A ToF reading says "something at this distance, somewhere across the cone". Readings the LiDAR
        map already explains are walls; the rest are low obstacles and get marked across the arc.

        The sensors look up a little, so what is low vanishes under their sight from close by: "nothing there" takes a
        low obstacle off the map only from at least as far away as it was last seen from."""
        wall_dist = self.wall_distance()
        changed = False
        self.checked[self.cells(transform(pose, BODY))] = True              # nothing can be where we stand
        for (look, x, y), rng in zip(TOF, ranges):
            c, s = np.cos(pose[2]), np.sin(pose[2])
            o = np.array([pose[0] + c * x - s * y, pose[1] + s * x + c * y])
            seen = min(rng, TOF_USE)
            a = pose[2] + look + np.linspace(-0.7, 0.7, 7) * TOF_HALF_FOV
            reach = np.arange(0.02, seen - 0.07, RES * 0.8)
            if len(reach):
                free = o + reach[:, None, None] * np.stack([np.cos(a), np.sin(a)], -1)[None]
                rows, cols = self.cells(free.reshape(-1, 2))
                self.checked[rows, cols] = True
                # Erase a low obstacle only where the whole cell was inside the cone. A cell the edge of the
                # cone merely brushed may still hold it.
                held = np.unique(rows * SIZE + cols)
                held = held[self.low.ravel()[held] > 0]
                if len(held):
                    to = self.centre(held // SIZE, held % SIZE) - o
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
                if wall_dist[rows, cols].min() > 0.12:
                    m = np.zeros_like(self.low, bool)
                    m[rows, cols] = True
                    self.low[m] = np.minimum(self.low[m] + 1, LOW_LIMIT)
                    # seen from here, it is tall enough to be seen from here: that goes for all of it
                    n = int(SAME_THING / RES)
                    near = np.s_[max(rows.min() - n, 0):rows.max() + n + 1, max(cols.min() - n, 0):cols.max() + n + 1]
                    self.low_from[near] = np.where(self.low[near] > 0, np.minimum(self.low_from[near], rng), np.inf)
                    changed = True
        if changed:
            self.version += 1
