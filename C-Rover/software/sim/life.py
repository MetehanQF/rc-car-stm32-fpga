"""What makes a flat a home: people walking about, a cat, a glass wall, a mirror down to the floor, stairs going down."""
import numpy as np

from rover.geometry import wrap

from .stroll import true_map, way
from .survey import spots
from .world import GLASS, MIRROR, away_from, box

LEG = 0.06                      # half the thickness of a shin with trousers
STRIDE, HIP = 0.18, 0.10        # how far a foot swings forwards and back, and stands beside the middle


class Walker:
    """Goes from place to place and rests there. It sees the car: it does not walk into it, but stops in front of it, and
    after a moment turns to somewhere else."""
    def __init__(self, grid, places, rng, fastest, rest):
        self.grid, self.places, self.rng, self.fastest, self.rest = grid, places, rng, fastest, rest
        self.at = np.array(places[rng.integers(len(places))], float)
        self.heading, self.phase, self.speed = rng.uniform(-np.pi, np.pi), 0.0, 0.0
        self.path, self.next, self.wait, self.blocked = None, 0, rng.uniform(0, 3), 0.0

    def step(self, t, dt, car):
        if self.path is None:
            self.speed = 0.0
            self.wait -= dt
            if self.wait <= 0:
                self.path, self.next = way(self.grid, self.at, self.places[self.rng.integers(len(self.places))]), 0
                self.pace = self.fastest * self.rng.uniform(0.5, 1.0)
                self.wait = 1.0
            return
        while self.next < len(self.path) and np.hypot(*(self.path[self.next] - self.at)) < 0.12:
            self.next += 1
        if self.next >= len(self.path):
            self.path, self.wait = None, self.rng.uniform(*self.rest)
            return
        to = self.path[self.next] - self.at
        aim = np.arctan2(to[1], to[0])
        self.heading += np.clip(wrap(aim - self.heading), -5 * dt, 5 * dt)
        rel = car[:2] - self.at
        far = np.hypot(*rel)
        ahead = far < 0.75 and abs(wrap(np.arctan2(rel[1], rel[0]) - aim)) < 1.2 or far < 0.7 and to @ rel > 0      # no nearer than that
        self.speed = 0.0 if ahead else self.pace
        self.blocked = self.blocked + dt if ahead else 0.0
        if self.blocked > 2.5:                                      # goes round it: somewhere else first
            self.path, self.wait, self.blocked = None, 0.0, 0.0
            return
        self.at = self.at + self.speed * dt * to / max(np.hypot(*to), 1e-9)
        self.phase += self.speed * dt / (2 * STRIDE) * np.pi


class Person(Walker):
    def __init__(self, grid, places, rng):
        super().__init__(grid, places, rng, 1.2, (1, 8))

    def parts(self):
        """Two shins: all of a person that the car's LiDAR sees, 25 cm above the floor."""
        c, s = np.cos(self.heading), np.sin(self.heading)
        swing = STRIDE * np.sin(self.phase) * (self.speed > 0)
        for side in (1, -1):
            x, y = side * swing, side * HIP
            yield box(self.at[0] + c * x - s * y, self.at[1] + s * x + c * y, 2 * LEG, 2 * LEG, self.heading), False, np.inf


class Cat(Walker):
    def __init__(self, grid, places, rng):
        super().__init__(grid, places, rng, 1.8, (2, 15))

    def parts(self):
        """Lower than the LiDAR looks: only the front sensors see it."""
        yield box(*self.at, 0.34, 0.12, self.heading), True, 0.22


def move_in(world, start, rng, people=0, cats=0):
    grid, places = true_map(world), spots(world, start)
    away = places[np.hypot(*(places - start[:2]).T) > 1.5]
    for kind, count in ((Person, people), (Cat, cats)):
        for _ in range(count):
            one = kind(grid, places, rng)
            one.at = away[rng.integers(len(away))].copy()
            world.movers.append(one)
    world._build()


def furnish(world, start, goals, rng, stuff):
    """Puts a glass wall or a mirror (0.8 to 1.6 m) against or across some room, leaving a way to all goals. True if it did."""
    from scipy.ndimage import label
    clear = world.clearance_map()
    for _ in range(200):
        long, turned = rng.uniform(0.8, 1.6), rng.choice([0, np.pi / 2])
        rows, cols = np.nonzero(clear > 0.05)
        k = rng.integers(len(rows))
        x, y = (cols[k] + 0.5) * 0.05, (rows[k] + 0.5) * 0.05
        if stuff == MIRROR:                                         # on a wall: only from the front, the back is the wall itself
            side = np.array([-np.sin(turned), np.cos(turned)])
            near = [n for n in np.arange(0, 0.6, 0.05) if clear[int(np.clip(y + n * side[1], 0, world.height - .06) / .05), int(np.clip(x + n * side[0], 0, world.width - .06) / .05)] < 0.05]
            if not near:
                continue
            x, y = np.array([x, y]) + near[0] * side * 0.8
        if np.hypot(x - start[0], y - start[1]) < 0.9 or any(np.hypot(*(np.array([x, y]) - g)) < 0.7 for g in goals):
            continue
        shapes, heights, kinds = list(world.shapes), list(world.heights), list(world.stuff)
        world.add(box(x, y, long, 0.03, turned), stuff=stuff)
        zones, _ = label(world.clearance_map() > 0.30)
        cell = lambda p: zones[int(p[1] / 0.05), int(p[0] / 0.05)]
        if cell(start) and all(cell(g) == cell(start) for g in goals):
            return True
        world.shapes, world.heights, world.stuff = shapes, heights, kinds
        world._build()
    return False


def dig(world, start, goals, rng):
    """Stairs going down: a hole 0.8 to 1.2 m wide and 1 to 2 m long, somewhere in the open, with a way past it. True if it did."""
    from scipy.ndimage import label
    clear = world.clearance_map()
    rows, cols = np.nonzero(clear > 0.25)
    y_, x_ = np.indices(clear.shape)
    cells = (np.stack([x_, y_], -1).reshape(-1, 2) + 0.5) * 0.05
    for _ in range(300):
        k = rng.integers(len(rows))
        x, y = (cols[k] + 0.5) * 0.05, (rows[k] + 0.5) * 0.05
        hole = box(x, y, rng.uniform(0.8, 1.2), rng.uniform(1.0, 2.0), rng.choice([0, np.pi / 2, rng.uniform(0, np.pi)]))
        now = np.minimum(clear, away_from(hole, cells).reshape(clear.shape))
        zones, _ = label(now > 0.32)
        cell = lambda p: (int(p[1] / 0.05), int(p[0] / 0.05))
        if now[cell(start)] > 0.6 and all(now[cell(g)] > 0.4 and zones[cell(g)] == zones[cell(start)] for g in goals):
            world.holes.append(hole)
            return True
    return False


__all__ = ['dig', 'GLASS', 'MIRROR', 'Cat', 'Person', 'furnish', 'move_in']
