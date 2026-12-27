"""What real homes have and bare rooms do not: people, a cat, glass, mirrors, stairs. And the LiDAR carried by hand."""
import os
import tempfile
import unittest
from pathlib import Path

os.environ.setdefault('OPENBLAS_NUM_THREADS', '1')
import numpy as np

import walk
from rover import house_file, matcher
from rover.carried import Carried, examine
from rover.geometry import compose, inverse
from rover.grid import GridMap
from sim.life import GLASS, MIRROR
from sim.simulation import DT, Simulation
from sim.stroll import walked
from sim.survey import look
from sim.world import World, box


class Legs:
    """Somebody whose place a test decides: `where(t, car)` gives the middle and the speed."""
    def __init__(self, where, low=False):
        self.where, self.low, self.speed, self.at = where, low, 0.0, None

    def step(self, t, dt, car):
        self.at, self.speed = self.where(t, car)

    def parts(self):
        if self.at is not None and self.low:
            yield box(*self.at, 0.34, 0.12, 0.0), True, 0.22
        elif self.at is not None:
            for side in (0.1, -0.1):
                yield box(self.at[0], self.at[1] + side, 0.12, 0.12, 0.0), False, np.inf


def corridor(*movers, long=11, wide=1.4):
    world = World(long, wide)
    world.movers.extend(movers)
    return world, (1.0, wide / 2, 0.0)


class Light(unittest.TestCase):
    def test_glass_and_mirror(self):
        world = World(6, 4)
        world.add(box(3, 2, 0.04, 2), stuff=GLASS)
        at = np.array([[1.0, 2.0]] * 3)
        r = world.cast(at, np.radians([0, 8, 20]))
        self.assertAlmostEqual(r[0], 1.98, 2)                       # squarely it shines back
        self.assertAlmostEqual(r[1], 1.98 / np.cos(np.radians(8)), 2)
        self.assertAlmostEqual(r[2], 5 / np.cos(np.radians(20)), 2)  # and else it lets the wall behind it be seen
        world = World(6, 4)
        world.add(box(5.98, 2, 0.04, 2), stuff=MIRROR)
        self.assertAlmostEqual(world.cast(at[:1], np.zeros(1))[0], 4.96 + 5.96, 2)       # the wall behind one's back


class People(unittest.TestCase):
    def test_somebody_walking_ahead_does_not_hold_its_place(self):
        """In a bare corridor the legs before the car are all that says how far it has come."""
        world, start = corridor(Legs(lambda t, car: (np.array([min(car[0] + 0.8, 10.2), 0.7]), 0.3)))
        sim = Simulation(world, start, 1)
        sim.set_goal(8.5, 0.7)
        self.assertEqual(sim.run(80), 'arrived')
        self.assertLess(sim.max_error, 0.25)

    def test_legs_are_told_from_walls(self):
        world = World(8, 4)
        for x, y in ((4, 1.8), (4, 2.05)):
            world.add(box(x, y, 0.12, 0.12, 0.3))
        pts = look(world, np.array([2, 2, 0.0]), np.random.default_rng(1))
        on_leg = np.hypot(pts[:, 0] - 2, np.minimum(np.abs(pts[:, 1] + 0.2), np.abs(pts[:, 1] - 0.05))) < 0.15
        wide = matcher.firm(pts)
        self.assertGreater(on_leg.sum(), 8)
        self.assertFalse(wide[on_leg].any())
        self.assertGreater(wide[~on_leg].mean(), 0.97)

    def test_waits_in_front_of_a_shut_way_and_goes_on(self):
        for low in (False, True):                                   # somebody, and a cat
            world, start = corridor(*(Legs(lambda t, car, y=y: (np.array([5.0, y]) if 6 < t < 32 else None, 0.0), low) for y in (0.25, 0.7, 1.15)))
            sim = Simulation(world, start, 2)
            sim.set_goal(8, 0.7)
            waited = False
            while sim.t < 95 and sim.autonomy.state in ('calibrating', 'driving'):
                sim.step()
                waited |= sim.autonomy.waiting
            self.assertEqual((sim.autonomy.state, sim.vehicle.collisions, waited), ('arrived', 0, True), low)

    def test_a_leg_that_has_gone_is_no_low_thing(self):
        world, start = corridor(Legs(lambda t, car: (np.array([2.0, 0.7 - 0.55 * np.cos(1.5 * t)]), 1.0)), wide=3)
        sim = Simulation(world, start, 3)
        for _ in range(round(8 / DT)):
            sim.step()
        world.movers[0].where = lambda t, car: (None, 0.0)
        sim.set_goal(6, 1.5)
        self.assertEqual(sim.run(40), 'arrived')

    def test_glass_is_remembered_in_one_piece(self):
        grid = GridMap()
        grid.log[:] = -1
        grid.bump((0, 0, 0), 10.0)
        between = grid.at(np.array([0.21, 0.5]))
        grid.bump((0, 1.0, 0.1), 20.0)
        self.assertTrue(grid.bumped[between])
        grid.forget_bumps(900.0)
        self.assertTrue(grid.bumped[between])
        grid.bump((3, 0, 2.0), 900.0)                               # something else, on its own
        grid.forget_bumps(1000.0)
        self.assertFalse(grid.bumped[grid.at(compose((3, 0, 2.0), (0.21, 0, 0))[:2])])


class Stairs(unittest.TestCase):
    def towards(self, angle, fitted):
        """Straight at the edge of a wide hole, the goal behind it."""
        world = World(7, 6)
        world.holes.append(box(4.2, 3, 1.2, 3.4))
        back = np.array([np.cos(angle), np.sin(angle)])
        start = np.array([3.6, 3.0]) - 1.6 * back
        sim = Simulation(world, (*start, angle), 1, stm32=True)
        see = sim.sensors.floor
        sim.sensors.floor = lambda pose, world: see(pose, world) if fitted else (-1, -1, -1)
        sim.set_goal(6.2, 3.0)
        while sim.t < 110 and not sim.vehicle.fallen and sim.autonomy.state in ('calibrating', 'driving'):
            sim.step()
        return sim

    def test_stops_and_goes_round(self):
        for angle in (0.0, 0.7):
            sim = self.towards(angle, True)
            self.assertFalse(sim.vehicle.fallen, angle)
            self.assertEqual((sim.autonomy.state, sim.vehicle.collisions), ('arrived', 0), angle)
            self.assertGreater(sim.autonomy.drops, 0)

    def test_and_falls_without_the_sensors(self):
        self.assertTrue(self.towards(0.0, False).vehicle.fallen)

    def test_lifted_is_not_stairs(self):
        sim = Simulation(World(5, 4), (1, 2, 0), 1)
        for _ in range(100):
            sim.step()
        sim.autonomy.on_floor(sim.t, (True, True, True))
        sim.autonomy.on_floor(sim.t, (False, False, False))         # it stood still: somebody has picked it up
        self.assertFalse(sim.autonomy.grid.drop.any())


class ByHand(unittest.TestCase):
    def test_a_walk_makes_a_map_the_car_can_use(self):
        world, start = World(9, 5), np.array([1.0, 1.0, 0.3])
        world.add(box(4.5, 1.8, 0.1, 3.6))                          # a wall with a way round its end
        world.add(box(7.5, 4.6, 1.2, 0.6))
        world.add(box(6.6, 0.6, 0.1, 1.2))                          # and a corner behind a gap of 25 cm
        world.add(box(7.9, 1.2, 2.1, 0.1))
        carried, first, off = Carried(), None, []
        with tempfile.TemporaryDirectory() as folder:
            trip = walk.Walk(folder)
            for scan, true in walked(world, start, [np.array([7.5, 3.0])], np.random.default_rng(3)):
                trip.on_scan(scan)
                first = true if first is None else first
                off.append(np.hypot(*(compose(first, trip.map.pose) - true)[:2]))
            self.assertLess(max(off), 0.2)
            self.assertEqual(trip.map.state, 'drawing')
            trip.finish()
            house, raw = trip.files
            grid, _ = house_file.read(Path(house).read_bytes())
            again = walk.load_scans(raw)
        self.assertEqual(len(again), len(trip.scans))
        for scan in again[:30]:
            carried.on_scan(scan)
        self.assertEqual(carried.state, 'drawing')
        sim = Simulation(world, (7.5, 3.0, 2.0), 1, saved=grid, origin=first)
        while sim.autonomy.place != 'found' and sim.t < 20:
            sim.step()
        self.assertEqual(sim.autonomy.place, 'found')
        self.assertLess(sim.error()[0], 0.2)
        sim.set_goal(1.5, 1.5)
        self.assertEqual(sim.run(sim.t + 60), 'arrived')

    def test_shows_where_the_car_does_not_fit(self):
        grid = GridMap()
        grid.log[:] = 0
        grid.log[60:100, 60:140] = -2
        grid.log[59:101, 100] = 2
        for gap, fits in ((6, False), (10, True)):
            grid.log[75:75 + gap, 100] = -2
            found = examine(grid, grid.centre(80 + grid.r0, 70 + grid.c0))
            self.assertTrue(found['reach'][80, 75])
            self.assertEqual((bool(found['reach'][80, 125]), bool(found['narrow'][80, 125])), (fits, not fits))


if __name__ == '__main__':
    unittest.main()
