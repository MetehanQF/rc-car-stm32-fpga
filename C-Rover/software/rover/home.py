"""What the owner has told about the house, in the map's own frame: places with names, where home is, and where the car
must not go by itself. It belongs to one map and is put aside with it."""
import json
import math
import os
from pathlib import Path

MOST = 40                       # places, and as many forbidden areas
LONGEST = 30                    # characters of a name
SMALLEST, LARGEST = 0.10, 20.0  # metres along each side of a forbidden area


def number(v):
    v = float(v)
    if not math.isfinite(v) or abs(v) > 1000:
        raise ValueError('bad number')
    return round(v, 3)


class Home:
    def __init__(self, file=None):
        self.file = Path(file) if file else None
        self.version = 0
        self._empty()
        try:
            if self.file:
                self._read(json.loads(self.file.read_text()))
        except FileNotFoundError:
            pass
        except (OSError, ValueError, KeyError, TypeError) as e:
            print(f'{self.file} okunamadı: {e}', flush=True)
            self._empty()

    def _empty(self):
        self.places, self.zones, self.base, self._last = [], [], [0.0, 0.0], 0       # the map began where the car stood

    def _read(self, data):
        self.places = [dict(id=int(p['id']), name=str(p['name'])[:LONGEST], x=number(p['x']), y=number(p['y'])) for p in data['places']]
        self.zones = [dict(id=int(z['id']), points=self._area(z['points'])) for z in data['zones']]
        self.base = [number(v) for v in data['base'][:2]]
        self._last = max([0, *(v['id'] for v in self.places + self.zones)])

    def _save(self):
        self.version += 1
        if not self.file:
            return
        try:
            self.file.parent.mkdir(parents=True, exist_ok=True)
            new = self.file.with_name(self.file.name + '.new')
            with open(new, 'w') as f:
                json.dump(self.as_told(), f, ensure_ascii=False)
                f.flush()
                os.fsync(f.fileno())
            os.replace(new, self.file)
        except OSError as e:
            print(f'Ev bilgisi kaydedilemedi: {e}', flush=True)

    def as_told(self):
        return dict(places=self.places, zones=self.zones, base=self.base)

    @staticmethod
    def _area(points):
        """Four corners in turn; anything that is not a sensible rectangle is refused."""
        p = [[number(v) for v in q[:2]] for q in points]
        if len(p) != 4:
            raise ValueError('bad area')
        sides = [math.dist(p[i], p[i - 1]) for i in range(4)]
        turns = [(p[i][0] - p[i - 1][0]) * (p[(i + 1) % 4][1] - p[i][1]) - (p[i][1] - p[i - 1][1]) * (p[(i + 1) % 4][0] - p[i][0]) for i in range(4)]
        if min(sides) < SMALLEST or max(sides) > LARGEST or not (min(turns) > 0 or max(turns) < 0):
            raise ValueError('bad area')
        return p

    def _new(self, among):
        if len(among) >= MOST:
            raise ValueError('too many')
        self._last += 1
        return self._last

    def _name(self, name):
        name = ' '.join(''.join(c for c in str(name) if c.isprintable()).split())
        if not 1 <= len(name) <= LONGEST:
            raise ValueError('bad name')
        if any(p['name'].casefold() == name.casefold() for p in self.places):
            raise ValueError('name taken')
        return name

    def place(self, number_):
        for p in self.places:
            if p['id'] == number_:
                return p
        raise ValueError('no such place')

    def add_place(self, name, x, y):
        name, x, y = self._name(name), number(x), number(y)
        self.places.append(dict(id=self._new(self.places), name=name, x=x, y=y))
        self._save()

    def set_base(self, x, y):
        self.base = [number(x), number(y)]
        self._save()

    def add_zone(self, points):
        points = self._area(points)
        self.zones.append(dict(id=self._new(self.zones), points=points))
        self._save()

    def remove(self, number_):
        left = [[v for v in some if v['id'] != number_] for some in (self.places, self.zones)]
        if len(left[0]) + len(left[1]) == len(self.places) + len(self.zones):
            raise ValueError('no such place')
        self.places, self.zones = left
        self._save()

    def set_aside(self):
        """The map it belongs to is gone: home.json.old."""
        if self.file and self.file.exists():
            os.replace(self.file, self.file.with_name(self.file.name + '.old'))
        self._empty()
        self.version += 1
