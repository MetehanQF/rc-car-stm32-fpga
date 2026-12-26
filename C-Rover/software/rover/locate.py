"""Where on a map is the car? For a start somewhere in a house that is known already, and for a car that was lifted or has
lost its way. Tries every place and every heading roughly, then looks closely at the best few."""
import numpy as np
from scipy.ndimage import distance_transform_edt, gaussian_filter

from . import matcher
from .geometry import transform, wrap
from .grid import FREE, OCCUPIED, RES

STEP = 3                         # cells between two places that are tried: 15 cm
HEADINGS = 120                   # every 3 degrees
POINTS = 72                      # of what is seen, spread evenly
ROOM = 0.18                      # the car's middle is at least this far from any wall
CLOSE = 0.08                     # a point this near a wall of the map fits
GOOD, STRANGE = 0.72, 0.80       # share of what is seen that has to fit; the second where it may be another house
KNOWN = 0.75                     # what falls where the map is still blank says nothing, but this much must not be blank
CLEARLY = 0.12                   # lead over the next best place
PERFECT, ENOUGH = 0.90, 0.08     # where nearly everything fits, this lead will do


def spread(pts, n=POINTS, cell=0.15):
    """About `n` of the points, no two of them from the same spot."""
    _, first = np.unique(np.floor(pts / cell).astype(int), axis=0, return_index=True)
    first.sort()
    return pts[first[np.linspace(0, len(first) - 1, min(n, len(first))).astype(int)]]


def through_walls(grid, pose, pts):
    """Share of the points that would lie behind a wall of the map: nobody sees through those."""
    ends = transform(pose, pts)
    share = np.linspace(0.05, 1, 60)[:, None, None]
    way = pose[:2] + share * (ends - pose[:2])
    near_end = (1 - share[..., 0]) * np.hypot(*(ends - pose[:2]).T) < 0.25
    walls = (grid.log[grid.at(way)] > OCCUPIED) & grid.holds(way) & ~near_end
    return float(walls.any(0).mean())


def search(grid, pts, scan, good=STRANGE):
    """A generator that does a little at every step and in the end returns (pose, fit), or (None, best fit). `pts`: walls seen
    around the car, in its own frame; `scan`: those of them seen from exactly where it stands."""
    surface = grid.surface_points()
    if len(surface) < 40 or len(pts) < 30:
        return None, 0.0
    log = grid.log
    rows, cols = np.nonzero((np.abs(log) > 0.3).any(1))[0], np.nonzero((np.abs(log) > 0.3).any(0))[0]
    few, pts = spread(pts), spread(pts, 1500, 0.05)
    pad = int(np.hypot(*few.T).max() / RES) + 3                     # so that no point can fall off the edge
    part = np.pad(log[rows[0]:rows[-1] + 1, cols[0]:cols[-1] + 1], pad)
    top, left = grid.r0 + rows[0] - pad, grid.c0 + cols[0] - pad
    far = distance_transform_edt(part <= OCCUPIED) * RES
    yield
    fits = gaussian_filter(np.exp(-np.square(far / 0.12)).astype(np.float32), 1.0).ravel()
    r, c = np.nonzero((part < FREE) & (far > ROOM))
    on = (r % STEP == 0) & (c % STEP == 0)
    r, c = r[on], c[on]
    if not len(r):
        return None, 0.0
    places, width = r * part.shape[1] + c, part.shape[1]
    yield
    found = []
    for heading in np.arange(HEADINGS) * 2 * np.pi / HEADINGS:
        seen = np.round(transform((0, 0, heading), few) / RES).astype(int)
        jumps = seen[:, 1] * width + seen[:, 0]
        score = np.zeros(len(places), np.float32)
        for jump in jumps:
            score += fits[places + jump]
        for k in np.argpartition(score, -4)[-4:] if len(score) > 4 else range(len(score)):
            x, y = grid.centre(r[k] + top, c[k] + left)
            found.append((float(score[k]) / len(few), x, y, float(wrap(heading))))
        yield
    found.sort(reverse=True)
    apart = []
    for one in found:
        if all(np.hypot(one[1] - o[1], one[2] - o[2]) > 0.4 or abs(wrap(one[3] - o[3])) > 0.35 for o in apart):
            apart.append(one)
            if len(apart) == 10:
                break
    walls = matcher.Surface(surface)
    yield
    close = []
    for _, x, y, heading in apart:
        pose, _, _ = matcher.match(walls, pts, (x, y, heading), (0.3, 0.3, 0.2))
        there = transform(pose, spread(pts, 400, 0.06))
        d, _ = walls.tree.query(there, distance_upper_bound=CLOSE)
        good_ones = np.isfinite(d)
        known = (good_ones | grid.known_at(there)).mean()
        close.append((float(good_ones.mean() / max(known, KNOWN)) - through_walls(grid, pose, spread(scan, 150, 0.06)), pose))
        yield
    close.sort(key=lambda one: -one[0])
    best, pose = close[0]
    others = [fit for fit, p in close[1:] if np.hypot(*(p[:2] - pose[:2])) > 0.5 or abs(wrap(p[2] - pose[2])) > 0.4]
    if best < good or others and best - max(others) < (ENOUGH if best >= PERFECT else CLEARLY):
        return None, best
    return pose, best
