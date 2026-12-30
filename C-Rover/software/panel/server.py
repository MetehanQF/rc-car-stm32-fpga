"""The control panel: shows what the car sees and takes goals. Standard library only.

It cannot drive the car by itself. Whatever is asked here, the STM32 lets the autonomy drive only while somebody
holds the switched-on controller with the autonomy switch on."""
import json
import subprocess
import sys
import threading
import time
import zlib
from http.cookies import SimpleCookie
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path

from rover.house_file import LARGEST
from rover.params import MEASURED, MEASURES, sensible

from .report import report

HERE = Path(__file__).parent
FILES = {'/': ('index.html', 'text/html'), '/panel.js': ('panel.js', 'text/javascript'),
         '/scene.js': ('scene.js', 'text/javascript'), '/room.js': ('room.js', 'text/javascript'), '/sw.js': ('sw.js', 'text/javascript'), '/more.js': ('more.js', 'text/javascript'),
         '/panel.css': ('panel.css', 'text/css'), '/login.js': ('login.js', 'text/javascript')}
# The car's own pages, each <name>.html and <name>.js, and what they share. vitrin is the one anybody may see: the car in 3D
# and its wiring, nothing of the house and nothing that drives.
CAR_PAGES = ('baglanti', 'montaj', 'baski', 'malzeme', 'denemeler', 'kumanda', 'vitrin')
SHARED = ('arac.css', 'arac-veri.js', 'arac-3d.js', 'arac-ortak.js', 'arac-surum.js')
FILES.update({f'/{p}': (f'{p}.html', 'text/html') for p in CAR_PAGES})
FILES.update({f'/{p}.js': (f'{p}.js', 'text/javascript') for p in CAR_PAGES})
FILES.update({f'/{f}': (f, 'text/css' if f.endswith('.css') else 'text/javascript') for f in SHARED})
FILES['/arac-veri.json'] = ('arac-veri.json', 'application/json')          # print list, BOM, screws, trials: uret.js
PAGES = ('/', *(f'/{p}' for p in CAR_PAGES if p != 'vitrin'))         # shown as the login page to whoever has not logged in
KINDS = {'.woff2': 'font/woff2', '.webp': 'image/webp', '.svg': 'image/svg+xml', '.txt': 'text/plain', '.bin': 'application/octet-stream', '.png': 'image/png', '.webmanifest': 'application/manifest+json',
         '.js': 'text/javascript', '.json': 'application/json'}           # .js and .json: three.js, the car's model and lists (uret.js)
LASTING = {f'/files/{f.name}': (f'files/{f.name}', KINDS[f.suffix]) for f in (HERE / 'files').iterdir() if f.suffix in KINDS}
OPEN_TO_ALL = ('/panel.css', '/login.js', '/scene.js', '/vitrin', '/vitrin.js', *(f'/{f}' for f in SHARED), *LASTING)    # the login page and the showcase
POLICY = "default-src 'self'; img-src 'self' blob: data:; frame-ancestors 'none'; base-uri 'none'; form-action 'self'"
EVERY = 0.2                             # seconds between two reports to a browser
WATCHERS = 8                            # browsers at once


def make_handler(car, camera, access, name, recorder=None, album=None, bell=None, health=None, measure=None, notes=None):
    """`measure` takes corrected measures of the car and starts the program again with them. `notes` keeps what the car's
    pages note about building it (notes.py); without it they can read nothing back and keep nothing."""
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
            self.send_header('Cache-Control', 'max-age=86400' if self.path.partition('?')[0] in LASTING else 'no-store')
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
            if path in PAGES and not self.allowed():
                return self.reply(200, (HERE / 'login.html').read_bytes(), 'text/html')
            if path not in OPEN_TO_ALL and not self.allowed():
                return self.reply(401, {'error': 'login'})
            if path in FILES or path in LASTING:
                name, kind = FILES.get(path) or LASTING[path]
                self.reply(200, (HERE / name).read_bytes(), kind)
            elif path == '/notlar':
                self.reply(200, notes.all() if notes else {})
            elif path == '/session':
                self.reply(200, {'password': access is not None})
            elif path == '/events':
                self.events()
            elif path == '/camera' and camera:
                got = camera.picture(int(query) if query.isdigit() else 0)
                self.reply(200, got[1], 'image/jpeg', X_Number=str(got[0])) if got else self.reply(204)
            elif path == '/house':
                try:
                    self.reply(200, car.house(), 'application/octet-stream', Content_Disposition=f'attachment; filename="ev-{time.strftime("%Y-%m-%d")}.rover"')
                except ValueError as e:
                    self.reply(404, {'error': str(e)})
            elif path == '/drives' and recorder:
                self.reply(200, {'drives': recorder.list()})
            elif path == '/photos' and album:
                self.reply(200, {'photos': album.list()})
            elif path == '/measures':
                self.reply(200, {'measures': {n: dict(value=MEASURED[n], usual=u, low=l, high=h) for n, (u, l, h) in MEASURES.items()},
                                 'changeable': measure is not None})
            elif path == '/news' and bell:
                self.reply(200, bell.last or {})
            elif path == '/bell' and bell:
                try:
                    self.reply(200, {'key': bell.public()})
                except (OSError, subprocess.SubprocessError):
                    self.reply(500, {'error': 'no key'})
            else:
                self.kept(path)

        def kept(self, path):
            """A drive or a photo from the car's disk."""
            _, kind, name = (path.split('/') + ['', ''])[:3]
            try:
                if kind == 'drives' and recorder:
                    pack = zlib.compressobj(3, zlib.DEFLATED, 31)
                    return self.reply(200, pack.compress(recorder.read(name)) + pack.flush(), 'application/x-ndjson', Content_Encoding='gzip',
                                      Content_Disposition=f'inline; filename="surus-{name}.jsonl"')
                if kind == 'photos' and album:
                    return self.reply(200, album.read(name), 'image/jpeg')
            except (OSError, ValueError):
                pass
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
                    self.wfile.write(b'data: ' + json.dumps(report(car, camera, seen, name, recorder, album, health), separators=(',', ':')).encode() + b'\n\n')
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
            if self.path == '/house':
                return self.take_house(size)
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
            if self.path == '/notlar':
                if not notes:
                    return self.reply(503, {'error': 'notes are not kept (--data "")'})
                try:
                    notes.put(asked.get('name'), asked.get('value'))
                except ValueError as e:
                    return self.reply(400, {'error': str(e)})
                except OSError:
                    return self.reply(500, {'error': 'not kept'})
                return self.reply(200, {'ok': True})
            if self.path != '/command':
                return self.reply(404, {'error': 'not found'})
            try:
                self.obey(asked)
                self.reply(200, {'ok': True})
            except (ValueError, KeyError, TypeError) as e:
                self.reply(400, {'error': str(e)})

        def take_house(self, size):
            """The file itself, under a type of our own: another site's page cannot send that either without being asked first."""
            if self.unencrypted() or not self.allowed() or self.headers.get('Content-Type') != 'application/x-rover-house' or not 0 < size <= LARGEST:
                self.close_connection = True                                    # whatever it is, it is not read
                return self.reply(401 if not self.allowed() else 400, {'error': 'not a house'})
            try:
                car.take_house(self.rfile.read(size))
                self.reply(200, {'ok': True})
            except ValueError as e:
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
                car.set_goal(float(asked['x']), float(asked['y']))
            elif what == 'stop':
                car.stop()
            elif what == 'forget':
                car.forget_map()
            elif what == 'tour':
                car.start_tour(asked['places'], asked.get('photos') is True, asked.get('back') is True)
            elif what == 'home':
                car.set_goal(*car.home.base) if car.knows_house() else car._at_home()
            elif what == 'place':
                car.add_place(asked['name'], *((asked['x'], asked['y']) if 'x' in asked else ()))
            elif what == 'base':
                car.set_base()
            elif what == 'zone':
                car.add_zone(asked['points'])
            elif what == 'plan':
                car.plan(at=asked['at'], days=asked['days'], zone=asked['zone'], places=asked['places'], photos=asked.get('photos'), back=asked.get('back'))
            elif what == 'back when low':
                with car.lock:
                    car.home.go_back_when_low(asked['on'])
            elif what == 'remove':
                car.remove(asked['id'])
            elif what == 'photo':
                car.photograph()
            elif what == 'no photo' and album:
                album.remove(str(asked['id']))
            elif what == 'bell' and bell:
                (bell.add if asked['on'] is True else bell.remove)(asked['address'])
            elif what == 'measure' and measure:
                new = {n: asked['measures'][n] for n in MEASURES if n in asked['measures']}
                if sensible(new) != new or not new:
                    raise ValueError('bad number')
                with car.lock:
                    if car.autonomy.state == 'driving' or abs(car.autonomy._v) > 0.03:
                        raise ValueError('driving')
                measure({**MEASURED, **new})
            else:
                raise ValueError('unknown command')
    return Handler


class Server(ThreadingHTTPServer):
    daemon_threads = True

    def handle_error(self, request, address):
        if not isinstance(sys.exc_info()[1], OSError):          # a browser that went away is nothing to report
            super().handle_error(request, address)


def serve(car, camera, access, host='127.0.0.1', port=8091, name='', **more):
    """Starts answering in the background. `name` is shown beside the title."""
    server = Server((host, port), make_handler(car, camera, access, name, **more))
    threading.Thread(target=server.serve_forever, daemon=True).start()
    return server
