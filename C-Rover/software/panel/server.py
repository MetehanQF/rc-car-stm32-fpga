"""The control panel: shows what the car sees and takes goals. Standard library only.

It cannot drive the car by itself. Whatever is asked here, the STM32 lets the autonomy drive only while somebody
holds the switched-on controller with the autonomy switch on."""
import base64
import json
import math
import sys
import threading
import time
import zlib
from http.cookies import SimpleCookie
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path

import numpy as np

from rover.geometry import transform
from rover.grid import ORIGIN, RES
from rover.params import FITTED, HALF_L, HALF_W, SENSORS, TRACK, V_MAX

HERE = Path(__file__).parent
FILES = {'/': ('index.html', 'text/html'), '/panel.js': ('panel.js', 'text/javascript'),
         '/scene.js': ('scene.js', 'text/javascript'), '/room.js': ('room.js', 'text/javascript'), '/panel.css': ('panel.css', 'text/css'), '/login.js': ('login.js', 'text/javascript')}
KINDS = {'.woff2': 'font/woff2', '.webp': 'image/webp', '.svg': 'image/svg+xml', '.txt': 'text/plain', '.bin': 'application/octet-stream'}
LASTING = {f'/files/{f.name}': (f'files/{f.name}', KINDS[f.suffix]) for f in (HERE / 'files').iterdir() if f.suffix in KINDS}
OPEN_TO_ALL = ('/panel.css', '/login.js', '/scene.js', *LASTING)      # what the login page is made of
POLICY = "default-src 'self'; img-src 'self' blob: data:; frame-ancestors 'none'; base-uri 'none'; form-action 'self'"
EVERY = 0.2                             # seconds between two reports to a browser
MAP_EVERY = 1.0
WATCHERS = 8                            # browsers at once


def report(car, camera, seen, name=''):
    """The car as one browser needs it; the map only when it changed since `seen`."""
    with car.lock:
        a, link, lidar = car.autonomy, car.stm32, car.lidar
        driving = a.plan is not None and a.state == 'driving'
        cm = lambda points: np.round(np.asarray(points, float).reshape(-1, 2) * 100).astype(int).ravel().tolist()
        out = dict(
            t=round(car.t, 3), autonomy=a.state, hindrance=car.hindrance(), dropped=car.goal_dropped,
            pose=[round(float(v), 3) for v in a.pose], goal=None if a.goal is None else np.round(a.goal, 2).tolist(),
            path=cm(a.plan.path[::2]) if driving else [], left=round(float(a.plan.along[-1]), 2) if driving else None,
            scan=cm(transform(a.pose, a.last_scan_pts[::2])), quality=round(a.match_quality, 2),
            speed=round(float(a._v), 2), limit=round(a.limit * V_MAX, 2),
            stm32=link.state if link else None, battery=link.battery if link else None,
            ranges=[None if r is None else -1 if r == math.inf else round(r, 2) for r in (link.ranges if link else [None] * 5)],
            working={'stm32': car.hindrance() not in ('stm32_missing', 'stm32_silent'), **{n: car.working(n) for n in ('lidar', 'gyro', 'ranges')}},
            camera=camera.state if camera else 'none',
            events=[e for e in car.events if e[0] > seen.get('event', 0)][-40:])
        if out['events']:
            seen['event'] = out['events'][-1][0]
        g, now = a.grid, time.monotonic()
        version = id(g), g.version
        if seen.get('map') != version and now - seen.get('map_at', -1e9) > MAP_EVERY:
            seen['map'], seen['map_at'] = version, now
            cells = np.where(g.log < -0.3, 1, 0).astype(np.uint8)
            cells[g.walls] = 2
            cells[g.low_obstacles] = 3
            rows, cols = np.nonzero(cells.any(1))[0], np.nonzero(cells.any(0))[0]
            if len(rows):
                r0, r1, c0, c1 = rows[0], rows[-1] + 1, cols[0], cols[-1] + 1
                out['map'] = dict(w=int(c1 - c0), h=int(r1 - r0), res=RES, x=round(ORIGIN + float(c0) * RES, 3),
                                  y=round(ORIGIN + float(r0) * RES, 3),
                                  cells=base64.b64encode(zlib.compress(cells[r0:r1, c0:c1].tobytes(), 5)).decode())
            else:
                out['map'] = None
    if 'greeted' not in seen:           # what does not change
        seen['greeted'] = True
        out['name'] = name
        out['shape'] = dict(length=2 * HALF_L, width=2 * HALF_W, fastest=V_MAX, track=TRACK,
                            sensors=[dict(look=SENSORS[i][0], x=SENSORS[i][1], y=SENSORS[i][2], fitted=i in FITTED) for i in range(5)])
    return out


def make_handler(car, camera, access, name):
    watchers = threading.BoundedSemaphore(WATCHERS)

    class Handler(BaseHTTPRequestHandler):
        protocol_version = 'HTTP/1.1'
        server_version, sys_version = 'rover', ''
        timeout = 30

        def log_message(self, *arguments):
            pass

        def reply(self, code, body=b'', kind='application/json', **headers):
            if isinstance(body, dict):
                body = json.dumps(body).encode()
            self.send_response(code)
            self.common(kind)
            self.send_header('Content-Length', str(len(body)))
            for name, value in headers.items():
                self.send_header(name.replace('_', '-'), value)
            self.end_headers()
            if self.command != 'HEAD':
                self.wfile.write(body)

        def common(self, kind):
            self.send_header('Content-Type', kind + ('; charset=utf-8' if kind.startswith('text') else ''))
            self.send_header('Cache-Control', 'max-age=86400' if self.path in LASTING else 'no-store')
            self.send_header('Content-Security-Policy', POLICY)
            self.send_header('X-Content-Type-Options', 'nosniff')
            self.send_header('Referrer-Policy', 'no-referrer')
            if self.headers.get('X-Forwarded-Proto') == 'https':
                self.send_header('Strict-Transport-Security', 'max-age=31536000')

        def cookie(self):
            try:
                found = SimpleCookie(self.headers.get('Cookie', '')).get('rover')
            except Exception:
                return None
            return found.value if found else None

        def allowed(self):
            return access is None or access.knows(self.cookie())

        def unencrypted(self):
            """Came over the internet without encryption, as the tunnel says: no place for a password."""
            return self.headers.get('X-Forwarded-Proto') == 'http'

        def do_GET(self):
            if self.unencrypted():
                return self.reply(301, Location=f'https://{self.headers.get("Host", "")}/')
            path, _, query = self.path.partition('?')
            if path == '/' and not self.allowed():
                return self.reply(200, (HERE / 'login.html').read_bytes(), 'text/html')
            if path not in OPEN_TO_ALL and not self.allowed():
                return self.reply(401, {'error': 'login'})
            if path in FILES or path in LASTING:
                name, kind = FILES.get(path) or LASTING[path]
                self.reply(200, (HERE / name).read_bytes(), kind)
            elif path == '/session':
                self.reply(200, {'password': access is not None})
            elif path == '/events':
                self.events()
            elif path == '/camera' and camera:
                got = camera.picture(int(query) if query.isdigit() else 0)
                self.reply(200, got[1], 'image/jpeg', X_Number=str(got[0])) if got else self.reply(204)
            else:
                self.reply(404, {'error': 'not found'})

        do_HEAD = do_GET

        def events(self):
            if not watchers.acquire(blocking=False):
                return self.reply(503, {'error': 'too many'})
            try:
                self.close_connection = True
                self.send_response(200)
                self.common('text/event-stream')
                self.send_header('Connection', 'close')
                self.end_headers()
                seen = {}
                while self.allowed():
                    self.wfile.write(b'data: ' + json.dumps(report(car, camera, seen, name), separators=(',', ':')).encode() + b'\n\n')
                    self.wfile.flush()
                    time.sleep(EVERY)
            except OSError:
                pass
            finally:
                watchers.release()

        def address(self):
            """The browser's, as Cloudflare's tunnel passes it on; the tunnel itself is a program on this computer."""
            return self.headers.get('CF-Connecting-IP') or self.client_address[0]

        def do_POST(self):
            size = self.headers.get('Content-Length', '')
            size = int(size) if size.isdigit() else 0
            body = self.rfile.read(size) if size <= 1000 else b''
            if size > 1000:
                self.close_connection = True
            # JSON only: a page on another site cannot send this without the browser asking us first
            if self.headers.get('Content-Type') != 'application/json':
                return self.reply(400, {'error': 'bad request'})
            try:
                asked = json.loads(body)
                if not isinstance(asked, dict):
                    raise ValueError
            except ValueError:
                return self.reply(400, {'error': 'bad request'})
            if self.unencrypted():
                return self.reply(403, {'error': 'https only'})
            if self.path == '/login' and access:
                return self.log_in(asked)
            if not self.allowed():
                return self.reply(401, {'error': 'login'})
            if self.path == '/logout' and access:
                access.log_out(self.cookie() or '')
                return self.reply(200, {}, Set_Cookie='rover=; Path=/; Max-Age=0')
            if self.path != '/command':
                return self.reply(404, {'error': 'not found'})
            try:
                self.obey(asked)
                self.reply(200, {'ok': True})
            except (ValueError, KeyError, TypeError) as e:
                self.reply(400, {'error': str(e)})

        def log_in(self, asked):
            try:
                cookie = access.log_in(str(asked.get('password', '')), self.address())
            except PermissionError:
                return self.reply(429, {'error': 'wait'})
            if cookie is None:
                return self.reply(403, {'error': 'wrong'})
            secure = '; Secure' if self.headers.get('X-Forwarded-Proto') == 'https' else ''
            self.reply(200, {'ok': True}, Set_Cookie=f'rover={cookie}; Path=/; HttpOnly; SameSite=Strict; Max-Age=604800{secure}')

        def obey(self, asked):
            what = asked['do']
            if what == 'goal':
                x, y = float(asked['x']), float(asked['y'])
                if not (abs(x) < -ORIGIN - 0.5 and abs(y) < -ORIGIN - 0.5):       # also catches nan
                    raise ValueError('outside the map')
                car.set_goal(x, y)
            elif what == 'stop':
                car.stop()
            elif what == 'forget':
                car.forget_map()
            else:
                raise ValueError('unknown command')
    return Handler


class Server(ThreadingHTTPServer):
    daemon_threads = True

    def handle_error(self, request, address):
        if not isinstance(sys.exc_info()[1], OSError):          # a browser that went away is nothing to report
            super().handle_error(request, address)


def serve(car, camera, access, host='127.0.0.1', port=8091, name=''):
    """Starts answering in the background. `name` is shown beside the title."""
    server = Server((host, port), make_handler(car, camera, access, name))
    threading.Thread(target=server.serve_forever, daemon=True).start()
    return server
