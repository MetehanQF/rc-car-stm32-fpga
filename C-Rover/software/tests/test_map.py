"""The map: it grows with the house, outlives a power cut, and the car finds itself on it."""
import copy
import os
import tempfile
import unittest
from pathlib import Path

os.environ.setdefault('OPENBLAS_NUM_THREADS', '1')
import numpy as np

from rover import locate
from rover.geometry import compose, inverse, transform, wrap
from rover.grid import BLOCK, LARGEST, RES, GridMap
from rover.store import Keeper
from sim.simulation import Simulation
from sim.survey import look, spots, survey
from sim.world import World, random_house, random_room


def find(grid, pts):
    steps = locate.search(grid, pts, pts)
    while True:
        try:
            next(steps)
        except StopIteration as end:
            return end.value[0]


class Flat:
    """One flat and its map, made once for all tests."""
    made = {}

    def __new__(cls, seed=1):
        if seed not in cls.made:
            flat = object.__new__(cls)
            flat.world, flat.start, flat.places = random_house(seed)
            flat.grid = survey(flat.world, flat.start, np.random.default_rng(seed))
            cls.made[seed] = flat
        return cls.made[seed]


class Growing(unittest.TestCase):
    def test_what_was_drawn_stays_where_it_is(self):
        grid = GridMap()
        here = np.array([[1.0, 0.5]])
        for _ in range(3):
            grid.add_scan(np.zeros((1, 2)), here)
        before = grid.log[grid.at(here)]
        for far in ([30.0, 2.0], [-25.0, -31.0], [3.0, 28.0]):
            grid.make_room(np.array([far]))
            self.assertTrue(grid.holds(np.array([far]))[0])
            np.testing.assert_array_equal(grid.log[grid.at(here)], before)
        np.testing.assert_allclose(grid.surface_points(), here, atol=1e-6)
        self.assertEqual({getattr(grid, k).shape for k in ('low', 'low_from', 'bumped', 'count', 'cx', 'cy', 'checked')}, {grid.log.shape})
        self.assertTrue(np.isinf(grid.low_from[grid.at(np.array([[29.0, 1.0]]))]).all())

    def test_not_without_end(self):
        grid = GridMap()
        grid.make_room(np.array([[1e6, 0.0]]))
        self.assertLessEqual(max(grid.log.shape), LARGEST)
        grid.add_scan(np.zeros((2, 2)), np.array([[1e6, 0.0], [2.0, 0.0]]))      # the one it can hold is drawn, the other nowhere
        self.assertEqual(int((grid.log > 0.6).sum()), 1)
        self.assertFalse(grid.near(float('nan'), 0) or grid.near(50, 0))
        self.assertTrue(grid.near(1, 0))

    def test_a_corridor_longer_than_the_old_map(self):
        sim = Simulation(World(16, 2.2), (0.8, 1.1, 0.0), 1)
        sim.set_goal(7, 1.1)
        self.assertEqual(sim.run(60), 'arrived')
        sim.set_goal(15, 1.1)
        self.assertEqual((sim.run(120), sim.vehicle.collisions), ('arrived', 0))
        self.assertGreater(sim.autonomy.grid.log.shape[1], 2 * BLOCK)
        self.assertGreater(sim.autonomy.grid.log.shape[1] * RES, 14)


class OnDisk(unittest.TestCase):
    def setUp(self):
        self.folder = tempfile.TemporaryDirectory()
        self.addCleanup(self.folder.cleanup)
        self.file = Path(self.folder.name) / 'new/map.npz'
        self.grid = GridMap()
        for x in (1.0, 1.5):
            for _ in range(3):
                self.grid.add_scan(np.zeros((1, 2)), np.array([[x, 0.5]]))

    def test_comes_back_as_it_was(self):
        Keeper(self.file).tend(self.grid, 0, now=True)
        back = Keeper(self.file).load()
        np.testing.assert_allclose(np.sort(back.surface_points(), 0), np.sort(self.grid.surface_points(), 0))
        for pts in ([[1.0, 0.5]], [[0.5, 0.25]]):
            np.testing.assert_array_equal(back.log[back.at(np.array(pts))], self.grid.log[self.grid.at(np.array(pts))])

    def test_a_damaged_file_costs_only_the_last_save(self):
        keeper = Keeper(self.file)
        keeper.tend(self.grid, 0, now=True)
        self.grid.add_scan(np.zeros((1, 2)), np.array([[2.0, 0.5]]))
        keeper.tend(self.grid, 100, now=True)
        whole = self.file.read_bytes()
        for damage in (whole[:len(whole) // 2], b'', b'something else'):
            self.file.write_bytes(damage)
            self.assertEqual(len(Keeper(self.file).load().surface_points()), 2)
        (self.file.parent / 'map.npz.before').unlink()
        self.assertIsNone(Keeper(self.file).load())

    def test_saves_now_and_then_and_only_what_is_new(self):
        keeper = Keeper(self.file)
        self.assertIsNone(keeper.load())
        keeper.tend(GridMap(), 0, now=True)
        self.assertFalse(self.file.exists(), 'nothing is known yet')
        keeper.tend(self.grid, 1, now=True)
        first = self.file.stat().st_mtime_ns
        self.grid.version += 1
        keeper.tend(self.grid, 5)
        self.assertEqual(self.file.stat().st_mtime_ns, first)
        keeper.tend(self.grid, 40)
        keeper._writing.join()
        self.assertGreater(self.file.stat().st_mtime_ns, first)

    def test_forgetting_puts_it_aside(self):
        keeper = Keeper(self.file)
        keeper.tend(self.grid, 0, now=True)
        keeper.forget()
        self.assertIsNone(Keeper(self.file).load())
        self.assertTrue((self.file.parent / 'map.npz.old').exists())

    def test_a_disk_that_cannot_be_written(self):
        self.file.parent.write_text('a file where the folder should be')
        Keeper(self.file).tend(self.grid, 0, now=True)              # says so and goes on


class Finding(unittest.TestCase):
    def test_itself_anywhere_in_the_flat(self):
        flat, rng = Flat(), np.random.default_rng(3)
        places = spots(flat.world, flat.start)
        for x, y in places[rng.integers(len(places), size=5)]:
            pose = np.array([x, y, rng.uniform(-np.pi, np.pi)])
            found, true = find(flat.grid, look(flat.world, pose, rng)), compose(inverse(flat.start), pose)
            self.assertIsNotNone(found)
            self.assertLess(np.hypot(*(found - true)[:2]), 0.05)
            self.assertLess(abs(wrap(found[2] - true[2])), 0.03)

    def test_itself_on_a_map_that_is_not_finished(self):
        for seed in (1304, 1311, 1317):
            world, start, goal = random_room(seed)
            sim = Simulation(world, start, seed)
            sim.set_goal(*goal)
            while sim.t < 4:
                sim.step()
            grid = copy.deepcopy(sim.autonomy.grid)                 # the last save, then it drives on and is switched off
            while sim.t < 9 and sim.autonomy.state == 'driving':
                sim.step()
            found = find(grid, look(world, sim.vehicle.pose, np.random.default_rng(seed)))
            self.assertIsNotNone(found, seed)
            self.assertLess(np.hypot(*(found - compose(inverse(start), sim.vehicle.pose))[:2]), 0.1)

    def test_but_not_in_another(self):
        flat, other, rng = Flat(), Flat(2), np.random.default_rng(4)
        places = spots(other.world, other.start)
        for x, y in places[rng.integers(len(places), size=5)]:
            self.assertIsNone(find(flat.grid, look(other.world, np.array([x, y, 1.0]), rng)))

    def test_nor_where_two_places_look_the_same(self):
        world, rng = World(4, 4), np.random.default_rng(5)           # an empty square room: four headings fit
        grid = survey(world, np.array([1.0, 2.0, 0.0]), rng, 40)
        self.assertIsNone(find(grid, look(world, np.array([1.3, 1.6, 0.4]), rng)))


class TheNextDay(unittest.TestCase):
    def begin(self, folder, at, seed=1):
        flat = Flat(seed)
        file = Path(folder) / 'map.npz'
        if not file.exists():
            Keeper(file).tend(flat.grid, 0, now=True)
        self.file, self.written = file, file.stat().st_mtime_ns
        return flat, Simulation(flat.world, at, 1, stm32=True, keeper=Keeper(file), origin=flat.start)

    def go_on(self, sim, until, limit):
        end = sim.t + limit
        while sim.t < end and not until():
            sim.step()
        return bool(until())

    def test_it_knows_the_house_and_drives_to_another_room(self):
        with tempfile.TemporaryDirectory() as folder:
            flat, sim = self.begin(folder, (*Flat().places[0], 2.0))
            self.assertEqual(sim.autonomy.place, 'searching')
            self.assertTrue(self.go_on(sim, lambda: sim.autonomy.place == 'found', 12))
            self.assertLess(sim.error()[0], 0.03)
            self.assertEqual([e[3] for e in sim.car.events if e[2] == 'place'], ['searching', 'found'])
            self.go_on(sim, lambda: False, 1)
            self.assertEqual(self.file.stat().st_mtime_ns, self.written, 'not saved over before it has proved itself')
            sim.set_goal(*flat.places[1])
            self.assertEqual((sim.run(sim.t + 120), sim.vehicle.collisions), ('arrived', 0))
            self.assertLess(np.hypot(*(sim.vehicle.pose[:2] - flat.places[1])), 0.25)
            sim.car.save(now=True)
            self.assertGreater(self.file.stat().st_mtime_ns, self.written)

    def test_in_a_strange_house_the_saved_map_is_left_alone(self):
        with tempfile.TemporaryDirectory() as folder:
            self.begin(folder, (*Flat().places[0], 0.0))
            other = Flat(2)
            sim = Simulation(other.world, (*other.places[0], 0.0), 1, stm32=True, keeper=Keeper(self.file))
            self.go_on(sim, lambda: False, 6)
            self.assertEqual(sim.autonomy.place, 'searching')
            x, y = sim.vehicle.pose[:2]
            sim.car.set_goal(0.5, 0.0)                              # it can be driven all the same
            self.go_on(sim, lambda: np.hypot(*(sim.vehicle.pose[:2] - (x, y))) > 0.2, 20)
            self.assertGreater(np.hypot(*(sim.vehicle.pose[:2] - (x, y))), 0.2)
            sim.car.save(now=True)
            self.assertEqual(self.file.stat().st_mtime_ns, self.written)
            sim.car.forget_map()                                    # "this is my house now"
            self.go_on(sim, lambda: False, 3)
            sim.car.save(now=True)
            self.assertIsNone(sim.autonomy.place)
            self.assertNotEqual(self.file.stat().st_mtime_ns, self.written)

    def test_it_notices_that_it_was_carried(self):
        flat = Flat()
        sim = Simulation(flat.world, (*flat.places[0], 1.0), 2, saved=flat.grid, origin=flat.start)
        self.assertTrue(self.go_on(sim, lambda: sim.autonomy.place == 'found', 12))
        for place in (flat.places[2], flat.places[-1]):
            drawn = int((sim.autonomy.grid.log > 0.6).sum())
            sim.vehicle.pose = np.array([*place, -1.0])
            self.go_on(sim, lambda: False, 1)
            self.assertTrue(self.go_on(sim, lambda: sim.autonomy.state != 'lost' and sim.error()[0] < 0.05, 25))
            self.assertLess(abs(int((sim.autonomy.grid.log > 0.6).sum()) - drawn), 60, 'and drew nothing in the wrong place')


if __name__ == '__main__':
    unittest.main()
