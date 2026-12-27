"""What the panel adds to driving: the house, tours, photos, recorded drives, messages, measures, battery."""
import base64
import io
import json
import os
import subprocess
import sys
import tempfile
import time
import unittest
import zipfile
from datetime import datetime
from pathlib import Path
from zoneinfo import ZoneInfo

os.environ.setdefault('OPENBLAS_NUM_THREADS', '1')
import numpy as np

from panel.recorder import Recorder
from rover import house_file, planner
from rover.album import Album
from rover.battery import Battery, percent
from rover.bell import Bell, Watch
from rover.geometry import compose, inverse
from rover.grid import GridMap
from rover.home import Home
from rover.params import HALF_L, HALF_W, MEASURES, sensible
from rover.store import Keeper
from sim.simulation import DT, Simulation
from sim.world import World, box
from tests.test_car import simulation


def square(x, y, half):
    return [[x - half, y - half], [x + half, y - half], [x + half, y + half], [x - half, y + half]]


class WithFolder(unittest.TestCase):
    def setUp(self):
        folder = tempfile.TemporaryDirectory()
        self.addCleanup(folder.cleanup)
        self.folder = Path(folder.name)

    def pass_time(self, sim, seconds, until=lambda: False):
        for _ in range(round(seconds / DT)):
            sim.step()
            if until():
                return True
        return False


class House(WithFolder):
    def test_stays_on_disk_and_refuses_nonsense(self):
        home = Home(self.folder / 'home.json')
        home.add_place('  Mutfak\n ', 1, 2)
        home.set_base(0.5, 0.5)
        home.add_zone(square(3, 3, 0.5))
        for bad in (lambda: home.add_place('mutfak', 0, 0), lambda: home.add_place('  ', 0, 0), lambda: home.add_place('x' * 31, 0, 0),
                    lambda: home.add_place('a', float('nan'), 0), lambda: home.add_zone(square(0, 0, 0.01)), lambda: home.add_zone([[0, 0], [1, 1], [1, 0], [0, 1]]),
                    lambda: home.add_zone([[0, 0]] * 3), lambda: home.remove(99)):
            self.assertRaises(ValueError, bad)
        again = Home(self.folder / 'home.json')
        self.assertEqual(again.as_told(), home.as_told())
        self.assertEqual([p['name'] for p in again.places], ['Mutfak'])
        again.add_place('Salon', 0, 0)
        self.assertEqual(len({v['id'] for v in again.places + again.zones}), 3)
        (self.folder / 'home.json').write_text('{"places": [{')
        self.assertEqual(Home(self.folder / 'home.json').places, [])

    def test_goes_with_its_map(self):
        home = Home(self.folder / 'home.json')
        home.add_place('Mutfak', 1, 0)
        sim = Simulation(World(7, 3), (0.8, 1.5, 0.0), 2, stm32=True)
        type(sim.car)(lambda: sim.board, lambda: sim.laser, Keeper(self.folder / 'map.npz'), home)
        self.assertEqual(home.places, [])                       # no map, so nobody knows where that kitchen was
        self.assertTrue((self.folder / 'home.json.old').exists())


class Forbidden(WithFolder):
    def grid(self):
        grid = GridMap()
        here = np.zeros((400, 2))
        a = np.linspace(-np.pi, np.pi, 400)
        for _ in range(5):
            grid.add_scan(here, 3 * np.stack([np.cos(a), np.sin(a)], -1))
        return grid

    def test_the_way_leads_round_it(self):
        grid = self.grid()
        plan, problem = planner.plan(grid, np.array([-1.5, 0, 0]), np.array([1.5, 0]))
        self.assertIsNone(problem)
        self.assertLess(np.abs(plan.path[:, 1]).max(), 0.3)
        grid.forbid([square(0, 0, 0.6)])
        plan, problem = planner.plan(grid, np.array([-1.5, 0, 0]), np.array([1.5, 0]))
        self.assertIsNone(problem)
        self.assertGreater(np.abs(plan.path[:, 1]).max(), 0.6 + HALF_W)
        self.assertTrue(grid.forbids(0, 0) and not grid.forbids(0, 1))
        grid.forbid([[[-0.1, -5], [0.1, -5], [0.1, 5], [-0.1, 5]]])
        self.assertEqual(planner.plan(grid, np.array([-1.5, 0, 0]), np.array([1.5, 0]))[1], 'no route')

    def test_it_may_leave_one_it_was_put_into(self):
        grid = self.grid()
        grid.forbid([square(0, 0, 0.6)])
        plan, problem = planner.plan(grid, np.array([0.3, 0, 0]), np.array([-1.5, 0]))
        self.assertIsNone(problem)
        inside = (np.abs(plan.path) < 0.6).all(1).sum() * 0.05
        self.assertLess(inside, 0.6)                            # out at the near side, not straight across

    def test_stays_when_the_map_grows(self):
        grid = GridMap()
        grid.forbid([square(6, 0, 0.5)])
        self.assertFalse(grid.forbids(6, 0))
        grid.make_room(np.array([[7.0, 0.0]]))
        self.assertTrue(grid.forbids(6, 0))

    def test_the_car_keeps_off(self):
        sim = Simulation(World(7, 3.4), (0.8, 1.7, 0.0), 2, stm32=True)
        self.pass_time(sim, 4)
        sim.car.add_zone(square(2.5, -0.9, 0.75))               # lies on the straight way, and leaves room beside it
        with self.assertRaises(ValueError):
            sim.car.set_goal(2.5, -0.9)
        sim.car.set_goal(5, -0.9)
        nearest = [9.0]

        def look():
            x, y, a = compose(inverse(sim.start), sim.vehicle.pose)
            c, s = np.cos(a), np.sin(a)
            for i, j in ((1, 1), (1, -1), (-1, 1), (-1, -1)):
                p = x + i * HALF_L * c - j * HALF_W * s, y + i * HALF_L * s + j * HALF_W * c
                nearest[0] = min(nearest[0], max(abs(p[0] - 2.5), abs(p[1] + 0.9)) - 0.75)
            return sim.autonomy.state != 'driving'
        self.assertTrue(self.pass_time(sim, 90, look))
        self.assertEqual((sim.autonomy.state, sim.vehicle.collisions), ('arrived', 0))
        self.assertGreater(nearest[0], -0.03)


class Eye:
    """A camera that is there at once."""
    state, number = 'on', 1

    def picture(self, after=0, wait=5.0):
        return 2, b'\xff\xd8picture\xff\xd9'


class Touring(WithFolder):
    def test_one_place_after_the_other_with_photos(self):
        sim = simulation()
        sim.car.album = Album(self.folder / 'photos', Eye())
        self.pass_time(sim, 4)
        for name, x, y in (('Masa', 2, 0.3), ('Dışarı', 5.2, 5), ('Kapı', 3.5, -0.5)):
            sim.car.home.add_place(name, x, y)
        numbers = [p['id'] for p in sim.car.home.places]
        sim.car.start_tour(numbers, photos=True, back=True)
        self.assertTrue(self.pass_time(sim, 180, lambda: sim.car.tour['over']))
        self.assertEqual([s['state'] for s in sim.car.tour['stops']], ['there', 'missed', 'there', 'there'])
        self.assertLess(np.hypot(*sim.autonomy.pose[:2]), 0.25)
        for _ in range(50):
            if len(sim.car.album.list()) == 2:
                break
            time.sleep(0.05)
        self.assertEqual([p['label'] for p in sim.car.album.list()], ['Kapı', 'Masa'])
        self.assertEqual(sim.car.album.read(sim.car.album.list()[0]['id'])[:2], b'\xff\xd8')
        self.assertRaises(ValueError, sim.car.album.read, '../home')
        self.assertIn('missed', [v for _, _, what, v in sim.car.events if what == 'tour'])

    def test_stop_ends_all_of_it(self):
        sim = simulation()
        self.pass_time(sim, 4)
        for i, name in enumerate('ab'):
            sim.car.home.add_place(name, 2 + i, 0)
        sim.car.start_tour([p['id'] for p in sim.car.home.places])
        self.pass_time(sim, 1)
        sim.car.stop()
        self.pass_time(sim, 5)
        self.assertEqual((sim.car.tour, sim.autonomy.state), (None, 'idle'))
        self.assertLess(np.abs(sim.vehicle.wheels).max(), 0.01)
        for bad in ([], [99], 'x', [1] * 50):
            self.assertRaises(ValueError, sim.car.start_tour, bad)


class Recording(WithFolder):
    def test_a_drive_can_be_seen_again(self):
        sim = simulation()
        recorder = Recorder(sim.car, self.folder, start=False)

        def go_on(seconds):
            for i in range(round(seconds / DT)):
                sim.step()
                if i % 10 == 0:
                    recorder.look()
        go_on(4)
        self.assertEqual(recorder.list(), [])
        sim.car.home.add_place('Masa', 3, 0)
        sim.car.set_goal(3, 0)
        go_on(6)
        self.assertEqual(recorder.list(), [])                   # not before it is over
        name = recorder.now['id']
        half = recorder.read(name)
        self.assertGreater(len(half.splitlines()), 20)          # and yet it is on the disk already
        for line in half.splitlines():
            json.loads(line)
        go_on(20)
        done, = recorder.list()
        self.assertEqual((done['by'], done['result'], done['contacts'], done['to']), ('auto', 'arrived', 0, 'Masa'))
        self.assertAlmostEqual(done['metres'], 3, delta=0.3)
        self.assertEqual(recorder.last['id'], name)
        lines = [json.loads(line) for line in recorder.read(name).splitlines()]
        self.assertTrue(lines[0]['map'] and lines[0]['shape'] and lines[0]['scan'] and lines[0]['home'])
        self.assertGreater(lines[-1]['pose'][0], 2.8)
        self.assertLess((self.folder / f'{name}.drive').stat().st_size, 200_000)
        self.assertRaises(ValueError, recorder.read, '../x')

    def test_only_the_newest_stay(self):
        recorder = Recorder(None, self.folder, start=False)
        for i in range(130):
            for kind in ('drive', 'json'):
                (self.folder / f'{1000 + i}.{kind}').write_text('{}')
        recorder._make_room()
        self.assertEqual((len(recorder.list()), recorder.list()[0]['id']), (100, '1129'))


class Messages(WithFolder):
    def test_only_real_push_services_and_a_signature_that_holds(self):
        sent = []
        bell = Bell(self.folder / 'phones.json', lambda address, headers: sent.append((address, headers)) or 201)
        for bad in ('http://fcm.googleapis.com/x', 'https://example.com/x', 'https://fcm.googleapis.com.example.com/', 'https://fcm.googleapis.com:8443/x', 5):
            self.assertRaises(ValueError, bell.add, bad)
        address = 'https://fcm.googleapis.com/fcm/send/abc'
        bell.public()
        bell.add(address)
        bell.add(address)
        self.assertEqual(Bell(self.folder / 'phones.json').phones, [address])
        bell.ring('autonomy', 'arrived')
        for _ in range(100):
            if sent:
                break
            time.sleep(0.05)
        (where, headers), = sent
        token, key = (part.split('=', 1)[1] for part in headers['Authorization'][6:].split(', '))
        self.assertEqual((where, key), (address, bell.public()))
        head, says, sign = token.split('.')
        back = lambda s: base64.urlsafe_b64decode(s + '=' * (-len(s) % 4))
        self.assertEqual(json.loads(back(says))['aud'], 'https://fcm.googleapis.com')
        r, s = back(sign)[:32], back(sign)[32:]
        number = lambda b: b'\x02' + bytes([len(b := (b.lstrip(b'\0') if b.lstrip(b'\0')[0] < 128 else b'\0' + b.lstrip(b'\0')))]) + b
        (self.folder / 'sign').write_bytes(b'\x30' + bytes([len(number(r) + number(s))]) + number(r) + number(s))
        subprocess.run(['openssl', 'ec', '-in', bell.key, '-pubout', '-out', self.folder / 'pub'], check=True, capture_output=True)
        good = subprocess.run(['openssl', 'dgst', '-sha256', '-verify', self.folder / 'pub', '-signature', self.folder / 'sign'], input=f'{head}.{says}'.encode(), capture_output=True)
        self.assertEqual(good.stdout.strip(), b'Verified OK')
        self.assertEqual((self.folder / 'phones.pem').stat().st_mode & 0o777, 0o600)

    def test_what_is_worth_one(self):
        class Told:
            def __init__(self):
                self.all = []

            def ring(self, *news):
                self.all.append(news)
        sim, told = simulation(), Told()
        watch = Watch(sim.car, told)

        def go_on(seconds):
            for _ in range(round(seconds / DT)):
                sim.step()
                watch.look(sim.car.t)
        go_on(4)
        sim.car.set_goal(3, 0)
        go_on(3)
        self.assertEqual(told.all, [])
        sim.board.emergency = True
        go_on(5)
        self.assertEqual(told.all, [('hindrance', 'emergency')])
        sim.board.emergency = False
        sim.board.controller['auto'] = False
        go_on(1)
        sim.board.controller['auto'] = True
        go_on(25)
        self.assertEqual(told.all[1:], [('autonomy', 'arrived')])


class ByItself(WithFolder):
    ISTANBUL = 'Europe/Istanbul'

    def ready(self, clock):
        sim = simulation()
        sim.car.clock = lambda: clock + sim.t
        self.pass_time(sim, 4)
        sim.car.home.add_place('Masa', 2, 0)
        return sim, sim.car.home.places[0]['id']

    def test_a_tour_at_its_time(self):
        at = datetime(2027, 3, 1, 7, 29, 50, tzinfo=ZoneInfo(self.ISTANBUL)).timestamp()         # a Monday
        sim, table = self.ready(at)
        sim.car.plan(at='07:30', days=[0, 3], zone=self.ISTANBUL, places=[table], back=False)
        self.pass_time(sim, 4)
        self.assertIsNone(sim.car.tour)
        self.assertTrue(self.pass_time(sim, 8, lambda: sim.car.tour is not None))
        self.assertTrue(self.pass_time(sim, 40, lambda: sim.car.tour['over']))
        self.pass_time(sim, 30)
        self.assertEqual([v for _, _, what, v in sim.car.events if what == 'plan'], ['begun'])       # once that day

    def test_put_off_while_the_switch_is_off_and_then_left_out(self):
        at = datetime(2027, 3, 1, 7, 29, 55, tzinfo=ZoneInfo(self.ISTANBUL)).timestamp()
        sim, table = self.ready(at)
        sim.car.plan(at='07:30', days=[0], zone=self.ISTANBUL, places=[table])
        sim.board.controller['auto'] = False
        self.pass_time(sim, 12)
        self.assertIsNone(sim.car.tour)
        sim.board.controller['auto'] = True
        self.assertTrue(self.pass_time(sim, 4, lambda: sim.car.tour is not None))
        sim.car.stop()
        sim.car._due[sim.car.home.plans[0]['id']] = sim.t - 1
        self.pass_time(sim, 3)
        self.assertEqual([v for _, _, what, v in sim.car.events if what == 'plan'], ['begun', 'missed'])
        self.assertIsNone(sim.car.tour)

    def test_nonsense(self):
        home = Home(self.folder / 'home.json')
        home.add_place('Masa', 1, 1)
        home.add_place('Salon', 2, 1)
        good = dict(at='7:05', days=[1], zone=self.ISTANBUL, places=[1, 2])
        for bad in (dict(at='25:00'), dict(at='x'), dict(days=[]), dict(days=[7]), dict(zone='Mars/Base'), dict(zone='../../etc/passwd'), dict(places=[]), dict(places=[9])):
            self.assertRaises(ValueError, lambda: home.add_plan(**{**good, **bad}))
        home.add_plan(**good)
        home.go_back_when_low(True)
        again = Home(self.folder / 'home.json')
        self.assertEqual((again.plans[0]['at'], again.back_when_low, again.as_told()), ('07:05', True, home.as_told()))
        home.remove(1)
        self.assertEqual(home.plans[0]['places'], [2])
        home.remove(2)
        self.assertEqual(home.plans, [])                        # nowhere left to go

    def test_home_when_the_battery_runs_low(self):
        sim, _ = self.ready(1.8e9)
        sim.car.home.go_back_when_low(True)
        sim.car.set_goal(3, 0)
        self.pass_time(sim, 6)
        self.assertGreater(sim.autonomy.pose[0], 1)
        sim.board.battery = 10.5
        self.assertTrue(self.pass_time(sim, 60, lambda: sim.autonomy.state == 'arrived' and np.hypot(*sim.autonomy.pose[:2]) < 0.3))
        sim.car.set_goal(1.5, 0)                                # whoever wants it to go somewhere all the same is obeyed
        self.assertTrue(self.pass_time(sim, 30, lambda: sim.autonomy.state == 'arrived'))
        self.pass_time(sim, 10)
        self.assertGreater(sim.autonomy.pose[0], 1.2)


class HouseFile(WithFolder):
    def test_from_one_car_to_another(self):
        world = World(7, 3)
        world.add(box(4, 0.6, 0.8, 0.5))
        sim = Simulation(world, (0.8, 1.5, 0.0), 2, stm32=True, keeper=Keeper(self.folder / 'a/map.npz'))
        self.pass_time(sim, 4)
        sim.car.set_goal(4, 0)
        self.assertTrue(self.pass_time(sim, 60, lambda: sim.autonomy.state == 'arrived'))
        sim.car.home.add_place('Masa', 4, 0)
        data = sim.car.house()
        other = Simulation(world, (3, 1.5, 0.5), 3, stm32=True, keeper=Keeper(self.folder / 'b/map.npz'), origin=sim.start)
        self.pass_time(other, 4)
        for bad in (b'', b'PK', data[:-50], data[:200] + b'x' * 200 + data[400:]):
            with self.assertRaises(ValueError):
                other.car.take_house(bad)
        self.assertEqual(other.car.home.places, [])
        other.car.take_house(data)
        self.assertTrue(self.pass_time(other, 25, lambda: other.autonomy.place == 'found'))
        at = compose(inverse(sim.start), other.vehicle.pose)
        self.assertLess(np.hypot(*(other.autonomy.pose - at)[:2]), 0.1)
        self.assertEqual(other.car.home.places, sim.car.home.places)
        self.assertTrue((self.folder / 'b/map.npz').exists())   # it would know the house after a restart too

    def test_does_not_swell_up(self):
        out = io.BytesIO()
        with zipfile.ZipFile(out, 'w', zipfile.ZIP_DEFLATED) as z:
            z.writestr('house.json', '{"kind": "c-rover house"}')
            z.writestr('map.npz', b'\0' * 30_000_000)
        self.assertRaises(ValueError, house_file.read, out.getvalue())


class Small(WithFolder):
    def test_battery(self):
        self.assertEqual([round(percent(v)) for v in (12.6, 11.4, 9.0)], [100, 50, 0])
        battery = Battery()
        battery.read(0, 11.9)
        for t in range(1, 6):
            battery.read(t / 2, 10.6)                           # the motors pull
        self.assertEqual(battery.told, 'ok')
        for t in range(3, 60):
            battery.read(t, 10.6)
        self.assertEqual(battery.told, 'low')
        battery.read(61, None)
        self.assertIsNone(battery.percent)

    def test_measures(self):
        self.assertEqual(sensible({'wheel': 104, 'rpm': 9999, 'scrub': float('nan'), 'x': 1, 'track': '3'}), {'wheel': 104})
        file = self.folder / 'm.json'
        file.write_text(json.dumps({'wheel': 105, 'corners': 0, 'lidar_yaw': 90, 'rpm': -5}))
        say = 'from rover import params as p; print(round(p.V_MAX, 4), p.FITTED, round(p.LIDAR_YAW, 2))'
        run = lambda **more: subprocess.run([sys.executable, '-c', say], env={**os.environ, **more}, capture_output=True, text=True).stdout.strip()
        self.assertEqual(run(ROVER_SETUP_FILE=str(file)), '0.3629 (1, 2, 3) 1.57')
        file.write_text('{broken')
        self.assertEqual(run(ROVER_SETUP_FILE=str(file)), '0.35 (0, 1, 2, 3, 4) 0.0')
        self.assertEqual({n: u for n, (u, _, _) in MEASURES.items()}, sensible({n: u for n, (u, _, _) in MEASURES.items()}))


if __name__ == '__main__':
    unittest.main()
