"""Follows a line on the floor with the QTR-8RC under the front bumper.

The STM32 tells how long each of its eight eyes takes to see its light again: the darker the floor, the longer. The line
may be darker than the floor only: black tape on wood or tiles. The eyes look 16 cm ahead of the car's middle, and that is
also how far it can plan; so it steers onto the circle that leads there and remembers how sharp the bend has been."""
import math

import numpy as np

from .geometry import compose, transform, wrap
from .params import EYES, FLOOR, LINE_SPEED, V_MAX

LEAD = FLOOR[1][0]                  # the eyes, ahead of the middle
CONTRAST, LEAST = 1.7, 250          # a line takes the eyes at least so many times as long as the floor, and so much longer (us)
WIDE = 4                            # so many eyes on dark: a line across, or a corner; tape 19 mm wide covers three at most
EDGE = 0.024                        # a line last seen further out than this has left to that side
GAP = LEAD                          # m it goes on without a line: then its middle stands where the line ended,
SWEEP = math.radians(115)           # and it turns so far to both sides, which finds what goes on at a corner
GLANCE = math.radians(40)           # so far, at once, to the side it slipped out at
W_TURN, W_BEND = 0.7, 1.0           # rad/s, on the spot and on the line
OLD = 0.3                           # s without news from the eyes: it stops
SHARPEST = 4.0                      # 1/m
CROSSED = 0.05                      # m after a line across in which its branches are not taken for the line


class Reading:
    """What eight numbers say: `at` metres to the left of the middle, None without a line."""
    def __init__(self, at=None, wide=False, right=False, left=False):
        self.at, self.wide, self.right, self.left = at, wide, right, left


class Eyes:
    """Tells the line from the floor. How bright the floor is, is learned while a line is seen beside it."""
    def __init__(self):
        self.floor = self.dark = None

    def read(self, took, near=0.0):
        """`near`: where the line was just now; of two the nearer one counts."""
        took = np.asarray(took, float)
        light, dark = float(np.sort(took)[1]), float(took.max())
        if self.floor is None:
            self.floor, self.dark = light, max(dark, light * CONTRAST)
        elif light < self.floor * CONTRAST:                 # else every eye is above something dark
            self.floor += 0.05 * (light - self.floor)
        if dark < max(self.floor * CONTRAST, self.floor + LEAST):
            return Reading()
        self.dark += (0.3 if dark > self.dark else 0.02) * (dark - self.dark)
        share = np.clip((took - self.floor) / (self.dark - self.floor), 0, 1)
        on = share > 0.5
        if not on.any():
            return Reading()
        wide = int(on.sum()) >= WIDE
        runs = np.split(np.nonzero(on)[0], np.nonzero(np.diff(np.nonzero(on)[0]) > 1)[0] + 1)
        run = min(runs, key=lambda r: abs(EYES[r].mean() - near))
        around = np.arange(max(run[0] - 1, 0), min(run[-1] + 2, len(EYES)))
        weight = np.where(share[around] > 0.15, share[around], 0)
        return Reading(float(weight @ EYES[around] / weight.sum()), wide, bool(on[0]), bool(on[-1]))


class LineFollower:
    kind = 'line'

    def __init__(self):
        self.eyes = Eyes()
        self.now = Reading()
        self.took = self._heard = None
        self.last = 0.0                     # where the line was last seen
        self.bend = 0.0                     # 1/m, to the left positive: how sharp it has been
        self.phase = 'following'            # crossing (over a gap or a line across), to the corner, turning
        self._gap_from = None               # pose where the line was last seen
        self._across = None                 # (pose, side) of a wide reading; side 1: only to the left, -1 right, 0 both
        self._turn = None                   # what is left of the search: (heading to reach, direction)
        self._glanced = False
        self._t = None
        self.over = None                    # 'off_track' in the end

    def moved(self, shift):
        """The map's coordinates have changed by `shift`."""
        if self._gap_from is not None:
            self._gap_from = compose(shift, self._gap_from)
        if self._across is not None:
            self._across = compose(shift, self._across[0]), self._across[1]
        if self._turn is not None:
            self._turn = [(wrap(heading + shift[2]), way) for heading, way in self._turn]

    def sees(self, t, took):
        self.took, self._heard = tuple(took), t
        self.now = self.eyes.read(took, self.last)

    def ready(self, t):
        return self._heard is not None and t - self._heard < OLD

    def begin(self):
        """Is the car standing on a line?"""
        return self.now.at is not None

    def step(self, t, pose, limit=1.0, speed=0.0):
        """(forward speed, turning) for now, when it goes at `speed`."""
        gone = 0.0 if self._t is None else max(speed, 0.0) * min(t - self._t, 0.1)         # only what was driven teaches it the bend
        self._t = t
        see, cruise = self.now, min(LINE_SPEED, 0.95 * V_MAX * limit)
        if self._turn is not None:
            return self._search(see, pose)
        if see.wide:
            side = see.left - see.right
            if self._across is None or side and not self._across[1]:
                self._across = pose.copy(), side
            self._gap_from, self.phase = None, 'crossing'
            return cruise, cruise * self.bend
        since = np.inf if self._across is None else np.hypot(*(pose[:2] - self._across[0][:2]))
        if see.at is not None:
            if since < CROSSED and abs(see.at - self.last) > 0.02:       # a branch beside it
                return cruise, cruise * self.bend
            if since > CROSSED:
                self._across = None
            self._gap_from, self.phase, self.last, self._glanced = None, 'following', see.at, False
            wanted = np.clip(self.bend + 1.3 * see.at / LEAD ** 2, -SHARPEST, SHARPEST)
            v = cruise / (1 + 0.25 * abs(wanted))
            v = min(v, W_BEND / max(abs(wanted), 1e-6))
            self.bend += (wanted - self.bend) * gone / LEAD
            return v, v * wanted
        # nothing under the eyes
        if self._gap_from is None:
            self._gap_from = pose.copy()
        if self._across is not None and self._across[1]:                 # it went off at a right angle: put the middle there
            if since < LEAD:
                self.phase = 'to the corner'
                return min(cruise, 0.15), 0.0
            return self._look_round(see, pose, self._across[1])
        side = 1 if self.last > 0 else -1
        if abs(self.last) > EDGE and not self._glanced:                  # it bends more sharply than the car did
            self._glanced, self._turn = True, [(wrap(pose[2] + side * GLANCE), side), (pose[2], -side)]
            return self._search(see, pose)
        if np.hypot(*(pose[:2] - self._gap_from[:2])) < GAP:
            self.phase = 'crossing'
            return min(cruise, 0.15), 0.0
        return self._look_round(see, pose, side)

    def _look_round(self, see, pose, side):
        self._across, self._glanced = None, False
        self._turn = [(wrap(pose[2] + side * SWEEP), side), (wrap(pose[2] - side * SWEEP), -side)]
        return self._search(see, pose)

    def _search(self, see, pose):
        self.phase = 'turning'
        if see.at is not None and not see.wide:
            way = self._turn[0][1]
            if see.at * way < EDGE * 0.7:                                # it has come far enough under the car
                self._turn = self._gap_from = self._across = None
                self.last, self.bend, self.phase = see.at, 0.0, 'following'
                return 0.05, 0.0
        while self._turn:
            heading, way = self._turn[0]
            left = (heading - pose[2]) * way % (2 * math.pi)
            if 0.04 < left < 2 * SWEEP + 0.2:                            # else it has just gone past
                return 0.0, way * W_TURN
            self._turn.pop(0)
        self._turn = None
        if not self._glanced:
            self.over = 'off_track'
        return 0.0, 0.0

    def way(self, pose):
        """The line as far as it is known, in the map's frame, for whoever watches."""
        return np.zeros((0, 2)) if self.now.at is None else transform(pose, np.array([[0.0, 0.0], [LEAD, self.now.at]]))
