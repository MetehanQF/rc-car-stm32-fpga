"""Lines of black tape on the floor: a line to follow, or the two edges of a lane."""
import numpy as np

from rover.params import FLOOR

from .world import World

TAPE = 0.019
WALLS = 0.42                    # m from the course to the walls


def resampled(points, step=0.02):
    along = np.concatenate([[0], np.cumsum(np.hypot(*np.diff(points, axis=0).T))])
    at = np.linspace(0, along[-1], max(int(along[-1] / step), 2) + 1)
    return np.stack([np.interp(at, along, points[:, k]) for k in (0, 1)], -1)


def bends(points):
    """1/m along a closed course whose first point comes again at the end."""
    p = points[:-1]
    ahead, back = np.roll(p, -4, 0) - p, p - np.roll(p, 4, 0)
    turn = np.arctan2(back[:, 0] * ahead[:, 1] - back[:, 1] * ahead[:, 0], (back * ahead).sum(1))
    return turn / ((np.hypot(*ahead.T) + np.hypot(*back.T)) / 2)


def loop(rng, sharpest, size=(1.0, 1.9)):
    """A closed smooth course of random shape; no bend is sharper than `sharpest` (1/m)."""
    a = np.linspace(0, 2 * np.pi, 721)
    while True:
        r = rng.uniform(*size) * (1 + rng.uniform(0, 0.35) * np.cos(2 * a + rng.uniform(0, 6)) + rng.uniform(0, 0.22) * np.cos(3 * a + rng.uniform(0, 6)))
        course = resampled(np.stack([r * np.cos(a), r * np.sin(a)], -1))
        if r.min() > 0.4 and np.abs(bends(course)).max() < sharpest:
            return course[::rng.choice([-1, 1])]


def corners(rng):
    """Right angles, to both sides."""
    a, b, c, d = rng.uniform(0.9, 1.4, 4)
    points = np.array([(0, 0), (a + b, 0), (a + b, c), (a, c), (a, c + d), (0, c + d), (0, 0)])
    return resampled(points)[::rng.choice([-1, 1])]


def eight(rng):
    """Crosses itself in the middle."""
    a, big = np.linspace(0, 2 * np.pi, 721) + 0.3, rng.uniform(1.5, 1.9)
    return resampled(np.stack([big * np.sin(a), big * 0.62 * np.sin(2 * a)], -1))[::rng.choice([-1, 1])]


def lay(course, tapes, rng, start_off=(0.012, 6)):
    """A room around the course. Returns the world, a start pose on it and the course in the room."""
    low, high = course.min(0), course.max(0)
    room = max(0.0, max((np.abs(t - course[np.hypot(*(t[:, None] - course).transpose(2, 0, 1)).argmin(1)]).max() for t, _ in tapes), default=0))
    margin = WALLS + room + rng.uniform(0, 0.3)
    world = World(*(high - low + 2 * margin))
    course = course - low + margin
    world.tapes = [(t - low + margin, w) for t, w in tapes]
    way = course[3] - course[0]
    heading = np.arctan2(way[1], way[0])
    side = rng.uniform(-1, 1) * start_off[0]
    back = FLOOR[1][0] if start_off[0] < 0.03 else 0.0                      # the line sensor on the course, or the car
    start = np.array([course[0][0] - back * np.cos(heading) - side * np.sin(heading), course[0][1] - back * np.sin(heading) + side * np.cos(heading),
                      heading + np.radians(rng.uniform(-1, 1) * start_off[1])])
    return world, start, course


def line(seed, kind='bends'):
    """bends, corners, gaps or crossing."""
    rng = np.random.default_rng([seed, 41])
    course = {'corners': corners, 'crossing': eight}.get(kind, lambda r: loop(r, 2.2))(rng)
    if kind == 'corners':
        course = np.concatenate([course[10:], course[1:11]])                 # not from a corner
    tapes = [(course, TAPE)]
    if kind == 'gaps':
        gap, tapes, at = 4, [], 0
        while at < len(course):
            long = int(rng.integers(25, 60))
            tapes.append((course[at:at + long + 1], TAPE))
            at += long + gap
        tapes = [t for t in tapes if len(t[0]) > 1]
    return lay(course, tapes, rng)


def lane(seed, sharpest=1.0):
    """Returns the lane's width too."""
    rng = np.random.default_rng([seed, 43])
    course, width = loop(rng, sharpest, (1.25, 2.1)), rng.uniform(0.46, 0.62)
    way = np.gradient(course, axis=0)
    way[0] = way[-1] = course[1] - course[-2]
    side = np.stack([-way[:, 1], way[:, 0]], -1) / np.hypot(*way.T)[:, None]
    tape = rng.choice([0.019, 0.03, 0.048])
    return (*lay(course, [(course + s * width / 2 * side, tape) for s in (1, -1)], rng, (0.04, 6)), width)
