"""Rooms: line segments, each tall (the LiDAR sees it) or low (only the ToF sensors and the bumper do). Some are glass or a
mirror, and things may move about (sim/life.py)."""
import numpy as np
from scipy.ndimage import distance_transform_edt, label


LOW = 0.12                       # metres, unless said otherwise
WALL, GLASS, MIRROR = 0, 1, 2
FACING = np.cos(np.radians(12))  # glass sends light back only when it is met this squarely; the rest goes through


def box(cx, cy, w, h, angle=0.0):
    c, s = np.cos(angle), np.sin(angle)
    p = np.array([(-w / 2, -h / 2), (w / 2, -h / 2), (w / 2, h / 2), (-w / 2, h / 2)])
    return p @ np.array([[c, s], [-s, c]]) + (cx, cy)


def inside(polygon, pts):
    """Which points lie in a convex polygon."""
    e, rel = np.roll(polygon, -1, 0) - polygon, np.asarray(pts, float)[:, None] - polygon
    side = e[:, 0] * rel[..., 1] - e[:, 1] * rel[..., 0]
    return (side > 0).all(1) | (side < 0).all(1)


def away_from(polygon, pts):
    """Distance of each point to a convex polygon, 0 in it."""
    sides = [np.hypot(*(pts - a - np.clip(((pts - a) @ d) / (d @ d), 0, 1)[:, None] * d).T) for a, d in zip(polygon, np.roll(polygon, -1, 0) - polygon)]
    return np.where(inside(polygon, pts), 0, np.min(sides, 0))


class World:
    def __init__(self, width, height):
        self.width, self.height = width, height
        self.shapes, self.heights, self.stuff = [], [], []  # (polygon, is_low); metres; what it is made of
        self.movers = []                                   # see sim/life.py
        self.holes = []                                    # polygons without a floor: stairs down
        self.tapes = []                                    # lines on the floor: (points, width), see sim/track.py
        self.add(np.array([(0, 0), (width, 0), (width, height), (0, height)], float))

    def add(self, polygon, low=False, height=LOW, stuff=WALL):
        """`height` matters only for low things: the ToF sensors look over the lowest ones from close by."""
        self.shapes.append((np.asarray(polygon, float), low))
        self.heights.append(height if low else np.inf)
        self.stuff.append(stuff)
        self._build()

    def _build(self, still=True):
        """The segments of everything; those of what does not move are kept."""
        def lines(shapes, heights, kinds):
            a = np.concatenate([p for p, _ in shapes])
            each = [len(p) for p, _ in shapes]
            return (a, np.concatenate([np.concatenate([p[1:], p[:1]]) for p, _ in shapes]) - a, np.repeat([bool(l) for _, l in shapes], each),
                    np.repeat(np.array(heights, float), each), np.repeat(kinds, each))
        if still:
            self._still = lines(self.shapes, self.heights, self.stuff)
            self.walks = np.zeros(len(self._still[0]), bool)
        parts = self._still
        moving = [part for m in self.movers for part in m.parts()]        # (polygon, is_low, height)
        if moving:
            more = lines([(p, low) for p, low, _ in moving], [h for _, _, h in moving], [WALL] * len(moving))
            parts = [np.concatenate(two) for two in zip(parts, more)]
            self.walks = np.concatenate([np.zeros(len(self._still[0]), bool), *(np.full(len(p), m.speed > 0) for m in self.movers for p, _, _ in m.parts())])
        self.a, self.d, self.low, self.top, self.of = parts
        self.long = np.hypot(*self.d.T)
        self.tricky = bool((self.of != WALL).any())

    def move(self, t, dt, car):
        """Lets everything that lives here go on for `dt`; it sees the car (its pose) and keeps out of its way."""
        for m in self.movers:
            m.step(t, dt, car)
        if self.movers:
            self._build(still=False)

    def cast(self, origins, angles, low=False, under=None):
        """Distance along each ray to the nearest segment; low=True also sees low obstacles. `under`: for each ray the
        height of its lowest edge at the start and how fast that changes; what stays below it is not seen."""
        use = slice(None) if low else ~self.low
        a, d, of = self.a[use], self.d[use], self.of[use]
        ux, uy = np.cos(angles)[:, None], np.sin(angles)[:, None]
        ox, oy = a[:, 0] - origins[:, :1], a[:, 1] - origins[:, 1:]
        den = ux * d[:, 1] - uy * d[:, 0]
        with np.errstate(divide='ignore', invalid='ignore'):
            r = (ox * d[:, 1] - oy * d[:, 0]) / den
            s = (ox * uy - oy * ux) / den
        r = np.where((r >= 0) & (s >= -1e-9) & (s <= 1 + 1e-9), r, np.inf)
        if under is not None:
            with np.errstate(invalid='ignore'):
                r = np.where(self.top[use] > under[0][:, None] + np.where(np.isfinite(r), r, 0) * under[1], r, np.inf)
            # looking over the near side of a low thing does not mean seeing its far side through it (box() goes round
            # anticlockwise); its top would be seen too flat to count on
            r = np.where((den >= 0) & self.low[use], np.inf, r)
        if not self.tricky:
            return r.min(1)
        r = np.where((of == GLASS) & (np.abs(den) < FACING * self.long[use]), np.inf, r)
        hit = r.argmin(1)
        far = r[np.arange(len(r)), hit]
        back = np.nonzero((of[hit] == MIRROR) & np.isfinite(far))[0]
        if len(back):                                                      # a mirror shows the room once more, behind itself
            way = np.concatenate([ux, uy], 1)[back]
            along = d[hit[back]] / np.hypot(*d[hit[back]].T)[:, None]
            turned = 2 * (way * along).sum(1)[:, None] * along - way
            start = origins[back] + (far[back] - 1e-4)[:, None] * way
            plain, self.tricky = self.tricky, False                        # not mirrored a second time
            far[back] += self.cast(start, np.arctan2(turned[:, 1], turned[:, 0]), low, None)
            self.tricky = plain
        return far

    def off_tape(self, pts):
        """How far each point is from the edge of the nearest tape on the floor; negative on it. Infinite when
        none is about: only the pieces less than 10 cm from the points' bounding box are looked at."""
        pts, best = np.asarray(pts, float), np.full(len(pts), np.inf)
        for line, width in self.tapes:
            here = ((np.maximum(line[:-1], line[1:]) > pts.min(0) - 0.1) & (np.minimum(line[:-1], line[1:]) < pts.max(0) + 0.1)).all(1)
            if not here.any():
                continue
            a, d = line[:-1][here], np.diff(line, axis=0)[here]
            rel = pts[:, None] - a
            s = np.clip((rel * d).sum(-1) / np.maximum((d * d).sum(-1), 1e-12), 0, 1)
            best = np.minimum(best, np.hypot(*np.moveaxis(rel - s[..., None] * d, -1, 0)).min(1) - width / 2)
        return best

    def over_hole(self, pts):
        out = np.zeros(len(pts), bool)
        for hole in self.holes:
            out |= inside(hole, pts)
        return out

    def hits_box(self, pose, half_l, half_w, but_walkers=False):
        """Does any segment cut the vehicle's rectangle? (Liang-Barsky, exact) With `but_walkers`, not counting legs on the move."""
        c, s = np.cos(pose[2]), np.sin(pose[2])
        p = self.a - pose[:2]
        ax, ay = c * p[:, 0] + s * p[:, 1], -s * p[:, 0] + c * p[:, 1]
        dx, dy = c * self.d[:, 0] + s * self.d[:, 1], -s * self.d[:, 0] + c * self.d[:, 1]
        t0, t1 = np.zeros(len(ax)), np.ones(len(ax))
        for start, delta, half in ((ax, dx, half_l), (ay, dy, half_w)):
            flat = np.abs(delta) < 1e-12
            safe = np.where(flat, 1, delta)
            u, v = (-half - start) / safe, (half - start) / safe
            t0 = np.maximum(t0, np.where(flat, np.where(np.abs(start) < half, 0, 2), np.minimum(u, v)))
            t1 = np.minimum(t1, np.where(flat, 1, np.maximum(u, v)))
        cut = t0 < t1
        return bool((cut & ~self.walks if but_walkers else cut).any())

    def clearance_map(self, res=0.05):
        """True distance to the nearest obstacle on a grid over the room (0 inside obstacles)."""
        x, y = np.meshgrid(np.arange(res / 2, self.width, res), np.arange(res / 2, self.height, res))
        pts = np.stack([x, y], -1).reshape(-1, 2)
        best = np.full(len(pts), np.inf)
        still = sum(len(p) for p, _ in self.shapes)                        # not what moves about
        for a, d in zip(self.a[:still], self.d[:still]):
            t = np.clip(((pts - a) @ d) / (d @ d), 0, 1)
            best = np.minimum(best, np.hypot(*(pts - a - t[:, None] * d).T))
        for poly, _ in self.shapes[1:]:
            e = np.roll(poly, -1, 0) - poly
            rel = pts[:, None] - poly
            side = e[:, 0] * rel[..., 1] - e[:, 1] * rel[..., 0]
            best[(side > 0).all(1) | (side < 0).all(1)] = 0
        for hole in self.holes:
            best = np.minimum(best, away_from(hole, pts))
        return best.reshape(x.shape)


def random_room(seed, low_height=None):
    """A room with furniture, a start pose and a goal. The goal is certain to be reachable: a gap of at
    least 60 cm leads to it, checked on the true room, which the rover never sees. Low things are 4 to 15 cm tall, or
    all `low_height`."""
    rng, tall = np.random.default_rng(seed), np.random.default_rng([seed, 1])
    while True:
        w, h = rng.uniform(5, 8.5), rng.uniform(4, 6.5)
        world = World(w, h)
        if rng.random() < 0.65:                                          # inner wall with a doorway
            x, door = rng.uniform(0.35, 0.65) * w, rng.uniform(0.8, 1.1)
            y = rng.uniform(0.3, h - door - 0.3)
            world.add(box(x, y / 2, 0.1, y))
            world.add(box(x, (y + door + h) / 2, 0.1, h - y - door))
        for _ in range(rng.integers(3, 7)):                              # cupboards, sofas, boxes
            world.add(box(rng.uniform(0, w), rng.uniform(0, h), rng.uniform(0.3, 1.4), rng.uniform(0.3, 0.7),
                          rng.choice([0, np.pi / 2, rng.uniform(0, np.pi)])))
        for _ in range(rng.integers(0, 3)):                              # tables: four thin legs
            cx, cy, a = rng.uniform(0.8, w - 0.8), rng.uniform(0.8, h - 0.8), rng.uniform(0, np.pi)
            for leg in box(cx, cy, rng.uniform(0.9, 1.4), rng.uniform(0.75, 0.9), a):
                world.add(box(*leg, 0.04, 0.04, a))
        for _ in range(rng.integers(1, 4)):                              # low things on the floor
            world.add(box(rng.uniform(0.3, w - 0.3), rng.uniform(0.3, h - 0.3), rng.uniform(0.15, 0.5),
                          rng.uniform(0.12, 0.35), rng.uniform(0, np.pi)), low=True, height=low_height or tall.uniform(0.04, 0.15))
        clear = world.clearance_map()
        zones, _ = label(clear > 0.30)
        spots = np.argwhere(clear > 0.36)
        if len(spots) < 50:
            continue
        for _ in range(40):
            s, g = spots[rng.integers(len(spots), size=2)]
            if zones[s[0], s[1]] == zones[g[0], g[1]] and np.hypot(*(s - g)) * 0.05 > min(3.0, 0.45 * w):
                start = np.array([(s[1] + .5) * .05, (s[0] + .5) * .05, rng.uniform(-np.pi, np.pi)])
                return world, start, np.array([(g[1] + .5) * .05, (g[0] + .5) * .05])


def random_house(seed):
    """A flat 13 to 17 m long: rooms on both sides of a corridor, with doors and furniture. Returns the world, a start pose
    and a reachable place in every room, the corridor's far end last."""
    rng = np.random.default_rng([seed, 2])
    while True:
        w, h, hall = rng.uniform(13, 17), rng.uniform(8, 10), rng.uniform(1.25, 1.6)
        low, high = (h - hall) / 2 + rng.uniform(-0.6, 0.6), 0
        high = low + hall
        world, rooms = World(w, h), []
        for y0, y1, wall in ((0, low, low), (high, h, high)):
            cuts = [0, *np.sort(rng.uniform(0.28, 0.72, 2) * w), w] if rng.random() < 0.7 else [0, rng.uniform(0.4, 0.6) * w, w]
            if min(np.diff(cuts)) < 2.6:
                break
            for x in cuts[1:-1]:
                world.add(box(x, (y0 + y1) / 2, 0.1, y1 - y0))
            for x0, x1 in zip(cuts, cuts[1:]):
                door, wide = rng.uniform(x0 + 0.7, x1 - 0.7), rng.uniform(0.8, 0.95)
                for a, b in ((x0, door - wide / 2), (door + wide / 2, x1)):
                    world.add(box((a + b) / 2, wall, b - a, 0.1))
                rooms.append((x0, y0, x1, y1))
        else:
            for x0, y0, x1, y1 in rooms:
                for _ in range(rng.integers(2, 5)):                      # along the walls, mostly
                    a, b = rng.uniform(0.5, 1.8), rng.uniform(0.35, 0.8)
                    if rng.random() < 0.5:
                        world.add(box(rng.uniform(x0 + a / 2, x1 - a / 2), rng.choice([y0 + b / 2, y1 - b / 2]), a, b))
                    else:
                        world.add(box(rng.choice([x0 + b / 2, x1 - b / 2]), rng.uniform(y0 + a / 2, y1 - a / 2), b, a))
                if rng.random() < 0.5:                                   # a table
                    at, turned = (rng.uniform(x0 + 1, x1 - 1), rng.uniform(y0 + 1, y1 - 1)), rng.uniform(0, np.pi)
                    for leg in box(*at, rng.uniform(0.9, 1.4), 0.8, turned):
                        world.add(box(*leg, 0.04, 0.04, turned))
            clear = world.clearance_map()
            zones, _ = label(clear > 0.30)
            in_hall = (w - 0.9, (low + high) / 2)
            home = zones[int(in_hall[1] / 0.05), int(in_hall[0] / 0.05)]
            places = []
            for x0, y0, x1, y1 in rooms:
                rows, cols = np.nonzero((zones == home) & (clear > 0.36))
                x, y = (cols + 0.5) * 0.05, (rows + 0.5) * 0.05
                inside = (x > x0 + 0.5) & (x < x1 - 0.5) & (y > y0 + 0.6) & (y < y1 - 0.6)
                if home and inside.any():
                    k = rng.choice(np.nonzero(inside)[0])
                    places.append(np.array([x[k], y[k]]))
            if home and len(places) == len(rooms):
                start = np.array([rng.uniform(0.9, 2.0), (low + high) / 2, rng.uniform(-0.4, 0.4)])
                if zones[int(start[1] / 0.05), int(start[0] / 0.05)] == home:
                    return world, start, [*places, np.array(in_hall)]


def drop_in_the_way(world, pose, goal, route, low, rng, height=LOW):
    """Puts a box on or right beside the route ahead of the rover, if a 60 cm wide way to the goal is left. True if it did."""
    ahead = [p for p in route if np.hypot(*(p - pose[:2])) > 0.65 and np.hypot(*(p - goal)) > 0.6]
    for _ in range(20 if len(ahead) else 0):
        at = ahead[rng.integers(len(ahead))] + rng.uniform(-0.25, 0.25, 2)
        world.add(box(*at, rng.uniform(0.15, 0.45), rng.uniform(0.12, 0.35), rng.uniform(0, np.pi)), low, height)
        zones, _ = label(world.clearance_map() > 0.30)
        cell = lambda p: zones[int(p[1] / 0.05), int(p[0] / 0.05)]
        if cell(pose) and cell(pose) == cell(goal):
            return True
        shapes, movers, holes = list(zip(world.shapes, world.heights, world.stuff))[1:-1], world.movers, world.holes
        World.__init__(world, world.width, world.height)
        world.movers, world.holes = movers, holes
        for (polygon, was_low), was_high, was_of in shapes:
            world.add(polygon, was_low, was_high, was_of)
    return False
