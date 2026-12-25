"""python3 test.py runs these in parallel; python3 -m unittest runs them one by one."""
import ast
import os
import unittest
from pathlib import Path

os.environ.setdefault('OPENBLAS_NUM_THREADS', '1')
import numpy as np

import corner
from rover import matcher
from rover.geometry import inverse, transform
from rover.params import HALF_L, HALF_W, V_MAX
from sim.simulation import DT, Simulation
from sim.vehicle import WATCHDOG, Vehicle
from sim.world import World, box, random_room


class Separation(unittest.TestCase):
    def test_autonomy_never_imports_the_simulator(self):
        for f in Path('rover').glob('*.py'):
            for node in ast.walk(ast.parse(f.read_text())):
                names = [a.name for a in node.names] if isinstance(node, ast.Import) else \
                    [node.module or ''] if isinstance(node, ast.ImportFrom) else []
                self.assertFalse([n for n in names if n.split('.')[0] in ('sim', 'web')], f)


class Physics(unittest.TestCase):
    def test_ray_distances(self):
        w = World(4, 3)
        w.add(box(3, 1.5, 0.4, 0.4), low=True)
        o = np.array([[1.0, 1.5]] * 3)
        a = np.array([0, np.pi / 2, np.pi])
        np.testing.assert_allclose(w.cast(o, a), [3, 1.5, 1])                 # the LiDAR looks over it
        np.testing.assert_allclose(w.cast(o, a, low=True), [1.8, 1.5, 1])     # the ToF sensors do not

    def test_contact_is_exact(self):
        w = World(4, 4)
        for gap, hit in ((0.001, False), (-0.001, True)):
            self.assertEqual(w.hits_box((HALF_L + gap, 2, 0), HALF_L, HALF_W), hit)
            self.assertEqual(w.hits_box((HALF_W + gap, 2, np.pi / 2), HALF_L, HALF_W), hit)
        w.add(box(2, 2, 0.04, 0.04))                                          # a table leg inside the outline
        self.assertTrue(w.hits_box((2.1, 2.05, 0.3), HALF_L, HALF_W))

    def test_car_stops_when_the_pi_goes_quiet(self):
        v, w = Vehicle((5, 5, 0), np.random.default_rng(0)), World(10, 10)
        v.send(0, 1, 1)
        for n in range(1, 13):
            v.step(n * DT, DT, w)
        self.assertGreater(v.wheels.min(), 0.15)
        for n in range(13, 75):
            v.step(n * DT, DT, w)
        self.assertLess(np.abs(v.wheels).max(), 0.01)
        self.assertLess(v.pose[0] - 5, V_MAX * (WATCHDOG + 0.4))


class Localisation(unittest.TestCase):
    def test_scan_is_matched_back_to_the_true_pose(self):
        world = World(5, 4)
        world.add(box(3.5, 1, 0.8, 0.5, 0.4))
        ang = np.linspace(-np.pi, np.pi, 500, endpoint=False)
        rng = np.random.default_rng(3)

        def look(pose):
            r = world.cast(np.repeat(np.array([pose[:2]]), 500, 0), ang + pose[2]) + rng.normal(0, 0.012, 500)
            return np.stack([r * np.cos(ang), r * np.sin(ang)], -1)
        first, second = np.array([1.5, 2, 0.2]), np.array([1.75, 2.1, 0.45])
        surface = matcher.Surface(transform(first, look(first)))
        guess = second + (0.08, -0.06, 0.06)
        pose, _, _ = matcher.match(surface, look(second), guess, (0.1, 0.1, 0.1))
        off = transform(inverse(second), pose[:2])
        self.assertLess(np.hypot(*off), 0.02)
        self.assertLess(abs(pose[2] - second[2]), 0.01)


def corridor():
    """Open 6 x 3 m room, rover at the left, looking along it."""
    return World(6, 3), (0.8, 1.5, 0.0)


class Driving(unittest.TestCase):
    def reach(self, world, start, goal, seed=0, limit=90):
        sim = Simulation(world, start, seed)
        sim.set_goal(*goal)
        return sim, sim.run(limit)

    def test_goes_round_a_low_box_the_lidar_cannot_see(self):
        for seed, y in enumerate((1.5, 1.38, 1.64)):
            world, start = corridor()
            world.add(box(2.8, y, 0.2, 0.3), low=True)
            sim, state = self.reach(world, start, (5, 1.5), seed)
            self.assertEqual((state, sim.vehicle.collisions), ('arrived', 0))
            self.assertTrue(sim.autonomy.grid.low_obstacles.any())

    def test_the_low_box_is_hit_without_the_tof_sensors(self):
        """Shows the test above means something."""
        world, start = corridor()
        world.add(box(2.8, 1.5, 0.2, 0.3), low=True)
        sim = Simulation(world, start)
        sim.sensors.tof = lambda pose, world: np.full(5, np.inf)
        sim.set_goal(5, 1.5)
        sim.run(30)
        self.assertGreater(sim.vehicle.collisions, 0)

    def test_low_box_beside_the_nose(self):
        """In the blind spot between the front sensors and the front corner (see corner.py)."""
        for seed in range(4):
            _, arrived, contact, _ = corner.trial((1, seed))
            self.assertEqual((arrived, contact), (True, False), seed)

    def test_box_dropped_in_the_way(self):
        for low in (False, True):
            world, start = corridor()
            sim = Simulation(world, start, 4)
            sim.set_goal(5, 1.5)
            while sim.vehicle.pose[0] < 1.8:
                sim.step()
            world.add(box(sim.vehicle.pose[0] + 0.75, 1.5, 0.3, 0.5), low=low)
            self.assertEqual((sim.run(90), sim.vehicle.collisions), ('arrived', 0), f'low={low}')

    def test_box_dropped_right_in_front(self):
        """It has stopped a few centimetres short; turning there would brush the box with a corner."""
        for seed, (gap, y, width) in enumerate(((0.18, 0, 0.15), (0.16, 0.08, 0.2), (0.20, -0.08, 0.3), (0.18, 0.12, 0.15))):
            world, start = corridor()
            sim = Simulation(world, start, seed)
            sim.set_goal(5, 1.5)
            while sim.vehicle.pose[0] < 1.8:
                sim.step()
            x, side = sim.vehicle.pose[0] + HALF_L + gap, sim.vehicle.pose[1] + y
            world.add(box(x + 0.1, side, 0.2, width, 0.2), low=True)
            self.assertEqual((sim.run(90), sim.vehicle.collisions), ('arrived', 0), seed)

    def test_says_so_when_there_is_no_way(self):
        world, start = corridor()
        world.add(box(3, 1.5, 0.1, 3))
        sim, state = self.reach(world, start, (5, 1.5))
        self.assertEqual((state, sim.vehicle.collisions), ('unreachable', 0))

    def test_gap_narrower_than_the_car(self):
        world, start = corridor()
        world.add(box(3, 0.68, 0.1, 1.36))
        world.add(box(3, 2.32, 0.1, 1.36))                                    # 28 cm left; the car is 32 wide
        sim, state = self.reach(world, start, (5, 1.5))
        self.assertEqual((state, sim.vehicle.collisions), ('unreachable', 0))

    def test_goal_on_furniture_ends_beside_it(self):
        world, start = corridor()
        world.add(box(4, 1.5, 0.3, 0.3))
        sim, state = self.reach(world, start, (4, 1.5))
        self.assertEqual((state, sim.vehicle.collisions), ('arrived', 0))
        self.assertLess(np.hypot(*(sim.vehicle.pose[:2] - (4, 1.5))), 0.75)

    def test_stop_button(self):
        world, start = corridor()
        sim = Simulation(world, start)
        sim.set_goal(5, 1.5)
        for _ in range(200):
            sim.step()
        x = sim.vehicle.pose[0]
        sim.autonomy.cancel()
        for _ in range(100):
            sim.step()
        self.assertLess(sim.vehicle.pose[0] - x, 0.15)
        self.assertLess(np.abs(sim.vehicle.wheels).max(), 0.01)

    def test_same_room_number_is_the_same_room(self):
        a, b = random_room(12), random_room(12)
        np.testing.assert_array_equal(a[0].a, b[0].a)
        np.testing.assert_array_equal(a[1], b[1])


if __name__ == '__main__':
    unittest.main()
