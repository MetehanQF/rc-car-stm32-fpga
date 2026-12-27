"""Lines on the floor: what the line sensor and the camera make of them, and the car that goes along them."""
import io
import os
import tempfile
import unittest

os.environ.setdefault('OPENBLAS_NUM_THREADS', '1')
import numpy as np
from PIL import Image, ImageOps

import track as bench
from panel.recorder import Recorder
from rover import lane
from rover.geometry import compose, inverse, transform
from rover.line import GAP, LEAD, Eyes, LineFollower
from rover.params import EYES
from sim import track
from sim.eye import picture
from sim.simulation import DT, Simulation
from sim.world import World, box


def above(at, width=0.019, floor=600, tape=2300):
    """What the eyes take with a line so far to the left of the middle."""
    covered = np.clip((width / 2 + 0.004 - np.abs(EYES - at)) / 0.008, 0, 1)
    return 1 / (covered / tape + (1 - covered) / floor)


def straight(long=6.0, gap=None):
    """A room with a line along x; `gap` is (from, to). The car stands on its beginning."""
    world = World(long, 2.4)
    ends = [(0.5, long - 0.6)] if gap is None else [(0.5, gap[0]), (gap[1], long - 0.6)]
    world.tapes = [(np.array([(a, 1.2), (b, 1.2)]), 0.019) for a, b in ends]
    return world, (0.7, 1.2, 0.0)


class Seeing(unittest.TestCase):
    def test_where_the_line_is(self):
        eyes = Eyes()
        for at in (*np.arange(0, 0.031, 0.002), *np.arange(0.03, -0.031, -0.002)):
            self.assertAlmostEqual(eyes.read(above(at), at).at, at, delta=0.004)
        self.assertIsNone(eyes.read(above(1.0)).at)

    def test_a_floor_without_a_line(self):
        rng = np.random.default_rng(1)
        eyes = Eyes()
        for _ in range(200):
            self.assertIsNone(eyes.read(rng.uniform(550, 850, 8)).at)

    def test_across_and_corners(self):
        eyes = Eyes()
        eyes.read(above(0.0))
        r = eyes.read(np.full(8, 2300.0))
        self.assertTrue(r.wide and r.left and r.right)
        r = eyes.read(np.where(EYES > -0.01, 2300.0, 600.0))
        self.assertTrue(r.wide and r.left and not r.right)
        self.assertFalse(eyes.read(above(0.02)).wide)

    def test_of_two_lines_the_nearer_one(self):
        eyes = Eyes()
        eyes.read(above(0.0))
        both = np.maximum(above(-0.02), above(0.024))
        self.assertLess(eyes.read(both, -0.01).at, 0)
        self.assertGreater(eyes.read(both, 0.01).at, 0)

    def test_the_lane_in_the_picture(self):
        for seed in range(8):
            world, start, course, width = track.lane(seed)
            spots = lane.candidates(picture(world, start))
            a, b, c = lane.fit(spots, lane.search(spots, width), width)[0]
            true = transform(inverse(start), course)
            true = true[(true[:, 0] > 0.45) & (true[:, 0] < 0.9) & (np.abs(true[:, 1]) < 0.5)]
            off = np.abs(a + b * true[:, 0] + c * true[:, 0] ** 2 - true[:, 1])
            self.assertLess(off.max(), 0.08, seed)                              # nobody told how exactly it stands in the middle

    def test_light_tape_on_a_dark_floor(self):
        world, start, _, width = track.lane(3)
        dark = picture(world, start)
        out = io.BytesIO()
        ImageOps.invert(Image.open(io.BytesIO(dark))).save(out, 'JPEG')
        ways = [lane.fit(spots, lane.search(spots, width), width)[0] for spots in map(lane.candidates, (dark, out.getvalue()))]
        x = np.linspace(0.45, 0.9, 10)
        off = np.polynomial.polynomial.polyval(x, ways[0]) - np.polynomial.polynomial.polyval(x, ways[1])
        self.assertLess(np.abs(off).max(), 0.03)

    def test_no_lane_where_there_is_none(self):
        world = World(5, 5)
        for heading in np.arange(0, 6, 0.7):
            self.assertIsNone(lane.search(lane.candidates(picture(world, (2.5, 2.5, heading))), 0.55))


class Following(unittest.TestCase):
    def drive(self, world, start, kind='line', seconds=60, until=lambda sim: False, seed=3, **more):
        sim = Simulation(world, start, seed, stm32=True)
        for _ in range(round(2 / DT)):
            sim.step()
        sim.car.follow(kind, **more)
        end = sim.t + seconds
        while sim.t < end and sim.autonomy.busy and not until(sim):
            sim.step()
        return sim

    def test_stops_where_the_line_ends(self):
        world, start = straight(4.0)
        sim = self.drive(world, start)
        self.assertEqual((sim.autonomy.state, sim.vehicle.collisions), ('off_track', 0))
        self.assertLess(abs(sim.vehicle.pose[0] - 3.4), 0.08)                 # its middle where the tape ends
        self.assertEqual(sim.autonomy._cmd, (0.0, 0.0))

    def test_is_recorded(self):
        world, start = straight(3.0)
        with tempfile.TemporaryDirectory() as folder:
            sim = Simulation(world, start, 3, stm32=True)
            recorder = Recorder(sim.car, folder, start=False)
            for _ in range(100):
                sim.step()
            sim.car.follow('line')
            while sim.t < 60 and recorder.last is None:
                sim.step()
                if sim.n % 10 == 0:
                    recorder.look()
            self.assertEqual((recorder.last['to'], recorder.last['by'], recorder.last['result']), ('Çizgi takibi', 'auto', 'off_track'))
            recorder.close()
            recorder.look()                                                    # comes too late, and does no harm
            self.assertIsNone(recorder.now)

    def test_goes_over_a_gap(self):
        world, start = straight(5.0, gap=(2.2, 2.2 + GAP - 0.04))
        sim = self.drive(world, start, until=lambda sim: sim.vehicle.pose[0] > 3.2)
        self.assertGreater(sim.vehicle.pose[0], 3.2)
        self.assertLess(abs(sim.vehicle.pose[1] - 1.2), 0.02)

    def test_waits_for_what_stands_on_the_line(self):
        for low in (False, True):
            world, start = straight()
            things = len(world.shapes)
            world.add(box(2.6, 1.2, 0.2, 0.3), low=low)
            sim = self.drive(world, start, seconds=25)
            self.assertEqual((sim.autonomy.state, sim.autonomy.held, sim.vehicle.collisions), ('following', 'blocked', 0))
            self.assertGreater(sim.vehicle.pose[0], 1.9)
            for of in (world.shapes, world.heights, world.stuff):
                del of[things:]
            world._build()
            if not low:                                                        # low ones stay on the map until it has looked again
                while sim.t < 60 and sim.vehicle.pose[0] < 3.2:
                    sim.step()
                self.assertGreater(sim.vehicle.pose[0], 3.2)

    def test_stops_without_news_and_when_told(self):
        world, start = straight()
        sim = self.drive(world, start, seconds=3)
        sim.board.board_to_pi = False
        for _ in range(60):
            sim.step()
        self.assertEqual(sim.board.wheels, (0, 0))
        sim.board.board_to_pi = True
        sim = self.drive(world, start, seconds=3)
        self.assertGreater(sim.vehicle.wheels.mean(), 0.05)
        sim.autonomy.follower.sees = lambda *_: None                          # the line sensor falls silent, nothing else does
        for _ in range(60):
            sim.step()
        self.assertEqual((sim.board.wheels, sim.autonomy.held), ((0, 0), 'blind'))
        sim.car.stop()
        self.assertEqual((sim.autonomy.state, sim.autonomy.follower), ('idle', None))

    def test_a_goal_ends_it_and_a_forbidden_area_holds_it(self):
        world, start = straight()
        sim = self.drive(world, start, seconds=2)
        sim.car.add_zone([[1.5, -0.6], [2.2, -0.6], [2.2, 0.6], [1.5, 0.6]])
        while sim.t < 25:
            sim.step()
        self.assertEqual((sim.autonomy.state, sim.autonomy.held), ('following', 'blocked'))
        self.assertLess(sim.vehicle.pose[0] - start[0] + 0.174, 1.5)
        sim.car.set_goal(0.0, 0.0)
        self.assertEqual((sim.autonomy.state, sim.autonomy.follower), ('driving', None))

    def test_refuses(self):
        world, start = straight()
        sim = Simulation(world, (start[0], 0.7, 0.0), 3, stm32=True)
        with self.assertRaisesRegex(ValueError, 'no line sensor'):
            sim.car.follow('line')
        for _ in range(100):
            sim.step()
        with self.assertRaisesRegex(ValueError, 'no line'):
            sim.car.follow('line')
        with self.assertRaisesRegex(ValueError, 'bad width'):
            sim.car.follow('lane', 0.3)
        sim.car.camera = None
        with self.assertRaisesRegex(ValueError, 'no camera'):
            sim.car.follow('lane')

    def test_a_lane_that_is_not_there(self):
        sim = self.drive(World(5, 4), (1.5, 2.0, 0.0), 'lane', seconds=20)
        self.assertEqual(sim.autonomy.state, 'off_track')
        self.assertLess(np.hypot(*(sim.vehicle.pose[:2] - (1.5, 2.0))), 0.02)

    def test_stops_where_the_lane_ends(self):
        world = World(6, 3)
        world.tapes = [(np.array([(0.5, y), (3.0, y)]), 0.03) for y in (1.22, 1.78)]
        sim = self.drive(world, (0.9, 1.5, 0.0), 'lane', width=0.56)
        self.assertEqual((sim.autonomy.state, sim.vehicle.collisions), ('off_track', 0))
        self.assertGreater(sim.vehicle.pose[0], 2.4)
        self.assertLess(sim.vehicle.pose[0], 3.3)
        self.assertLess(abs(sim.vehicle.pose[1] - 1.5), 0.03)

    def test_the_map_moves_under_it(self):
        f, g = LineFollower(), LineFollower()
        shift, pose = np.array([3.0, -2.0, 1.0]), np.zeros(3)
        for k in range(80):
            took = above(0.0) if k < 20 else above(1.0)
            f.sees(k * 0.02, took), g.sees(k * 0.02, took)
            if k == 30:
                g.moved(shift)
            v, w = f.step(k * 0.02, pose)
            np.testing.assert_allclose(g.step(k * 0.02, pose if k < 30 else compose(shift, pose)), (v, w), atol=1e-6)
            pose = compose(pose, (v * 0.0207, 0, w * 0.0207))


    def test_standing_teaches_it_no_bend(self):
        f = LineFollower()
        for k in range(300):
            f.sees(k * 0.02, above(0.012))
            v, w = f.step(k * 0.02, np.zeros(3))
        self.assertEqual(f.bend, 0)
        self.assertLess(w, 0.15)


class Rounds(unittest.TestCase):
    """A whole round each (track.py does more of them)."""
    def go(self, kind, seed):
        _, round_, state, rounds, _, most, over, contacts, _ = bench.trial((seed, kind))
        self.assertTrue(round_, f'{state} after {rounds:.2f}')
        self.assertEqual(contacts, 0)
        return most, over

    def test_bends(self):
        self.assertLess(self.go('bends', 100)[0], 0.035)

    def test_corners(self):
        self.go('corners', 100)

    def test_gaps(self):
        self.go('gaps', 100)

    def test_crossing(self):
        self.go('crossing', 100)

    def test_lane(self):
        self.assertLessEqual(self.go('lane', 100)[1], 0)


if __name__ == '__main__':
    unittest.main()
