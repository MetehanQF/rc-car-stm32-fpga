"""Draws the map from the LiDAR alone, while somebody carries or pushes it through the house: no motors, no gyro. For
seeing before the car is built what its LiDAR makes of the rooms. walk.py is the program.

How it moved is guessed from how it moved a moment ago, then corrected by where the scan fits; both twice, because a scan
taken while turning is bent and can only be straightened once the turn is known."""
import numpy as np
from scipy.ndimage import distance_transform_edt, label

from . import locate, matcher
from .geometry import compose, inverse, transform, wrap
from .grid import FREE, OCCUPIED, RES, GridMap
from .planner import LETHAL

BEHIND, NEAR = np.radians(65), 1.3      # whoever carries it walks behind it: nothing nearer than this in that corner counts
FITS, SURE, LOST = 0.55, 0.85, 8        # share of a scan that has to; the same to draw it or to believe a leap; scans in a row that do not fit
SIGMA = (0.08, 0.08, 0.12)              # how wrong the guess from one scan to the next may be
FASTEST = 2.5                           # m/s and rad/s: beyond that it is an error, not a movement


def twist(a, b, dt):
    """The steady movement that leads from pose a to pose b, in a's frame."""
    d = compose(inverse(a), b)
    half = d[2] / 2
    k = 1.0 if abs(half) < 1e-6 else half / np.tan(half)
    return np.array([k * d[0] + half * d[1], k * d[1] - half * d[0], d[2]]) / dt


def along(move, t):
    """Poses after moving like that for each time t."""
    vx, vy, w = move
    a = w * np.asarray(t, float)
    small = np.abs(a) < 1e-6
    s = np.where(small, 1, np.sin(a) / np.where(small, 1, a)) * t
    c = np.where(small, 0, (1 - np.cos(a)) / np.where(small, 1, a)) * t
    return np.stack([vx * s - vy * c, vx * c + vy * s, a], -1)


class Carried:
    def __init__(self):
        self.grid = GridMap()
        self.pose = np.zeros(3)                 # of the LiDAR itself; where it began is the origin
        self.move = np.zeros(3)
        self.state = 'starting'                 # starting, drawing, lost
        self.fit = 1.0
        self.metres = 0.0
        self.scans = self.poor = 0
        self.points = np.zeros((0, 2))          # the last scan, in its own frame
        self.trail = [(0.0, 0.0)]
        self.blank = 0.0                        # share of beams without an answer: glass, black things, far away
        self._t = self._drawn = self._surface = self._search = None
        self._bad = 0

    def on_scan(self, scan):
        ok = np.isfinite(scan.ranges)
        r, a = scan.ranges[ok], scan.angles[ok]
        body = (np.abs(wrap(a - np.pi)) < BEHIND) & (r < NEAR)
        r, a, offsets = r[~body], a[~body], scan.offsets[ok][~body]
        self.blank += (1 - ok.mean() - self.blank) * 0.02
        dt = 0.1 if self._t is None else scan.t - self._t
        if len(r) < 40 or dt <= 0:
            return
        self._t = scan.t
        self.scans += 1
        flat = np.stack([r * np.cos(a), r * np.sin(a)], -1)
        self._firm = matcher.firm(flat)                                 # not the legs of somebody walking along
        if self._surface is None:
            self.points = flat
            self._draw(self.pose, np.zeros((len(flat), 3)))
            self.state = 'drawing'
            return
        if self.state == 'lost':
            return self._look_for_place(flat)
        dt = min(dt, 0.3)
        pose, pts, bent, d = self._fit(flat, offsets, dt, self.move, SIGMA)
        turned = twist(self.pose, pose, dt)
        if self.fit > FITS:                                             # once more, straightened with the turn it really made
            pose, pts, bent, d = self._fit(flat, offsets, dt, self._steady(turned), (0.04, 0.04, 0.04))
        if self.fit < SURE:                                             # swung round faster than anybody could guess
            there = self._search_near(pts)
            before, first = self.fit, (pose, pts, bent, d)
            pose, pts, bent, d = self._fit(flat, offsets, dt, twist(self.pose, there, dt), (0.05, 0.05, 0.05))
            if self.fit < before + 0.05:
                self.fit, (pose, pts, bent, d) = before, first
        turned = twist(self.pose, pose, dt)
        self.points = pts
        if self.fit < FITS or np.hypot(*turned[:2]) > FASTEST or abs(turned[2]) > 2 * FASTEST:
            self._bad += 1
            self.poor += 1
            self.move = self.move * 0.7                                 # nothing is drawn from it
            if self._bad >= LOST:
                self.state, self._search = 'lost', None
            return
        self._bad = 0
        self.metres += float(np.hypot(*(pose - self.pose)[:2]))
        self.pose, self.move = pose, self._steady(turned)
        if np.hypot(pose[0] - self.trail[-1][0], pose[1] - self.trail[-1][1]) > 0.1:
            self.trail.append((float(pose[0]), float(pose[1])))
        steady = self.fit > SURE and abs(turned[2]) < 1.2               # what is drawn askew bends everything after it
        if steady and (np.hypot(*(pose - self._drawn)[:2]) > 0.08 or abs(wrap(pose[2] - self._drawn[2])) > 0.08 or self.scans % 8 == 0):
            self._draw(pose, bent)

    def _steady(self, move):
        """Nobody changes pace much within a tenth of a second; a guess that did would bend the next scan, and that one the
        next guess. A turn begins faster."""
        return self.move + (move - self.move) * (0.3, 0.3, 0.8)

    def _search_near(self, pts):
        """The best of all places up to 30 cm and all headings up to 50 degrees from where it was, roughly."""
        few = locate.spread(pts, 120, 0.1)
        far = np.hypot(*few.T).max() + 0.5
        (r0, r1), (c0, c1) = self.grid.at(np.array([self.pose[:2] - far, self.pose[:2] + far]))
        walls = self.grid.log[r0:r1 + 1, c0:c1 + 1] > OCCUPIED
        if not walls.any():
            return self.pose
        near = np.exp(-np.square(distance_transform_edt(~walls) * RES / 0.08))
        shifts = np.stack(np.meshgrid(np.arange(-6, 7, 2), np.arange(-6, 7, 2)), -1).reshape(-1, 2)      # cells
        best = -1.0, self.pose
        for swing in np.radians(np.arange(-50, 51, 2.5)):
            turned = self.pose + (0, 0, swing)
            rows, cols = self.grid.cells(transform(turned, few))
            r = np.clip(rows[None] - self.grid.r0 - r0 + shifts[:, 1:], 0, walls.shape[0] - 1)
            c = np.clip(cols[None] - self.grid.c0 - c0 + shifts[:, :1], 0, walls.shape[1] - 1)
            score = near[r, c].mean(1) - 0.02 * abs(swing)
            k = int(score.argmax())
            if score[k] > best[0]:
                best = score[k], turned + (*(shifts[k] * RES), 0)
        return best[1]

    def _fit(self, flat, offsets, dt, move, sigma):
        guess = compose(self.pose, along(move, dt))
        bent = along(move, offsets)                                     # where each beam left from, seen from the scan's end
        pts = np.stack([bent[:, 0] + np.cos(bent[:, 2]) * flat[:, 0] - np.sin(bent[:, 2]) * flat[:, 1],
                        bent[:, 1] + np.sin(bent[:, 2]) * flat[:, 0] + np.cos(bent[:, 2]) * flat[:, 1]], -1)
        wide = pts[self._firm]
        pose, _, d = matcher.match(self._surface, wide, guess, sigma)
        known = self.grid.known_at(transform(pose, wide))
        self.fit = float(np.isfinite(d[known]).mean()) if known.sum() > 40 else 0.0
        return pose, pts, bent, d

    def _draw(self, pose, bent):
        self.grid.add_scan(transform(pose, bent[:, :2]), transform(pose, self.points))
        self._surface = matcher.Surface(self.grid.surface_points(pose, 12.5))
        self._drawn = pose

    def _look_for_place(self, flat):
        """Somebody stands still long enough for one good look; where is that on what was drawn so far?"""
        self.points = flat
        if self._search is None:
            self._search = locate.search(self.grid, flat, flat, locate.GOOD)
        try:
            for _ in range(12):
                next(self._search)
        except StopIteration as end:
            self._search = None
            if end.value[0] is not None:
                surface = matcher.Surface(self.grid.surface_points(end.value[0], 12.5))
                pose, fit, _ = matcher.match(surface, flat, end.value[0], (0.2, 0.2, 0.2))
                if fit > 0.7:                                           # it still stands there
                    self.pose, self.move, self.state, self._bad, self._surface = pose, np.zeros(3), 'drawing', 0, surface


def examine(grid, start=(0.0, 0.0)):
    """Where the car would fit. Cells of the grid: `reach`, floor it gets to from the start, and `narrow`, floor it does not,
    because the way there is too tight. (Glass cannot be told from the edges of furniture this way; that was tried.)"""
    walls = grid.log > OCCUPIED
    floor = grid.log < FREE
    clear = distance_transform_edt(~walls) * RES
    zones, _ = label((clear > LETHAL) & floor, np.ones((3, 3)))
    r, c = grid.at(np.asarray(start, float))
    near = zones[max(r - 8, 0):r + 9, max(c - 8, 0):c + 9]
    home = np.bincount(near[near > 0]).argmax() if (near > 0).any() else -1
    reach = distance_transform_edt(zones != home) * RES < LETHAL + RES if home > 0 else np.zeros_like(floor)
    return dict(reach=reach & floor, narrow=floor & ~reach)
