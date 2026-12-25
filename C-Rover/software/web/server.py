"""Serves the page and streams the running simulation to it (standard library only)."""
import base64
import json
import threading
import time
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path

import numpy as np

from rover.geometry import compose, inverse, transform
from rover.grid import ORIGIN, RES
from sim.simulation import DT, Simulation
from sim.world import box, random_room

HERE = Path(__file__).parent
FILES = {'/': ('index.html', 'text/html'), '/app.js': ('app.js', 'text/javascript'),
         '/style.css': ('style.css', 'text/css')}
BOXES = {'tall': (0.4, 0.4), 'low': (0.35, 0.25)}


class Runner:
    def __init__(self, seed):
        self.lock = threading.Lock()
        self.speed = 1.0
        self.real_speed = 1.0
        self.new_room(seed)
        threading.Thread(target=self.loop, daemon=True).start()

    def new_room(self, seed):
        world, start, goal = random_room(seed)
        with self.lock:
            self.seed, self.world, self.goal = seed, world, None
            self.suggested = goal
            self.sim = Simulation(world, start, seed)
            self.shapes_version = time.time()

    def loop(self):
        due = time.perf_counter()
        mark, steps = due, 0
        while True:
            with self.lock:
                for _ in range(5):
                    self.sim.step()
                step_time = 5 * DT / self.speed
            steps += 5
            due += step_time
            now = time.perf_counter()
            if now - mark > 1:
                self.real_speed, mark, steps = steps * DT / (now - mark), now, 0
            if due < now - 0.3:                    # the computer cannot keep up: run slower, do not pile up
                due = now
            time.sleep(max(due - now, 0.001))

    def command(self, c):
        kind = c['do']
        if kind == 'room':
            return self.new_room(int(c['seed']) % 1_000_000)
        with self.lock:
            sim = self.sim
            if kind == 'speed':
                self.speed = min(max(float(c['value']), 0.25), 4.0)
            elif kind == 'stop':
                self.goal = None
                sim.autonomy.cancel()
            elif kind in ('goal', 'box'):
                x, y = float(c['x']), float(c['y'])
                if not (0 < x < self.world.width and 0 < y < self.world.height):
                    raise ValueError('outside the room')
                if kind == 'goal':
                    self.goal = [x, y]
                    sim.set_goal(x, y)
                else:
                    if np.hypot(*(sim.vehicle.pose[:2] - (x, y))) < 0.55:
                        raise ValueError('too close to the rover')
                    self.world.add(box(x, y, *BOXES[c['size']], angle=0.3), low=c['size'] == 'low')
                    self.shapes_version = time.time()
            else:
                raise ValueError('unknown command')

    def snapshot(self, seen):
        """State for one client; the map and the room only when they changed since `seen`."""
        with self.lock:
            sim, a = self.sim, self.sim.autonomy
            sure = lambda pts: np.round(transform(sim.start, np.asarray(pts, float)), 3).tolist()
            pose = compose(sim.start, a.pose)
            err = sim.error()
            out = dict(
                t=round(sim.t, 1), state=a.state, seed=self.seed, goal=self.goal,
                pose=np.round(pose, 4).tolist(), truth=np.round(sim.vehicle.pose, 4).tolist(),
                path=sure(a.plan.path[::2]) if a.plan is not None and a.state == 'driving' else [],
                left=round(float(a.plan.along[-1]), 2) if a.plan is not None and a.state == 'driving' else None,
                scan=sure(transform(a.pose, a.last_scan_pts[::2])) if len(a.last_scan_pts) else [],
                tof=[None if not np.isfinite(r) else round(float(r), 3) for r in a.tof],
                speed=round(float(np.mean(sim.vehicle.wheels)), 3), driven=round(float(sim.driven), 2),
                error=round(err[0] * 100, 1), quality=round(a.match_quality, 2),
                collisions=sim.vehicle.collisions, rate=round(self.real_speed, 2))
            if seen.get('shapes') != self.shapes_version:
                seen['shapes'] = self.shapes_version
                seen['map'] = None
                out['room'] = dict(width=self.world.width, height=self.world.height,
                                   start=sim.start.tolist(), suggested=np.round(self.suggested, 2).tolist(),
                                   shapes=[dict(low=bool(l), points=np.round(p, 3).tolist())
                                           for p, l in self.world.shapes])
            if seen.get('map') != a.grid.version and time.time() - seen.get('map_at', 0) > 0.4:
                seen['map'], seen['map_at'] = a.grid.version, time.time()
                g = a.grid
                cells = np.where(g.log < -0.3, 1, 0).astype(np.uint8)
                cells[g.walls] = 2
                cells[g.low_obstacles] = 3
                rows, cols = np.nonzero(cells.any(1))[0], np.nonzero(cells.any(0))[0]
                if len(rows):
                    r0, r1, c0, c1 = rows[0], rows[-1] + 1, cols[0], cols[-1] + 1
                    out['map'] = dict(w=int(c1 - c0), h=int(r1 - r0), res=RES, x=ORIGIN + float(c0) * RES,
                                      y=ORIGIN + float(r0) * RES,
                                      cells=base64.b64encode(cells[r0:r1, c0:c1].tobytes()).decode())
        return out


def make_handler(runner):
    class Handler(BaseHTTPRequestHandler):
        def log_message(self, *args):
            pass

        def reply(self, code, body, kind):
            self.send_response(code)
            self.send_header('Content-Type', kind + '; charset=utf-8')
            self.send_header('Content-Length', str(len(body)))
            self.send_header('Cache-Control', 'no-store')
            self.end_headers()
            self.wfile.write(body)

        def do_GET(self):
            if self.path in FILES:
                name, kind = FILES[self.path]
                self.reply(200, (HERE / name).read_bytes(), kind)
            elif self.path == '/events':
                self.send_response(200)
                self.send_header('Content-Type', 'text/event-stream')
                self.send_header('Cache-Control', 'no-store')
                self.end_headers()
                seen = {}
                try:
                    while True:
                        self.wfile.write(b'data: ' + json.dumps(runner.snapshot(seen)).encode() + b'\n\n')
                        self.wfile.flush()
                        time.sleep(0.1)
                except (BrokenPipeError, ConnectionResetError):
                    pass
            else:
                self.reply(404, b'not found', 'text/plain')

        def do_POST(self):
            # JSON only: a page on another site cannot send this without the browser asking us first
            size = int(self.headers.get('Content-Length') or 0)
            if self.path != '/command' or size > 1000 or \
                    self.headers.get('Content-Type') != 'application/json':
                return self.reply(400, b'{}', 'application/json')
            try:
                runner.command(json.loads(self.rfile.read(size)))
                self.reply(200, b'{"ok":true}', 'application/json')
            except (ValueError, KeyError, TypeError) as e:
                self.reply(400, json.dumps({'error': str(e)}).encode(), 'application/json')
    return Handler


def serve(host, port, seed):
    server = ThreadingHTTPServer((host, port), make_handler(Runner(seed)))
    server.daemon_threads = True
    return server
