"""Ties the pieces together: where am I, what is around me, which way to go."""
from collections import deque

import numpy as np

from . import controller, locate, matcher, planner
from .geometry import compose, inverse, transform, wrap
from .grid import SETTLED, GridMap
from .interface import TrackCommand
from .params import FLOOR, HALF_L, HALF_W, LIDAR_X, SCRUB, TOF, TOF_STOP, TRACK, V_MAX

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
FEELING = 0.18                # m/s over floor it has never stood on, where floor sensors look out for stairs: from faster it
LOOKS = 0.40                 # could not stop between them and its front wheels. So far ahead of the middle that counts.
SECOND_LOOK = ((8.0, 0.7), (18.0, 0.42))    # after so many seconds it no longer trusts what it remembers of low things
                             # farther away than this (m from its middle): the cat has gone. It would see them again in time.
STEP_BACK = 0.20             # m it then goes back, to look at the rest once more
PATIENCE = 30.0              # seconds it waits when the way it had is shut: somebody stands in the door
BUMPS = 6                    # more than this on the way to one goal, and it gives up

DOUBT, AFTER = 0.85, 5       # standing still, less than this share of a scan fits, so many scans long: was it carried off?
SURE = 30.0                  # seconds it then stops wondering when nothing better was found: the room has changed
TO_PROVE = 1.0               # metres to drive on a map it has just found itself on before that map is saved again

BESIDE = 0.02                # room left around the car when it follows a line, which nobody planned around the furniture
NO_HEADWAY = 4.0             # seconds

DONE = ('idle', 'arrived', 'unreachable', 'stuck', 'lost', 'off_track')


class Autonomy:
    def __init__(self, saved=None):
        self.grid = GridMap()
        self.saved = saved                      # the map of an earlier day, until the car has found itself on it
        self.place = 'searching' if saved else None      # or 'found'
        self.frame = 0                          # counts up when the coordinates change with the map
        self._search = self._search_from = None # the search going on, and the pose it started from
        self._tried = (-np.inf, np.full(3, np.inf))      # when and where the last one began
        self._unproved = 0.0
        self._doubts, self._sure_until = 0, -np.inf
        self.pose = np.zeros(3)                 # in the map frame: the start pose is the origin
        self.state = 'calibrating'
        self.goal = None
        self.follower = None                    # line.py or lane.py, while the state is 'following'
        self.held = None                        # it follows, but waits: 'blocked', or 'blind' without news from eyes or camera
        self._next_look = 0.0
        self.plan = None
        self.match_quality = 1.0
        self.speed_scale = 0.9                  # true speed / commanded speed, learned while driving
        self.bias = 0.0
        self.last_scan_pts = np.zeros((0, 2))   # in the car's frame, and where the car was
        self.last_scan_at = np.zeros(3)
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
        self._passing = deque(maxlen=4)         # points of the last scans where nothing stood before
        self._scans = 0
        self._bad = 0
        self._mapped_at = None
        self._travel = 0.0                      # predicted distance since the last scan
        self._next_plan = self._next_steer = 0.0
        self._no_route = 0
        self._shut = None                       # since when the way that was there is shut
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
        self.floor = (None,) * len(FLOOR)       # as the STM32 says
        self.drops = 0                          # edges found since the start
        self.zones = ()                         # where it must not go, on the map of the house

    # ------------------------------------------------------------------ goals
    def set_goal(self, x, y):
        self.goal = np.array([x, y], float)
        self.grid.make_room(self.goal + np.array([[-1.0, -1.0], [1.0, 1.0]]))
        self.plan = self.follower = None
        self._no_route = self._recoveries = 0
        self._recover_until = self._still = self._area = self._bump_at = None
        self._next_plan, self._bumps, self._shut, self._had_way = 0.0, 0, None, False
        self._looked_again, self._step_back = 0, None
        if self.state != 'calibrating':
            self.state = 'driving'
        self.held = None

    def forbid(self, zones):
        """Counts at once, or from when it knows where on the saved map it is."""
        self.zones = zones
        if self.saved is None:
            self.grid.forbid(zones)
            self._next_plan = 0.0

    def follow(self, follower):
        """Along a line on the floor instead of to a goal, until somebody stops it or the line ends."""
        if self.state in ('calibrating', 'lost'):
            raise ValueError(self.state)
        self.cancel()
        self.follower, self.state, self.held = follower, 'following', None
        self._still, self._bumps, self._next_look = None, 0, 0.0
        self._push.clear()

    @property
    def busy(self):
        return self.state in ('driving', 'following')

    def cancel(self):
        self.goal = self.plan = self.follower = None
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
            self.grid.add_tof(self.pose, ranges, np.concatenate(self._passing) if self._passing else None)

    def on_eyes(self, t, took):
        if self.follower is not None and self.follower.kind == 'line':
            self.follower.sees(t, took)

    def on_lines(self, t, taken, spots):
        """What lane.candidates() found in a picture taken at `taken`."""
        if self.follower is not None and self.follower.kind == 'lane' and self._history:
            self.follower.sees(t, spots, self._pose_at(np.array([taken]))[0])

    def on_floor(self, t, floor):
        was, self.floor = self.floor, tuple(floor)
        if self._surface is None or self.state in ('lost', 'calibrating'):
            return
        gone = [FLOOR[i] for i, there in enumerate(floor) if there is False]
        if not gone:
            if any(floor):
                self.grid.tread(self.pose)
        elif (self._v > 0.03 or self._cmd[0] > 0 or abs(self._yaw_rate) > 0.15) and tuple(floor) != was:
            # not while it stands still: then somebody has lifted it. The STM32 has stopped the wheels already.
            self.grid.fall_away(self.pose, gone)
            self.drops += 1
            if self.state == 'driving':
                self._bump_at, self._recover_until, self._still = (t, self.pose[:2].copy()), None, None
                self._cmd = (0.0, 0.0)
                self._push.clear()
            elif self.state == 'following':
                self.state = 'stuck'

    def _pace(self):
        """The fastest it may go now, as a share of full speed: the controller's switch, and care on new floor."""
        if not any(there is not None for there in self.floor):
            return self.limit
        way = compose(self.pose, (0, 0, 0))
        ahead = transform(way, np.stack(np.meshgrid(np.arange(HALF_L, LOOKS, 0.05), (-0.13, 0.0, 0.13)), -1).reshape(-1, 2))
        return self.limit if self.grid.trodden[self.grid.at(ahead)].all() else min(self.limit, FEELING / V_MAX)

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
        if self._surface is not None and self.state != 'lost':
            sigma = (0.03 + 0.5 * abs(self._travel), 0.03 + 0.2 * abs(self._travel), 0.02)
            wide = pts[matcher.firm(pts)]
            pose, _, d = matcher.match(self._surface, wide, predicted, sigma)
            seen = self.grid.known_at(transform(pose, wide))
            self._judge(float(np.isfinite(d[seen]).mean()) if seen.sum() > 40 else 0.0)
            self._wonder(scan.t)
            if self.match_quality > 0.5:
                self._learn(predicted, pose)
            now = compose(pose, compose(inverse(predicted), self.pose))
            shift = compose(now, inverse(self.pose))
            self._history = deque(((t, compose(shift, p)) for t, p in self._history), maxlen=60)
            self.pose = now
            if self.match_quality > 0.5:
                self._feel(scan.t)
        self._travel, self.last_scan_at = 0.0, pose

        there = transform(pose, pts[np.hypot(*pts.T) < 1.5])
        self._passing.append(there[self.grid.log[self.grid.at(there)] < SETTLED])

        moved = self._mapped_at is None or np.hypot(*(pose[:2] - self._mapped_at[:2])) > 0.04 \
            or abs(wrap(pose[2] - self._mapped_at[2])) > 0.05
        if moved and self._mapped_at is not None and self.match_quality > 0.7:
            self._unproved = max(0.0, self._unproved - np.hypot(*(pose[:2] - self._mapped_at[:2])))
        if (moved or self._scans % 4 == 0) and self.match_quality > 0.5 and self.state != 'lost' and not self._doubts:
            self.grid.add_scan(transform(pose, origin), transform(pose, pts))
            self._surface = matcher.Surface(self.grid.surface_points(pose, float(r.max()) + 1))
            self._mapped_at = pose

    def _judge(self, quality):
        self.match_quality = quality
        self._bad = self._bad + 1 if quality < 0.35 else 0
        if self._bad >= 10 and self.state != 'calibrating':
            if self.state != 'lost':                      # lifted and put down elsewhere, or led astray
                self._search, self._tried = None, (-np.inf, np.full(3, np.inf))
            self.state = 'lost'

    # ------------------------------------------------------------- where on the map?
    def _wonder(self, t):
        """Carried to another room, the car sees walls that fit here and there. It must not draw the rest onto the map: then
        everything would fit. So while it stands still and little fits, nothing is drawn until it has looked for its place."""
        still = abs(self._want) < 0.02 and self._cmd == (0.0, 0.0)
        if self.saved is not None or not still or t < self._sure_until and self.match_quality > 0.5 or self.match_quality > DOUBT:
            self._doubts = 0
        else:
            self._doubts += 1

    def worth_saving(self):
        """Is this the map of the house, and the car where it thinks it is?"""
        return self.saved is None and self.state not in ('calibrating', 'lost') and self.match_quality > 0.6 and self._unproved == 0

    def _find_place(self, t):
        """On the saved map after a start, on its own when lost. A little at every
        call: the car may be driving, and the STM32 stops it when nothing is heard for 0.3 s."""
        lost, doubt = self.state == 'lost', self._doubts >= AFTER
        if self._search is None:
            if not (lost or doubt or self.saved is not None) or self._scans < 3 or not len(self.last_scan_pts):
                return
            since, where = self._tried
            moved = np.hypot(*(self.pose[:2] - where[:2])) > 0.4 or abs(wrap(self.pose[2] - where[2])) > 0.8
            if t - since < (1.0 if moved else 5.0):
                return
            seen = self.last_scan_pts
            if self.saved is not None and not lost:       # what was seen since the start tells more than one look
                seen = np.concatenate([seen, transform(inverse(self.pose), self.grid.surface_points(self.pose, 8.0))])
            self._tried, self._search_from = (t, self.pose.copy()), self.pose.copy()
            self._search = locate.search(self.saved or self.grid, seen, self.last_scan_pts, locate.STRANGE if self.saved else locate.GOOD)
        try:
            next(self._search)
        except StopIteration as end:
            self._search = None
            if end.value[0] is not None:
                there = compose(end.value[0], compose(inverse(self._search_from), self.pose))
                if lost or self.saved is not None or np.hypot(*(there[:2] - self.pose[:2])) > 0.3 or abs(wrap(there[2] - self.pose[2])) > 0.3:
                    return self._settle(self.saved or self.grid, there)
            if doubt:
                self._doubts, self._sure_until = 0, t + (SURE if self.match_quality > 0.5 else 5.0)

    def _settle(self, grid, pose):
        """This is where the car is, on this map. A goal it is on its way to stays the same place in the room."""
        shift = compose(pose, inverse(self.pose))
        if self.state == 'lost':
            self.state, self.goal = 'idle', None
        elif self.goal is not None:
            self.goal = transform(shift, self.goal)
            grid.make_room(self.goal + np.array([[-1.0, -1.0], [1.0, 1.0]]))
        if self.follower is not None:
            self.follower.moved(shift)
        self._history = deque(((t, compose(shift, p)) for t, p in self._history), maxlen=60)
        self.frame += grid is not self.grid
        self.last_scan_at = compose(shift, self.last_scan_at)
        self.pose, self.grid = pose, grid
        grid.forbid(self.zones)
        self._surface = matcher.Surface(grid.surface_points(pose, 9.0))
        self.plan = self._mapped_at = self._still = self._area = self._recover_until = self._bump_at = None
        self._retreat_from, self._next_plan, self._bad, self.match_quality = None, 0.0, 0, 1.0
        self._push.clear()
        self._passing.clear()
        self._doubts, self._unproved = 0, TO_PROVE
        if self.saved is not None:
            self.saved, self.place = None, 'found'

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
        if not self.busy or self._cmd[0] < PUSH_V:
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
        self._trim = 0.0                                # wound up against what held it, it would press the car on
        self._bump_at, self._recover_until = (t, self.pose[:2].copy()), None
        self._bumps += 1
        self.felt += 1
        if self._bumps > BUMPS or self.state == 'following':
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
            self._shut = t if self._shut is None else self._shut
            if self._had_way and self._looked_again < len(SECOND_LOOK) and t - self._shut > SECOND_LOOK[self._looked_again][0]:
                self.grid.doubt_low(self.pose, SECOND_LOOK[self._looked_again][1])
                self._looked_again += 1
                if self._looked_again == len(SECOND_LOOK):
                    self._step_back = t, self.pose[:2].copy(), new
            if self._no_route >= 5 and not (self._had_way and t - self._shut < PATIENCE):         # 3 s of fresh scans say the same
                if self.grid.bumped.any():                # perhaps only a corner touched: look for a way past it again
                    self.grid.forget_bumps(np.inf)
                    self._no_route = 0
                    return
                if not self._looked_again and (self.grid.low > 0).any():        # nor on what it remembers of low things
                    self._looked_again, self._no_route = len(SECOND_LOOK), 1
                    self._step_back = t, self.pose[:2].copy(), new
                    return
                self.state = 'unreachable'
            return
        self._no_route, self._shut, self._had_way, self._looked_again = 0, None, True, 0
        new.along = np.concatenate([[0], np.cumsum(np.hypot(*np.diff(new.path, axis=0).T))])
        new.togo_here = float(new.look(new.togo, self.pose[:2]))
        self.plan = new

    @property
    def waiting(self):
        """Does it stand before a way that is shut for the moment?"""
        return self.state == 'following' and self.held is not None or \
            self.state == 'driving' and self._shut is not None and self._had_way and self._no_route >= 2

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
        self._trim = 0.0
        if self._recoveries > 8:
            self.state = 'stuck'

    def _may_retreat(self, t, since, start):
        """Still away from `start`? Only over ground that was driven on or looked at."""
        return t - since < RETREAT_TIME and np.hypot(*(self.pose[:2] - start)) < RETREAT \
            and controller.reverse_ok(self.plan, self.pose, -0.10, self.grid.was_checked)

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
        if self._step_back is not None:                     # what lies close by is seen again from a little further off
            since, start, view = self._step_back
            if t - since < RETREAT_TIME and np.hypot(*(self.pose[:2] - start)) < STEP_BACK \
                    and controller.reverse_ok(view, self.pose, -0.10, self.grid.was_checked):
                self._cmd = (-0.10, 0.0)
                return
            self._step_back, self._cmd, self._next_plan = None, (0.0, 0.0), t
            self.grid.doubt_low(self.pose, SECOND_LOOK[-1][1])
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
        self._cmd = controller.steer(self.plan, self.grid.was_checked, soon, self._cmd, clear, caution, self._pace()) or (0.0, 0.0)

    def _room_for(self, v, w):
        """Is nothing where the car would be in the next second? On a goal's way planner and controller see to that."""
        if v > 0 and any(r <= stop for r, stop in zip(self.tof, TOF_STOP)):
            return False
        here = inverse(self.pose)
        things = [transform(compose(here, self.last_scan_at), self.last_scan_pts)] if len(self.last_scan_pts) else []
        rows, cols = np.nonzero(self.grid.low_obstacles)
        if len(rows):
            things.append(transform(here, self.grid.centre(rows + self.grid.r0, cols + self.grid.c0)))
        if not things:
            return False
        things = np.concatenate(things)
        things = things[np.hypot(*things.T) < 0.9]
        x, y = np.abs(things).T
        things = things[(x > HALF_L) | (y > HALF_W)]                    # what lies inside the car's outline is no news
        ahead = controller.rollout(np.zeros(3), np.array([v]), np.array([w]))[0]
        barred = lambda pose: self.grid.forbidden[self.grid.at(transform(self.pose, controller.outline(pose)))].any()
        if self.saved is None and barred(ahead[-1]) and not barred(np.zeros(3)):
            return False
        for pose in ahead:
            x, y = np.abs(transform(inverse(pose), things)).T
            if ((x < HALF_L + BESIDE) & (y < HALF_W + BESIDE)).any():
                return False
        return True

    def _follow(self, t):
        f = self.follower
        if not f.ready(t):
            self.held, self._cmd = 'blind', (0.0, 0.0)
            return
        cmd = f.step(t, self.pose, self._next_pace if t < self._next_look else self._pace(), self._v)
        if f.over:
            self.state, self._cmd = f.over, (0.0, 0.0)
            return
        if t >= self._next_look:
            self._next_look, self._next_pace = t + 0.1, self._pace()
            self.held = 'blocked' if cmd != (0.0, 0.0) and not self._room_for(*cmd) else None
        self._cmd = (0.0, 0.0) if self.held else cmd
        if self._still is None or self._cmd == (0.0, 0.0) or np.hypot(*(self.pose[:2] - self._still[1][:2])) > 0.03 \
                or abs(wrap(self.pose[2] - self._still[1][2])) > 0.15:
            self._still = (t, self.pose.copy())
        elif t - self._still[0] > NO_HEADWAY:
            self.state = 'stuck'

    def may_drive(self, t):
        """Is it us who drives, and do we see where we are going?"""
        engaged = self._motors is None or self._motors[3] and t - self._motors[0] < STM32_QUIET
        return engaged and t - min(self._heard.values()) < SENSOR_QUIET

    def control(self, t):
        if self.state != 'calibrating':
            self._find_place(t)
        if self.state == 'driving':
            if self.may_drive(t):
                self._drive(t)
            else:                                   # start afresh from standstill when it is our turn again
                self._cmd = (0.0, 0.0)
                self._next_plan = self._no_route = self._recoveries = 0
                self._still = self._area = self._recover_until = None
                self._retreat_from, self._retreated, self._bump_at, self._step_back = None, False, None, None
                self._push.clear()
        elif self.state == 'following':
            if self.may_drive(t):
                self._follow(t)
            else:
                self._cmd, self._still, self.held, self._next_look = (0.0, 0.0), None, None, 0.0
                self._push.clear()
        if not self.busy:
            self._cmd, self.follower = (0.0, 0.0), None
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
