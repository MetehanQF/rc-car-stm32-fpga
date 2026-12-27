"""Drives between two lines on the floor that the camera sees ahead.

candidates() looks for narrow stripes in a picture, seen from above: places darker (or lighter) than the floor on both
sides. LaneFollower fits the middle of the lane to them, a gentle bend with one line on either side, and steers for a
point on it half a metre ahead. The camera cannot see the floor nearer than 20 cm before the bumper."""
import io
import math

import numpy as np
from PIL import Image

from .geometry import compose, inverse, transform
from .params import CAMERA_TILT, CAMERA_WIDE, CAMERA_X, CAMERA_Z, HALF_W, LANE_SPEED, V_MAX

SIZE = 480, 270                             # pictures are made this small first
AHEAD = np.arange(0.38, 1.45, 0.02)         # the floor that is looked at, metres from the car's middle
ACROSS = np.arange(-0.75, 0.751, 0.01)
BESIDE = 5                                  # columns of ACROSS: the floor beside a stripe of up to 5 cm
FAINT, SHARE = 14, 0.45                     # a stripe differs at least so much (of 255), and by this share of the best ones
WIDTHS = 2 * HALF_W + 0.06, 0.90            # of a lane it can take, middle of line to middle of line
LOOK = 0.52                                 # m ahead of the middle: what it steers for
DELAY = 0.12                                # s, from the shutter until the picture is here; an assumption
HOLD = np.array([0.8, 1.0, 1.0])             # how strongly the lane as it was holds each coefficient
OLD = 0.7                                   # s without a picture: it stops until there is one
ENOUGH = 10                                 # rows with a line, more than without, that make a lane
BLIND = 0.45                                # m it goes on by what it saw before, when it sees no lines
W_BEND = 0.9


def _pixels():
    """Where in the picture each spot of the floor is, for a camera that really looks down (CAMERA_TILT)."""
    x, y = np.meshgrid(AHEAD - CAMERA_X, ACROSS, indexing='ij')
    a, focal = math.radians(CAMERA_TILT), SIZE[0] / 2 / math.tan(math.radians(CAMERA_WIDE / 2))
    deep, up = x * math.cos(a) + CAMERA_Z * math.sin(a), x * math.sin(a) - CAMERA_Z * math.cos(a)
    col, row = SIZE[0] / 2 - focal * y / deep, SIZE[1] / 2 - focal * up / deep
    seen = (col >= 0) & (col < SIZE[0] - 0.5) & (row >= 0) & (row < SIZE[1] - 0.5)
    return np.where(seen, row, 0).astype(int), np.where(seen, col, 0).astype(int), seen


ROWS, COLS, SEEN = _pixels()


def candidates(jpeg):
    """Spots of the floor, in the frame of the car when the picture was taken, where a stripe runs: (x, y, how clear, which
    piece). Spots of one piece follow each other without a break, so all of it is one and the same line."""
    picture = Image.open(io.BytesIO(jpeg))
    picture.draft('L', SIZE)
    grey = np.asarray(picture.convert('L').resize(SIZE) if picture.size != SIZE else picture.convert('L'), np.float32)
    floor = np.where(SEEN, grey[ROWS, COLS], np.nan)
    floor[:, 1:-1] = (floor[:, :-2] + 2 * floor[:, 1:-1] + floor[:, 2:]) / 4
    middle, right, left = floor[:, BESIDE:-BESIDE], floor[:, :-2 * BESIDE], floor[:, 2 * BESIDE:]
    with np.errstate(invalid='ignore'):
        dark, light = np.fmin(right, left) - middle, middle - np.fmax(right, left)
        known = np.isfinite(right) & np.isfinite(left) & np.isfinite(middle)
        found = []
        for stripe in (dark, light):
            stripe = np.where(known, stripe, 0)
            best = np.sort(stripe.max(1))[-15:].mean()
            top = (stripe[:, 1:-1] >= stripe[:, :-2]) & (stripe[:, 1:-1] > stripe[:, 2:]) & (stripe[:, 1:-1] > max(FAINT, SHARE * best))
            found.append((best, stripe, *np.nonzero(top)))
    best, stripe, r, c = max(found, key=lambda f: f[0])
    return np.stack([AHEAD[r], ACROSS[c + BESIDE + 1], stripe[r, c + 1] / max(best, 1), _pieces(r, c)], -1)


def _pieces(rows, cols):
    """Numbers for the spots, which come row by row: the same as the nearest one's in the row or two before, if that is close."""
    piece, ends = np.zeros(len(rows)), {}                       # number: (row, column, columns it moves on by per row)
    for i, (r, c) in enumerate(zip(rows.tolist(), cols.tolist())):
        off = {n: abs(c - c0 - drift * (r - r0)) for n, (r0, c0, drift) in ends.items() if 0 < r - r0 <= 3}
        n = min(off, key=off.get) if off else None
        if n is None or off[n] > 4:
            n, drift = len(ends) + 1, 0.0
        else:
            r0, c0, drift = ends[n]
            drift = 0.5 * drift + 0.5 * (c - c0) / (r - r0)
        ends[n] = r, c, drift
        piece[i] = n
    return piece


def _guesses():
    a, b, c = np.meshgrid(np.arange(-0.06, 0.061, 0.02), np.arange(-0.25, 0.251, 0.05), np.arange(-0.6, 0.61, 0.1), indexing='ij')
    return np.stack([a.ravel(), b.ravel(), c.ravel()], -1)


GUESSES = _guesses()
# where a stripe would be found if there was one
CLEAR = np.zeros_like(SEEN)
CLEAR[:, BESIDE + 1:-BESIDE - 1] = SEEN[:, 1:-2 * BESIDE - 1] & SEEN[:, 2 * BESIDE + 1:-1]


def search(spots, width):
    """The lane nobody knew of before: the coefficients of its middle, or None. The car stands about in the middle of it and
    looks along it. In a bend only the outer line is in the picture, so the width has to be known."""
    if len(spots) < 12:
        return None
    there = np.zeros(SEEN.shape, bool)
    row, col = np.round((spots[:, 0] - AHEAD[0]) / 0.02).astype(int), np.round((spots[:, 1] - ACROSS[0]) / 0.01).astype(int)
    for k in range(-3, 4):
        there[row, np.clip(col + k, 0, len(ACROSS) - 1)] = True
    a, b, c = GUESSES.T[:, :, None]
    middle, lean = a + b * AHEAD + c * AHEAD ** 2, np.sqrt(1 + (b + 2 * c * AHEAD) ** 2)
    score = -50 * np.abs(GUESSES[:, 0]) - 10 * np.abs(GUESSES[:, 1])
    for side in (width / 2, -width / 2):
        at = np.round((middle + side * lean - ACROSS[0]) / 0.01).astype(int)
        within = (at >= 0) & (at < len(ACROSS))
        at = np.clip(at, 0, len(ACROSS) - 1)
        rows = np.arange(len(AHEAD))[None]
        hit = within & there[rows, at]
        score = score + hit.sum(1) - 0.7 * (within & CLEAR[rows, at] & ~hit).sum(1)
    k = int(score.argmax())
    return GUESSES[k] if score[k] > ENOUGH else None


def fit(spots, before, width):
    """The lane near where it was expected: (coefficients, how much of it was seen 0..1, width)."""
    before, nothing = np.array(before, float), (np.array(before, float), 0.0, width)
    if len(spots) < 6:
        return nothing
    x, y, clear, piece = spots.T

    def aside(way):
        a, b, c = way
        lean = np.sqrt(1 + (b + 2 * c * x) ** 2)
        return (y - (a + b * x + c * x * x)) / lean, lean
    # Which line is each piece? Its near end tells, where the lane has not bent away much from what was expected. Spot by spot
    # it would go wrong in a bend: far ahead the right line lies where the left one was expected.
    off, side = aside(before)[0], np.zeros(len(x))
    for n in np.unique(piece):
        of = np.nonzero(piece == n)[0]
        near = off[of[:6]].mean()
        if len(of) >= 4 and abs(abs(near) - width / 2) < 0.06 + 0.06 * x[of[0]]:
            side[of] = np.sign(near)
    now, weight = before, np.sqrt(clear / (1 + (x / 0.7) ** 4))       # half a metre ahead it has to be right; far away a parabola is not
    for reach in (0.25, 0.10, 0.05):
        off, lean = aside(now)
        use = (side != 0) & (np.abs(off - side * width / 2) < reach * (0.5 + x))
        if use.sum() < 6:
            return nothing
        A = np.concatenate([np.stack([np.ones_like(x), x, x * x], -1)[use] * weight[use, None], np.diag(HOLD)])
        now = np.linalg.lstsq(A, np.concatenate([((y - side * width / 2 * lean) * weight)[use], HOLD * before]), rcond=None)[0]
    off = aside(now)[0]
    left, right = off[use & (side > 0) & (x < 0.9)], off[use & (side < 0) & (x < 0.9)]
    if len(left) > 8 and len(right) > 8:                    # both are there: that tells the width
        width = 0.9 * width + 0.1 * float(np.clip(left.mean() - right.mean(), *WIDTHS))
    return now, min(1.0, len(np.unique(x[use])) / 25), width


class LaneFollower:
    kind = 'lane'
    took = None

    def __init__(self, width):
        if not WIDTHS[0] <= width <= WIDTHS[1]:
            raise ValueError('bad width')
        self.width = width
        self.lane = None                        # a, b, c of the middle, in the car's frame at `self.at`
        self.at = None
        self.phase, self.over = 'looking', None
        self._pictures, self._heard = 0, None
        self._seen_at = None                    # where the car was when it last saw the lines
        self._empty = 0
        self._bend = 0.0

    def moved(self, shift):
        self.at, self._seen_at = (None if p is None else compose(shift, p) for p in (self.at, self._seen_at))

    def begin(self):
        return self.lane is not None

    def ready(self, t):
        return self._heard is not None and t - self._heard < OLD

    def sees(self, t, spots, pose):
        """`pose` is where the car was when the picture was taken."""
        self._heard = t
        self._pictures += 1
        if self.lane is None:
            found = search(spots, self.width)
            if found is None:
                self._empty += 1
                return
            self.lane = found
            self.at, self._seen_at = pose.copy(), pose.copy()
        before = self._from(pose)
        self.lane, share, self.width = fit(spots, before, self.width)
        self.at = pose.copy()
        if share > 0.25:
            self._seen_at, self.phase = pose.copy(), 'following'
        else:
            self.phase = 'crossing'

    def _from(self, pose):
        """The lane as somebody at `pose` has it."""
        x = np.linspace(0.2, 1.3, 12)
        pts = transform(compose(inverse(pose), self.at), np.stack([x, np.polynomial.polynomial.polyval(x, self.lane)], -1))
        return np.polynomial.polynomial.polyfit(pts[:, 0], pts[:, 1], 2)

    def step(self, t, pose, limit=1.0, speed=0.0):
        if self.lane is None:
            if self._empty > 20:
                self.over = 'off_track'
            return 0.0, 0.0
        if np.hypot(*(pose[:2] - self._seen_at[:2])) > BLIND:
            self.over = 'off_track'
            return 0.0, 0.0
        a, b, c = self._from(pose)
        x = LOOK * math.cos(math.atan(b))
        y = a + b * x + c * x * x
        wanted = 2 * y / (x * x + y * y)
        self._bend += 0.3 * (wanted - self._bend)
        v = min(LANE_SPEED, 0.95 * V_MAX * limit) / (1 + 0.3 * abs(self._bend))
        if self.phase != 'following':
            v = min(v, 0.15)
        return v, float(np.clip(v * self._bend, -W_BEND, W_BEND))

    def way(self, pose):
        if self.lane is None:
            return np.zeros((0, 2))
        x = np.linspace(0.1, 1.2, 12)
        return transform(self.at, np.stack([x, np.polynomial.polynomial.polyval(x, self.lane)], -1))
