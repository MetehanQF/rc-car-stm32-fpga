"""Every drive on disk, as the reports a browser gets: the panel can play one again as if it were happening. One line a
report, compressed; when the battery goes, only the last seconds are lost."""
import json
import math
import threading
import time
import zlib
from pathlib import Path

from .report import report

EVERY = 0.2
FULL = 5                        # each so many reports with the laser's points and the way, the others without
MAP_EVERY = 4.0
RESTS = 6.0                     # seconds of standing still that end a drive
LONGEST = 1800.0                # seconds in one file
MOST, ROOM = 100, 300e6         # drives kept, and bytes
NOTHING = 0.10                  # metres: pushed by hand or tried a stick, not worth keeping


class Recorder:
    def __init__(self, car, folder, start=True):
        self.car, self.folder = car, Path(folder)
        self.last = None                        # what the last finished drive was like
        self.now = None
        self._file = None
        self._busy, self._closed = threading.Lock(), False      # close() comes from another thread
        if start:
            threading.Thread(target=self._run, daemon=True).start()

    def _run(self):
        due = time.monotonic()
        while True:
            try:
                self.look()
            except OSError as e:                # the disk is full, say: the car drives all the same
                print(f'Sürüş kaydedilemedi: {e}', flush=True)
                self._file = self.now = None
                time.sleep(30)
            due = max(due + EVERY, time.monotonic() - EVERY)
            time.sleep(max(0, due - time.monotonic()))

    def _moving(self):
        a = self.car.autonomy
        return abs(a._v) > 0.03 or abs(a._yaw_rate) > 0.15 or a.busy and self.car.hindrance() is None

    def look(self):
        """Called five times a second."""
        with self._busy:
            if not self._closed:
                self._look()

    def _look(self):
        with self.car.lock:
            t, moving = self.car.t, self._moving()
        if self.now is None:
            if not moving:
                return
            self._begin(t)
        if moving:
            self._moved = t
        self._write(t)
        if t - self._moved > RESTS or t - self._began > LONGEST:
            self._end()

    def _begin(self, t):
        self.folder.mkdir(parents=True, exist_ok=True)
        name, a = str(int(time.time() * 1000)), self.car.autonomy
        self.now = dict(id=name, began=time.time(), seconds=0.0, metres=0.0, by=None, result=None, contacts=0, to=None)
        self._seen = {'event': self.car.events[-1][0] - 2 if self.car.events else 0}
        self._began = self._moved = t
        self._felt, self._at, self._count = a.felt, a.pose[:2].copy(), 0
        self._map, self._summed = self.car.autonomy, t
        self._pack = zlib.compressobj(6, zlib.DEFLATED, 31)
        self._file = open(self.folder / f'{name}.drive', 'wb')

    def _write(self, t):
        r = report(self.car, None, self._seen, map_every=MAP_EVERY)
        now, a = self.now, self.car.autonomy
        if self._count % FULL:
            del r['scan'], r['path']
        self._count += 1
        self._file.write(self._pack.compress(json.dumps(r, separators=(',', ':')).encode() + b'\n'))
        way = math.dist(self._at, a.pose[:2])
        if way > 0.02:                          # less is only the place's own trembling, more than that a jump
            now['metres'] += way if way < 0.3 else 0
            self._at = a.pose[:2].copy()
        if a is not self._map:
            self._map, self._felt = a, 0
        now['seconds'] = round(self._moved - self._began, 1)
        now['contacts'] = max(now['contacts'], a.felt - self._felt)
        follower, goal = a.follower, a.goal             # the car goes on meanwhile and may drop either
        if follower is not None:
            by, now['to'] = 'auto', {'line': 'Çizgi takibi', 'lane': 'Şerit takibi'}[follower.kind]
        elif goal is not None:
            by = 'auto'
            now['to'] = next((p['name'] for p in self.car.home.places if math.dist((p['x'], p['y']), goal) < 0.3), None)
        else:
            by = 'hand' if r['stm32'] not in (None, 3) else now['by']
        if now['by'] not in (None, by) and by and r['speed']:
            now['by'] = 'both'
        elif now['by'] is None:
            now['by'] = by
        if not a.busy:
            now['result'] = a.state
        if t - self._summed > 5:
            self._summed = t
            self._file.write(self._pack.flush(zlib.Z_SYNC_FLUSH))
            self._file.flush()
            self._sum()

    def _sum(self):
        out = dict(self.now, metres=round(self.now['metres'], 1))
        (self.folder / f'{out["id"]}.json').write_text(json.dumps(out, ensure_ascii=False))
        return out

    def _end(self):
        self._file.write(self._pack.flush())
        self._file.close()
        name, worth = self.now['id'], self.now['metres'] > NOTHING or self.now['by'] in ('auto', 'both')
        if worth:
            self.last = self._sum()
        else:
            for kind in ('drive', 'json'):
                (self.folder / f'{name}.{kind}').unlink(missing_ok=True)
        self._file = self.now = None
        self._make_room()

    def close(self):
        with self._busy:
            self._closed = True
            if self.now is not None:
                try:
                    self._end()
                except OSError:
                    pass

    def _make_room(self):
        used = 0
        for i, file in enumerate(sorted(self.folder.glob('*.drive'), reverse=True)):
            used += file.stat().st_size
            if i >= MOST or used > ROOM:
                file.unlink()
                file.with_suffix('.json').unlink(missing_ok=True)

    def list(self):
        """Newest first; the one going on is not among them."""
        found, now = [], self.now
        for file in sorted(self.folder.glob('*.json'), reverse=True):
            try:
                one = json.loads(file.read_text())
                if not (now and now['id'] == file.stem) and file.with_suffix('.drive').exists():
                    found.append({**one, 'id': file.stem})
            except (OSError, ValueError, TypeError):
                continue
        return found

    def read(self, name):
        """All whole lines of a drive, even if the battery went in the middle of one."""
        if not name.isdigit():
            raise ValueError('no such drive')
        unpack = zlib.decompressobj(31)
        try:
            text = unpack.decompress((self.folder / f'{name}.drive').read_bytes())
        except zlib.error:
            text = b''
        return text[:text.rfind(b'\n') + 1]
