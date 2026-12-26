"""Ties the pieces together: where am I, what is around me, which way to go."""
from collections import deque

import numpy as np

from . import controller, matcher, planner
from .geometry import compose, inverse, transform, wrap
from .grid import GridMap
from .interface import TrackCommand
from .params import LIDAR_X, SCRUB, TOF, TOF_STOP, TRACK, V_MAX

CALIBRATION = 1.0            # seconds standing still to learn the gyro's offset
ARRIVE = 0.10
ROOM_TO_TURN = 0.05          # after stopping for something, back away until it is this much further off,
RETREAT = 0.15               # but no further than this: beside a wall that would never end
BACK_UP = 5.0                # longest retreat, seconds
RETREAT_TIME = 3.0           # the same for the short one: something behind may hold it
TURN_ROOM = 0.28             # clear distance around the centre that lets the rover turn on the spot
MOTOR_LAG = 0.18             # command to wheel speed, used to guess the speed without encoders
GYRO_GAP = 0.1               # longest time one reading stands for
SENSOR_QUIET = 0.3           # no driving when the gyro, the LiDAR or the ToF sensors were last heard longer ago
STM32_QUIET = 0.5            # it reports every 0.1 s
PUSH, PUSH_V = 0.8, 0.12     # driving forward at least this fast for so long (s, m/s)
HELD = 0.25                  # and getting less than this share of the way: something is in front that no sensor sees
BUMP_KEPT = 180              # seconds such a place stays on the map
BUMPS = 6                    # more than this on the way to one goal, and it gives up

DONE = ('idle', 'arrived', 'unreachable', 'stuck', 'lost')


class Autonomy:
    def __init__(self):
        self.grid = GridMap()
        self.pose = np.zeros(3)                 # in the map frame: the start pose is the origin
        self.state = 'calibrating'
        self.goal = None
        self.plan = None
        self.match_quality = 1.0
        self.speed_scale = 0.9                  # true speed / commanded speed, learned while driving
        self.bias = 0.0
        self.last_scan_pts = np.zeros((0, 2))
        self.tof = (np.inf,) * len(TOF)
        self._bias_samples = []
        self._t = self._started = None
        self._yaw_rate = 0.0
        self._v = 0.0                           # estimated forward speed
        self._cmd = (0.0, 0.0)
        self._heard = {'gyro': -np.inf, 'tof': -np.inf, 'lidar': -np.inf}
        self._motors = None                     # (t, left, right, engaged) from the STM32, if there is one
        self.limit = 1.0                        # fastest wheel speed allowed, as a fraction of V_MAX
        self._trim = 0.0
        self._history = deque(maxlen=60)        # (t, pose) for undistorting scans
        self._surface = None
        self._scans = 0
        self._bad = 0
        self._mapped_at = None
        self._travel = 0.0                      # predicted distance since the last scan
        self._next_plan = self._next_steer = 0.0
        self._no_route = 0
        self._recover_until = None
        self._retreat_from = None               # (t, where) it began to back away from something right in front
        self._retreated = False                 # it did so already, and the thing is still near
        self._recoveries = 0
        self._still = None                      # (t, pose) when the rover last made headway
        self._area = None
        self._want = self._wanted = 0.0         # speed the wheels should have by now, and the way that would have made
        self._push = deque()                    # (t, wanted way, position, speed_scale) while driving forward
        self._bump_at = None                    # (t, where) it ran into something and began to back away
        self._bumps = 0
        self.felt = 0                           # contacts noticed since the start

    # ------------------------------------------------------------------ goals
    def set_goal(self, x, y):
        self.goal = np.array([x, y], float)
        self.plan = None
        self._no_route = self._recoveries = 0
        self._recover_until = self._still = self._area = self._bump_at = None
        self._next_plan, self._bumps = 0.0, 0
        if self.state != 'calibrating':
            self.state = 'driving'

    def cancel(self):
        self.goal = self.plan = None
        self._cmd = (0.0, 0.0)
        if self.state != 'calibrating':
            self.state = 'idle'

    # ---------------------------------------------------------------- sensors
    def on_gyro(self, t, yaw_rate):
        self._heard['gyro'] = t
        if self.state == 'calibrating':
            self._bias_samples.append(yaw_rate)
            if self._t is None:
                self._started = t
            if t - self._started >= CALIBRATION:
                self.bias = float(np.mean(self._bias_samples))
                self.state = 'driving' if self.goal is not None else 'idle'
            self._t = t
            self._history.append((t, self.pose.copy()))
            return
        # After a gap nobody knows how it turned meanwhile, and one reading times many seconds would be a wild guess:
        # leave that to the LiDAR.
        dt, self._t = min(t - self._t, GYRO_GAP), t
        self._yaw_rate = yaw_rate - self.bias
        self._v += (self._asked_speed() * self.speed_scale - self._v) * min(1, dt / MOTOR_LAG)
        self._want += (self._asked_speed() - self._want) * min(1, dt / MOTOR_LAG)
        self._wanted += self._want * dt
        self.pose = compose(self.pose, (self._v * dt, 0, self._yaw_rate * dt))
        self._travel += self._v * dt
        self._history.append((t, self.pose.copy()))

    def on_motors(self, t, left, right, engaged, limit):
        self._motors, self.limit = (t, left, right, engaged), limit

    def _asked_speed(self):
        """Forward speed the motors were asked for: by us, or by whoever drives instead."""
        if self._motors is None or self._motors[3]:
            return self._cmd[0]
        return (self._motors[1] + self._motors[2]) / 2 * V_MAX

    def on_tof(self, t, ranges):
        self._heard['tof'] = t
        self.tof = tuple(ranges)
        if self._surface is not None and abs(self._yaw_rate) < 1.5:
            self.grid.add_tof(self.pose, ranges)

    def _pose_at(self, t):
        ts = np.array([h[0] for h in self._history])
        ps = np.array([h[1] for h in self._history])
        ps[:, 2] = np.unwrap(ps[:, 2])
        return np.stack([np.interp(t, ts, ps[:, k]) for k in range(3)], -1)

    def on_scan(self, scan):
        self._heard['lidar'] = scan.t
        if self._t is None:
            return
        ok = np.isfinite(scan.ranges)
        if ok.sum() < 30:
            self._judge(0.0)
            return
        r, a = scan.ranges[ok], scan.angles[ok]
        # each beam left from a slightly different pose: bring them all to the pose at the scan's end
        beam_pose = self._pose_at(scan.t + scan.offsets[ok])
        predicted = self._pose_at(np.array([scan.t]))[0]
        c, s = np.cos(beam_pose[:, 2]), np.sin(beam_pose[:, 2])
        x, y = LIDAR_X + r * np.cos(a), r * np.sin(a)
        world = np.stack([beam_pose[:, 0] + c * x - s * y, beam_pose[:, 1] + s * x + c * y], -1)
        origin = np.stack([beam_pose[:, 0] + c * LIDAR_X, beam_pose[:, 1] + s * LIDAR_X], -1)
        back = inverse(predicted)
        pts, origin = transform(back, world), transform(back, origin)
        self.last_scan_pts = pts
        self._scans += 1

        pose = predicted
        if self._surface is not None:
            sigma = (0.03 + 0.5 * abs(self._travel), 0.03 + 0.2 * abs(self._travel), 0.02)
            pose, _, d = matcher.match(self._surface, pts, predicted, sigma)
            rows, cols = GridMap.cells(transform(pose, pts))
            seen = self.grid.known[rows, cols]
            self._judge(float(np.isfinite(d[seen]).mean()) if seen.sum() > 40 else 0.0)
            if self.match_quality > 0.5:
                self._learn(predicted, pose)
            now = compose(pose, compose(inverse(predicted), self.pose))
            shift = compose(now, inverse(self.pose))
            self._history = deque(((t, compose(shift, p)) for t, p in self._history), maxlen=60)
            self.pose = now
            if self.match_quality > 0.5:
                self._feel(scan.t)
        self._travel = 0.0

        moved = self._mapped_at is None or np.hypot(*(pose[:2] - self._mapped_at[:2])) > 0.04 \
            or abs(wrap(pose[2] - self._mapped_at[2])) > 0.05
        if (moved or self._scans % 4 == 0) and self.match_quality > 0.5:
            self.grid.add_scan(transform(pose, origin), transform(pose, pts))
            self._surface = matcher.Surface(self.grid.surface_points())
            self._mapped_at = pose

    def _judge(self, quality):
        self.match_quality = quality
        self._bad = self._bad + 1 if quality < 0.35 else 0
        if self._bad >= 10 and self.state not in ('calibrating', 'idle'):
            self.state = 'lost'

    def _learn(self, predicted, pose):
        """The LiDAR shows how far we really went: use it to correct the guessed speed and gyro offset."""
        if abs(self._travel) > 0.01:
            along = np.cos(pose[2]) * (pose[0] - predicted[0]) + np.sin(pose[2]) * (pose[1] - predicted[1])
            self.speed_scale = float(np.clip(self.speed_scale * (1 + 0.1 * along / self._travel), 0.4, 1.3))
        self.bias = float(np.clip(self.bias - 0.02 * wrap(pose[2] - predicted[2]) / 0.1, -0.2, 0.2))

    # ---------------------------------------------------------------- driving
    def _feel(self, t):
        """There is no bumper switch. But when the wheels push forward and the LiDAR sees the room stand still, the car
        has run into something too low for any sensor."""
        if self.state != 'driving' or self._cmd[0] < PUSH_V:
            self._push.clear()
            return
        self._push.append((t, self._wanted, self.pose[:2].copy(), self.speed_scale))
        while self._push[-1][0] - self._push[0][0] > PUSH + 0.05:
            self._push.popleft()
        since, wanted, place, scale = self._push[0]
        if t - since > PUSH - 0.05 and np.hypot(*(self.pose[:2] - place)) < HELD * (self._wanted - wanted):
            self.speed_scale = scale                    # it learned from wheels that spun
            self._bumped(t)

    def _bumped(self, t):
        self.grid.bump(self.pose, t)
        self._push.clear()
        self._bump_at, self._recover_until = (t, self.pose[:2].copy()), None
        self._bumps += 1
        self.felt += 1
        if self._bumps > BUMPS:
            self.state = 'stuck'

    def _replan(self, t):
        self._next_plan = t + 0.6
        if self.grid.bumped.any():
            self.grid.forget_bumps(t - BUMP_KEPT)
        new, problem = planner.plan(self.grid, self.pose, self.goal)
        if problem:
            self._no_route += 1
            self._cmd = (0.0, 0.0)
            self.plan = None
            if self._no_route >= 5:                       # 3 s of fresh scans say the same
                if self.grid.bumped.any():                # perhaps only a corner touched: look for a way past it again
                    self.grid.forget_bumps(np.inf)
                    self._no_route = 0
                    return
                self.state = 'unreachable'
            return
        self._no_route = 0
        new.along = np.concatenate([[0], np.cumsum(np.hypot(*np.diff(new.path, axis=0).T))])
        new.togo_here = float(new.look(new.togo, self.pose[:2]))
        self.plan = new

    def _watch_progress(self, t):
        if self._still is None:
            self._still = self._area = (t, self.pose.copy())
        moved = np.hypot(*(self.pose[:2] - self._still[1][:2]))
        if moved > 0.03 or abs(wrap(self.pose[2] - self._still[1][2])) > 0.15:
            self._still = (t, self.pose.copy())
        if np.hypot(*(self.pose[:2] - self._area[1][:2])) > 0.30:
            self._area = (t, self.pose.copy())
        if t - self._area[0] > 40:
            self.state = 'stuck'
        elif t - self._still[0] > 3:
            self._back_up(t)

    def _back_up(self, t):
        if self._cmd[0] > 0:                              # too slowly for _feel() to tell
            self._bumped(t)
            return
        self._recoveries += 1
        self._still = None if self._area is None else (t, self.pose.copy())
        self._recover_until = t + BACK_UP
        if self._recoveries > 8:
            self.state = 'stuck'

    def _may_retreat(self, t, since, start):
        """Still away from `start`? Only over ground that was driven on or looked at."""
        return t - since < RETREAT_TIME and np.hypot(*(self.pose[:2] - start)) < RETREAT \
            and controller.reverse_ok(self.plan, self.pose, -0.10, self.grid.checked)

    def _drive(self, t):
        if np.hypot(*(self.pose[:2] - (self.plan.goal if self.plan else self.goal))) < ARRIVE:
            self.state = 'arrived'
            return
        if self._bump_at is not None and self.plan is not None:
            if self._may_retreat(t, *self._bump_at):
                self._cmd = (-0.10, 0.0)
                return
            self._bump_at, self._next_plan = None, t
            self._still = None
        if t >= self._next_plan or self.plan is None and self._no_route == 0:
            self._replan(t)
        if self.plan is None:
            return
        self._watch_progress(t)
        if t < self._next_steer:
            return
        self._next_steer = t + 0.1
        if self._recover_until is not None:
            # there is no sensor for low obstacles at the back: only retreat over ground just driven
            # in a dead end, keep going until there is room to turn round
            backed = self._recover_until - t < BACK_UP - 1.2
            roomy = self.plan.look(self.plan.dist, self.pose[:2]) > TURN_ROOM
            if t < self._recover_until and not (backed and roomy) \
                    and controller.reverse_ok(self.plan, self.pose, -0.10):
                self._cmd = (-0.10, 0.0)
                return
            self._recover_until = None
        soon = compose(self.pose, (self._v * 0.1, 0, self._yaw_rate * 0.1))
        clear = all(r > stop for r, stop in zip(self.tof, TOF_STOP))
        # The corners stick out further than the nose: turning on the spot right behind an obstacle brushes it.
        if all(r > stop + ROOM_TO_TURN for r, stop in zip(self.tof, TOF_STOP)):
            self._retreat_from, self._retreated = None, False
        elif not clear and not self._retreated and self._retreat_from is None:
            self._retreat_from = t, self.pose[:2].copy()
        if self._retreat_from is not None:
            if self._may_retreat(t, *self._retreat_from):
                self._cmd = (-0.10, 0.0)
                return
            self._retreat_from, self._retreated = None, True
        caution = float(np.clip((7 - (t - self._area[0])) / 3, 0, 1))      # full for 4 s in one place, gone after 7
        self._cmd = controller.steer(self.plan, self.grid.checked, soon, self._cmd, clear, caution, self.limit) or (0.0, 0.0)

    def may_drive(self, t):
        """Is it us who drives, and do we see where we are going?"""
        engaged = self._motors is None or self._motors[3] and t - self._motors[0] < STM32_QUIET
        return engaged and t - min(self._heard.values()) < SENSOR_QUIET

    def control(self, t):
        if self.state == 'driving':
            if self.may_drive(t):
                self._drive(t)
            else:                                   # start afresh from standstill when it is our turn again
                self._cmd = (0.0, 0.0)
                self._next_plan = self._no_route = self._recoveries = 0
                self._still = self._area = self._recover_until = None
                self._retreat_from, self._retreated, self._bump_at = None, False, None
                self._push.clear()
        if self.state != 'driving':
            self._cmd = (0.0, 0.0)
        v, w = self._cmd
        if v == 0 and w == 0:
            self._trim = 0.0
            return TrackCommand()
        # hold the wanted yaw rate with the gyro: tyre scrub and unequal motors make open loop useless
        err = w - self._yaw_rate
        self._trim = float(np.clip(self._trim + 0.03 * err, -0.8, 0.8))
        turn = (w + 0.3 * err + self._trim) * TRACK * SCRUB / 2
        left, right = v - turn, v + turn
        top = max(abs(left), abs(right), V_MAX * self.limit) / self.limit
        return TrackCommand(left / top, right / top)
