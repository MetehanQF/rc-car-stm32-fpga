"""The car's main program: ports that come and go, reasons for standing still, and who may use the panel."""
import json
import os
import tempfile
import threading
import unittest
import urllib.error
import urllib.request
from pathlib import Path

os.environ.setdefault('OPENBLAS_NUM_THREADS', '1')
import numpy as np

from panel import access as gate
from panel.notes import Notes
from panel.server import serve
from rover.camera import Camera
from rover.car import GOAL_WAITS
from sim.simulation import DT, Simulation
from sim.world import World


def simulation():
    return Simulation(World(7, 3), (0.8, 1.5, 0.0), 2, stm32=True)


class MainProgram(unittest.TestCase):
    def setUp(self):
        self.sim = simulation()
        self.car, self.board = self.sim.car, self.sim.board

    def pass_time(self, seconds):
        for _ in range(round(seconds / DT)):
            self.sim.step()

    def test_says_why_it_stands_still(self):
        self.assertEqual(self.car.hindrance(), 'stm32_silent')
        self.pass_time(4)
        self.assertIsNone(self.car.hindrance())

        def expect(reason, change, back, wait=0.6, after=3):
            change()
            self.pass_time(wait)
            self.assertEqual(self.car.hindrance(), reason)
            back()
            self.pass_time(after)
        board, laser = self.board, self.sim.laser
        expect('emergency', lambda: setattr(board, 'emergency', True), lambda: setattr(board, 'emergency', False))
        self.assertEqual(self.car.hindrance(), 'switch')            # does not drive on by itself
        expect('stopped', lambda: board.controller.update(stop=True), lambda: board.controller.update(stop=False, auto=False))
        expect('ranges', lambda: board.broken.add(2), lambda: board.broken.discard(2), wait=1)
        expect('gyro', lambda: board.broken.add(5), lambda: board.broken.discard(5), wait=1)
        expect('lidar', lambda: setattr(laser, 'unplugged', True), lambda: setattr(laser, 'unplugged', False))
        expect('stm32_silent', lambda: setattr(board, 'board_to_pi', False), lambda: setattr(board, 'board_to_pi', True))
        held = board.controller
        expect('no_link', lambda: setattr(board, 'controller', None), lambda: setattr(board, 'controller', held))
        board.controller['auto'] = True
        self.pass_time(1)
        self.assertIsNone(self.car.hindrance())
        said = [value for _, _, what, value in self.car.events if what == 'hindrance']
        self.assertTrue({'emergency', 'stopped', 'ranges', 'gyro', 'lidar', 'stm32_silent', 'no_link', 'switch', None} <= set(said))

    def test_ports_that_are_not_there_yet(self):
        """The STM32 port and the LiDAR appear late, and the LiDAR is pulled out while driving."""
        there, opened = set(), []

        def opener(name, device):
            def open_it():
                opened.append(name)
                if name not in there:
                    raise FileNotFoundError(name)
                return device
            return open_it
        self.car._ports.clear()
        self.car.stm32 = self.car.lidar = None
        self.car._open = {'stm32': opener('stm32', self.board), 'lidar': opener('lidar', self.sim.laser)}
        self.pass_time(3)
        self.assertEqual(self.car.hindrance(), 'stm32_missing')
        self.assertLess(len(opened), 9)                             # once a second each, not every time
        there.add('stm32')
        self.pass_time(2)
        self.assertEqual(self.car.hindrance(), 'lidar')
        there.add('lidar')
        self.pass_time(4)
        self.board.controller['auto'] = False
        self.pass_time(0.7)
        self.board.controller['auto'] = True
        self.pass_time(1)
        self.assertIsNone(self.car.hindrance())
        self.sim.set_goal(6, 1.5)
        self.pass_time(4)
        self.assertGreater(self.sim.vehicle.wheels.min(), 0.15)
        self.sim.laser.unplugged = True
        self.pass_time(1.5)
        self.assertLess(np.abs(self.sim.vehicle.wheels).max(), 0.01)
        self.sim.laser.unplugged = False
        self.assertEqual((self.sim.run(self.sim.t + 90), self.sim.vehicle.collisions), ('arrived', 0))

    def test_an_old_goal_is_dropped(self):
        self.pass_time(4)
        self.board.controller['auto'] = False
        self.car.set_goal(3, 0)
        self.pass_time(1)
        self.car.t += GOAL_WAITS - 5                                # hours would do too, but take long to simulate
        self.car._watch_goal(self.car.t)
        self.assertIsNotNone(self.car.autonomy.goal)
        self.car.t += 10
        self.car._watch_goal(self.car.t)
        self.assertEqual((self.car.autonomy.goal, self.car.autonomy.state, self.car.goal_dropped), (None, 'idle', True))
        self.board.controller['auto'] = True
        x = self.sim.vehicle.pose.copy()
        self.pass_time(3)
        self.assertLess(np.hypot(*(self.sim.vehicle.pose - x)[:2]), 0.01)

    def test_a_new_map(self):
        self.pass_time(3)
        self.car.set_goal(2, 0)
        self.pass_time(4)
        self.assertGreater(self.sim.vehicle.pose[0], 1.0)
        self.car.forget_map()
        with self.assertRaises(ValueError):
            self.car.set_goal(1, 0)                                 # not before the gyro has settled
        self.pass_time(1)
        self.assertLess(np.abs(self.sim.vehicle.wheels).max(), 0.01)
        self.pass_time(2)
        self.assertLess(np.hypot(*self.car.autonomy.pose[:2]), 0.1)
        self.assertEqual(self.car.autonomy.state, 'idle')


class Eyes(unittest.TestCase):
    def test_pictures_one_after_the_other(self):
        one, two = b'\xff\xd8one\xff\xd9', b'\xff\xd8two' + b'x' * 100000 + b'\xff\xd9'
        with tempfile.NamedTemporaryFile() as f:
            f.write(b'rubbish' + one + two)
            f.flush()
            camera = Camera(['sh', '-c', f'head -c 12 {f.name}; sleep 1.5; tail -c +13 {f.name}; sleep 3'])
            self.assertEqual(camera.state, 'off')
            self.assertEqual(camera.picture(), (1, one))
            self.assertEqual(camera.picture(1), (2, two))
            self.assertEqual(camera.state, 'on')
            self.assertIsNone(camera.picture(2, wait=0.1))

    def test_no_camera(self):
        for command in (['/no/such/program'], ['false']):
            camera = Camera(command)
            self.assertIsNone(camera.picture(wait=0.5))
            self.assertEqual(camera.state, 'missing')


class Panel(unittest.TestCase):
    PASSWORD = 'uzun bir parola'

    def setUp(self):
        self.folder = tempfile.TemporaryDirectory()
        file = Path(self.folder.name) / 'sub/panel.json'
        gate.set_password(self.PASSWORD, file)
        self.assertEqual((file.stat().st_mode & 0o777, self.PASSWORD in file.read_text()), (0o600, False))
        self.now = 1000.0
        self.sim = simulation()
        for _ in range(200):
            self.sim.step()
        self.access = gate.Access(file, lambda: self.now)
        self.notes = Notes(Path(self.folder.name) / 'notlar.json')
        self.server = serve(self.sim.car, Camera(['false']), self.access, port=0, notes=self.notes)
        self.base = f'http://127.0.0.1:{self.server.server_address[1]}'

    def tearDown(self):
        self.server.shutdown()
        self.server.server_close()
        self.folder.cleanup()

    def ask(self, path, body=None, cookie=None, kind='application/json', **headers):
        headers = {k.replace('_', '-'): v for k, v in headers.items()}
        if cookie:
            headers['Cookie'] = f'rover={cookie}'
        if body is not None:
            headers['Content-Type'] = kind
            body = body if isinstance(body, bytes) else json.dumps(body).encode()
        try:
            r = urllib.request.urlopen(urllib.request.Request(self.base + path, body, headers), timeout=5)
        except urllib.error.HTTPError as e:
            r = e
        with r:
            self.headers = r.headers
            return r.status, b'' if path == '/events' and r.status == 200 else r.read()

    def log_in(self, **headers):
        self.assertEqual(self.ask('/login', {'password': self.PASSWORD}, **headers)[0], 200)
        return self.headers['Set-Cookie'].split(';')[0].partition('=')[2]

    def test_nothing_without_the_password(self):
        for path in ('/events', '/camera', '/camera?3', '/panel.js', '/room.js', '/session', '/anything', '/../drive.py', '//events'):
            self.assertEqual(self.ask(path)[0], 401, path)
            self.assertEqual(self.ask(path, cookie='guess')[0], 401, path)
        for path in ('/files/', '/files/panel.js', '/files/../server.py', '/files/../../drive.py', '/files'):
            self.assertEqual(self.ask(path)[0], 401, path)
        self.assertEqual(self.ask('/files/rover.webp')[1][:4], b'RIFF')     # the login page's own picture and letters
        self.assertEqual(self.headers['Content-Type'], 'image/webp')
        status, page = self.ask('/')
        self.assertIn(b'/login.js', page)
        self.assertNotIn(b'/panel.js', page)
        for command in ('goal', 'stop', 'forget'):
            self.assertEqual(self.ask('/command', {'do': command, 'x': 1, 'y': 0})[0], 401)
        self.assertIsNone(self.sim.autonomy.goal)

    def test_the_car_pages(self):
        for page in ('/baglanti', '/montaj', '/baski', '/malzeme', '/denemeler', '/kumanda'):
            status, body = self.ask(page)
            self.assertEqual(status, 200, page)
            self.assertIn(b'/login.js', body, page)                     # the login page, not the page itself
            self.assertEqual(self.ask(page + '.js')[0], 401, page)
        self.assertEqual(self.ask('/notlar')[0], 401)
        self.assertEqual(self.ask('/arac-veri.json')[0], 401)
        self.assertEqual(self.ask('/notlar', {'name': 'baski:govde_on', 'value': 'basildi'})[0], 401)
        status, body = self.ask('/vitrin')                              # the showcase is for anybody
        self.assertEqual(status, 200)
        self.assertIn(b'vitrin.js', body)
        for path in ('/vitrin.js', '/arac-veri.js', '/arac-3d.js', '/arac-ortak.js', '/arac.css', '/arac-surum.js', '/files/arac-model.json', '/files/kumanda-model.json', '/files/three.min.js'):
            self.assertEqual(self.ask(path)[0], 200, path)
        cookie = self.log_in()
        self.assertIn(b'baglanti.js', self.ask('/baglanti', cookie=cookie)[1])
        self.assertEqual(self.ask('/notlar', {'name': 'baski:govde_on', 'value': 'basildi'}, cookie=cookie)[0], 200)
        self.assertEqual(self.ask('/notlar', {'name': 'deneme:masa-1:2:not', 'value': 'kırmızı LED yanmadı'}, cookie=cookie)[0], 200)
        kept = json.loads(self.ask('/notlar', cookie=cookie)[1])
        self.assertEqual((kept['baski:govde_on']['v'], kept['deneme:masa-1:2:not']['v']), ('basildi', 'kırmızı LED yanmadı'))
        self.assertEqual(Notes(self.notes.file).all()['baski:govde_on']['v'], 'basildi')    # on disk, for the next start
        for name, value in (('../../etc', 1), ('house:x', 1), ('baski:govde_on', 'x' * 301), ('baski:govde_on', [1]), (5, 1)):
            self.assertEqual(self.ask('/notlar', {'name': name, 'value': value}, cookie=cookie)[0], 400, name)
        self.assertEqual(self.ask('/notlar', {'name': 'baski:govde_on', 'value': None}, cookie=cookie)[0], 200)
        self.assertNotIn('baski:govde_on', json.loads(self.ask('/notlar', cookie=cookie)[1]))

    def test_logging_in_and_out(self):
        self.assertEqual(self.ask('/login', {'password': 'yanlış parola'})[0], 403)
        self.assertIsNone(self.headers['Set-Cookie'])
        cookie = self.log_in()
        for part in ('HttpOnly', 'SameSite=Strict'):
            self.assertIn(part, self.headers['Set-Cookie'])
        self.assertNotIn('Secure', self.headers['Set-Cookie'])      # over plain http it would be thrown away
        self.assertIn(b'/panel.js', self.ask('/', cookie=cookie)[1])
        self.assertEqual(self.ask('/session', cookie=cookie)[0], 200)
        self.assertEqual(self.ask('/logout', {}, cookie=cookie)[0], 200)
        self.assertEqual(self.ask('/session', cookie=cookie)[0], 401)
        self.log_in(X_Forwarded_Proto='https')
        self.assertIn('; Secure', self.headers['Set-Cookie'])

    def test_never_without_encryption(self):
        class Stay(urllib.request.HTTPRedirectHandler):
            def redirect_request(self, *arguments):
                return None
        request = urllib.request.Request(self.base + '/', headers={'X-Forwarded-Proto': 'http', 'Host': 'car.example'})
        with self.assertRaises(urllib.error.HTTPError) as answer:
            urllib.request.build_opener(Stay).open(request, timeout=5)
        self.assertEqual((answer.exception.code, answer.exception.headers['Location']), (301, 'https://car.example/'))
        answer.exception.close()
        self.assertEqual(self.ask('/login', {'password': self.PASSWORD}, X_Forwarded_Proto='http')[0], 403)
        self.ask('/', X_Forwarded_Proto='https')
        self.assertTrue(self.headers['Strict-Transport-Security'])

    def test_a_session_ends(self):
        cookie = self.log_in()
        self.now += gate.STAYS - 1
        self.assertEqual(self.ask('/session', cookie=cookie)[0], 200)
        self.now += 2
        self.assertEqual(self.ask('/session', cookie=cookie)[0], 401)

    def test_guessing_is_slowed_down(self):
        answers = [self.ask('/login', {'password': str(n)}, CF_Connecting_IP='1.2.3.4')[0] for n in range(7)]
        self.assertEqual(answers, [403] * 5 + [429] * 2)
        self.assertEqual(self.ask('/login', {'password': self.PASSWORD}, CF_Connecting_IP='1.2.3.4')[0], 429)
        self.log_in(CF_Connecting_IP='5.6.7.8')                     # the owner elsewhere is not locked out
        self.now += gate.PER + 1
        self.log_in(CF_Connecting_IP='1.2.3.4')

    def test_commands(self):
        cookie, car = self.log_in(), self.sim.car
        self.assertEqual(self.ask('/command', {'do': 'goal', 'x': 2, 'y': 0.1}, cookie)[0], 200)
        self.assertEqual((car.autonomy.goal.tolist(), car.autonomy.state), ([2, 0.1], 'driving'))
        self.assertEqual(self.ask('/command', {'do': 'stop'}, cookie)[0], 200)
        self.assertEqual((car.autonomy.goal, car.autonomy.state), (None, 'idle'))
        for bad in ({'do': 'goal'}, {'do': 'goal', 'x': 50, 'y': 0}, {'do': 'goal', 'x': 'nan', 'y': 0}, {'do': 'goal', 'x': None, 'y': 0},
                    {'do': 'drive'}, {}, [], b'{', b'{"do":"goal","x":1e999,"y":0}'):
            self.assertEqual(self.ask('/command', bad, cookie)[0], 400, bad)
            self.assertIsNone(car.autonomy.goal, bad)
        self.assertEqual(self.ask('/command', {'do': 'goal', 'x': 1, 'y': 0}, cookie, kind='text/plain')[0], 400)       # another site's form
        self.assertEqual(self.ask('/command', b'x' * 5000, cookie)[0], 400)
        self.assertEqual(self.ask('/nothing', {}, cookie)[0], 404)

    def test_the_house_as_a_file(self):
        kind = 'application/x-rover-house'
        self.assertEqual((self.ask('/house')[0], self.ask('/house', b'x', kind=kind)[0]), (401, 401))
        cookie = self.log_in()
        status, data = self.ask('/house', cookie=cookie)
        self.assertEqual((status, data[:2]), (200, b'PK'))
        self.assertIn('.rover"', self.headers['Content-Disposition'])
        self.assertEqual(self.ask('/house', data, cookie, kind='text/plain')[0], 400)                   # another site's form
        self.assertEqual(self.ask('/house', b'PK rubbish', cookie, kind=kind)[0], 400)
        self.assertIsNone(self.sim.autonomy.saved)
        self.assertEqual(self.ask('/house', data, cookie, kind=kind)[0], 200)
        self.assertEqual(self.sim.autonomy.place, 'searching')

    def test_what_a_browser_is_told(self):
        cookie = self.log_in()
        request = urllib.request.Request(self.base + '/events', headers={'Cookie': f'rover={cookie}'})
        with urllib.request.urlopen(request, timeout=5) as r:
            first, _, second = (r.readline() for _ in range(3))
            first, second = json.loads(first[6:]), json.loads(second[6:])
            self.assertEqual((first['autonomy'], first['hindrance'], first['battery'], first['stm32']), ('idle', None, 11.8, 3))
            self.assertTrue(first['map']['w'] > 50 and len(first['shape']['sensors']) == 5 and first['events'])
            self.assertTrue('map' not in second and 'shape' not in second and not second['events'])
            json.dumps(first, allow_nan=False)                      # a browser cannot read NaN or Infinity
            self.ask('/logout', {}, cookie)
            self.assertLess(sum(1 for _ in r), 8)                   # and the stream ends with the session

    def test_too_many_watchers(self):
        cookie, streams = self.log_in(), []
        try:
            for _ in range(8):
                streams.append(urllib.request.urlopen(urllib.request.Request(self.base + '/events', headers={'Cookie': f'rover={cookie}'}), timeout=5))
            self.assertEqual(self.ask('/events', cookie=cookie)[0], 503)
        finally:
            for s in streams:
                s.close()

    def test_short_password(self):
        with self.assertRaises(ValueError):
            gate.set_password('kısa', Path(self.folder.name) / 'x')


if __name__ == '__main__':
    unittest.main()
