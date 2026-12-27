"""The house as the car's LiDAR sees it, before there is a car: carry the LiDAR through the rooms and watch the map grow.

    python3 walk.py /dev/ttyUSB0        (Windows: python walk.py COM5, after: pip install numpy scipy pyserial)
    python3 walk.py --virtual           without a LiDAR, through a made-up flat
    python3 walk.py --again SCANS.npz   the same walk again from its recording

Docs: ../docs/lidar-denemesi.md. The LiDAR stands about 25 cm above the floor, its triangle looks ahead, and you walk
behind it. At the end there are two files: ev.rover for the car's panel, and the raw scans."""
import argparse
import base64
import json
import os
import threading
import time
import webbrowser
import zlib
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path

os.environ.setdefault('OPENBLAS_NUM_THREADS', '1')
import numpy as np

from rover import house_file
from rover.carried import Carried, examine
from rover.grid import RES
from rover.interface import LidarScan
from rover.lidar import BAUD, Rplidar

PAGE = Path(__file__).with_name('web') / 'walk.html'
LONGEST = 3600 * 10                     # scans kept: an hour


class Walk:
    def __init__(self, folder):
        self.lock = threading.Lock()
        self.folder = Path(folder)
        self.map, self.scans = Carried(), []
        self.lidar = 'missing'
        self.found, self.files = None, []       # after finishing
        self.done = False

    def on_scan(self, scan):
        with self.lock:
            if self.done or len(self.scans) >= LONGEST:
                return
            self.map.on_scan(scan)
            self.scans.append(scan)

    def finish(self):
        with self.lock:
            if self.done:
                return
            self.done = True
            if self.map.scans < 20:
                return
            self.found = examine(self.map.grid)
            self.map.grid.version += 1
            self.folder.mkdir(parents=True, exist_ok=True)
            name = time.strftime('%Y-%m-%d-%H%M')
            house, raw = self.folder / f'ev-{name}.rover', self.folder / f'tarama-{name}.npz'
            house.write_bytes(house_file.write(self.map.grid))
            save_scans(raw, self.scans)
            self.files = [str(house.resolve()), str(raw.resolve())]

    def again(self):
        with self.lock:
            self.map, self.scans, self.found, self.files, self.done = Carried(), [], None, [], False

    def report(self, seen):
        with self.lock:
            m, g = self.map, self.map.grid
            out = dict(state=m.state if m.scans else self.lidar, fit=round(m.fit, 2), metres=round(m.metres, 1), blank=round(m.blank, 2),
                       pose=[round(float(v), 3) for v in m.pose], scan=np.round(m.points[::2], 2).tolist(), seconds=round(len(self.scans) / 10),
                       done=self.done, files=self.files)
            now = time.monotonic()
            if seen.get('map') != (id(g), g.version) and now - seen.get('at', 0) > 0.7:
                seen['map'], seen['at'] = (id(g), g.version), now
                cells = np.where(g.log < -0.3, 1, 0).astype(np.uint8)
                if self.found:
                    cells[self.found['reach']] = 3
                    cells[self.found['narrow']] = 4
                cells[g.walls] = 2
                rows, cols = np.nonzero(cells.any(1))[0], np.nonzero(cells.any(0))[0]
                if len(rows):
                    part = cells[rows[0]:rows[-1] + 1, cols[0]:cols[-1] + 1]
                    out['map'] = dict(w=part.shape[1], h=part.shape[0], res=RES, x=float(g.c0 + cols[0]) * RES, y=float(g.r0 + rows[0]) * RES,
                                      cells=base64.b64encode(zlib.compress(part.tobytes())).decode())
                    out['area'] = round(float((g.log < -0.3).sum()) * RES * RES, 1)
                    if self.found:
                        out['left_out'] = round(float(self.found['narrow'].sum()) * RES * RES, 1)
                out['trail'] = np.round(m.trail, 2).tolist()
        return out


def save_scans(file, scans):
    n = np.array([len(s.angles) for s in scans])
    np.savez_compressed(file, t=np.array([s.t for s in scans]), n=n, angles=np.concatenate([s.angles for s in scans]).astype(np.float32),
                        ranges=np.concatenate([s.ranges for s in scans]).astype(np.float32),
                        offsets=np.concatenate([s.offsets for s in scans]).astype(np.float32))


def load_scans(file):
    with np.load(file, allow_pickle=False) as f:
        ends = np.cumsum(f['n'])
        angles, ranges, offsets = (np.split(f[k].astype(float), ends[:-1]) for k in ('angles', 'ranges', 'offsets'))
        return [LidarScan(float(t), a, r, o) for t, a, r, o in zip(f['t'], angles, ranges, offsets)]


def listen(walk, path):
    """Whatever happens to the cable, it goes on when the LiDAR is back."""
    from rover.serialport import SerialPort
    while True:
        try:
            port = SerialPort(path, BAUD)
        except OSError:
            walk.lidar = 'missing'
            time.sleep(1)
            continue
        lidar = Rplidar(port, walk.on_scan)
        try:
            while True:
                lidar.receive(time.monotonic())
                walk.lidar = lidar.state
                time.sleep(0.005)
        except OSError:
            port.close()


def serve(walk, port):
    class Handler(BaseHTTPRequestHandler):
        def log_message(self, *arguments):
            pass

        def do_GET(self):
            if self.path == '/':
                body = PAGE.read_bytes()
                self.send_response(200)
                self.send_header('Content-Type', 'text/html; charset=utf-8')
                self.send_header('Content-Length', str(len(body)))
                self.end_headers()
                self.wfile.write(body)
            elif self.path == '/events':
                self.send_response(200)
                self.send_header('Content-Type', 'text/event-stream')
                self.send_header('Cache-Control', 'no-store')
                self.end_headers()
                seen = {}
                try:
                    while True:
                        self.wfile.write(b'data: ' + json.dumps(walk.report(seen)).encode() + b'\n\n')
                        self.wfile.flush()
                        time.sleep(0.15)
                except OSError:
                    pass
            else:
                self.send_error(404)

        def do_POST(self):
            # JSON only: a page on another site cannot send this without the browser asking us first
            ok = self.headers.get('Content-Type') == 'application/json' and self.path in ('/finish', '/again')
            if ok:
                walk.finish() if self.path == '/finish' else walk.again()
            self.send_response(200 if ok else 400)
            self.send_header('Content-Length', '0')
            self.end_headers()
    server = ThreadingHTTPServer(('127.0.0.1', port), Handler)
    server.daemon_threads = True
    threading.Thread(target=server.serve_forever, daemon=True).start()
    return server


def main():
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument('port', nargs='?', help='the LiDAR: /dev/ttyUSB0, or COM5 on Windows')
    p.add_argument('--virtual', type=int, nargs='?', const=3, metavar='FLAT', help='a made-up flat with this number')
    p.add_argument('--again', metavar='SCANS', help='a recording of an earlier walk')
    p.add_argument('--folder', default='harita', help='where the two files go (default: harita)')
    p.add_argument('--page', type=int, default=8093, help='port of the page')
    p.add_argument('--no-browser', action='store_true')
    a = p.parse_args()
    if not (a.port or a.virtual is not None or a.again):
        p.error('LiDAR portunu yaz (örneğin /dev/ttyUSB0 ya da COM5) ya da --virtual ile dene')
    walk = Walk(a.folder)
    server = serve(walk, a.page)
    address = f'http://127.0.0.1:{server.server_address[1]}'
    print(f'Harita: {address}   (bitirmek için sayfadaki düğme ya da Ctrl+C)', flush=True)
    if not a.no_browser:
        webbrowser.open(address)
    try:
        if a.port:
            listen(walk, a.port)
        scans = load_scans(a.again) if a.again else __import__('sim.stroll', fromlist=['scans']).scans(a.virtual)
        began = time.monotonic()
        for i, scan in enumerate(scans):
            walk.on_scan(scan)
            time.sleep(max(0, began + i * (0.02 if a.again else 0.1) - time.monotonic()))
        while True:
            time.sleep(1)
    except KeyboardInterrupt:
        walk.finish()
        for file in walk.files:
            print(file)


if __name__ == '__main__':
    main()
