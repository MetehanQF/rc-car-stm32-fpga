"""What the owner has told about the house, in the map's own frame: places with names, where home is, where the car must
not go by itself, and what it should do without being asked: tours at set times, and going home when the battery runs low.
It belongs to one map and is put aside with it."""
import json
import math
import os
from pathlib import Path
from zoneinfo import ZoneInfo

MOST = 40                       # places, and as many forbidden areas
PLANS = 20                      # tours at set times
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
        self.plans, self.back_when_low = [], False

    def _read(self, data):
        self.places = [dict(id=int(p['id']), name=str(p['name'])[:LONGEST], x=number(p['x']), y=number(p['y'])) for p in data['places']]
        self.zones = [dict(id=int(z['id']), points=self._area(z['points'])) for z in data['zones']]
        self.base = [number(v) for v in data['base'][:2]]
        self.back_when_low = data.get('back_when_low') is True
        self.plans = [dict(self._plan(**{k: p[k] for k in ('at', 'days', 'zone', 'places', 'photos', 'back')}), id=int(p['id'])) for p in data.get('plans', [])]
        self._last = max([0, *(v['id'] for v in self.places + self.zones + self.plans)])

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
        return dict(places=self.places, zones=self.zones, base=self.base, plans=self.plans, back_when_low=self.back_when_low)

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

    def _plan(self, at, days, zone, places, photos=False, back=True):
        """A tour at `at` ("07:30") on these weekdays (0 is Monday), by the clock of the time zone the owner lives in."""
        hour, minute = (int(v) for v in str(at).split(':'))
        if not (0 <= hour < 24 and 0 <= minute < 60 and isinstance(days, list) and days and set(days) <= set(range(7))):
            raise ValueError('bad time')
        if not isinstance(places, list) or not 1 <= len(places) <= MOST:
            raise ValueError('no such place')
        try:
            ZoneInfo(str(zone))
        except Exception:                       # it says so in many ways
            raise ValueError('bad time') from None
        return dict(at=f'{hour:02}:{minute:02}', days=sorted(set(days)), zone=str(zone), places=[self.place(n)['id'] for n in places],
                    photos=photos is True, back=back is True)

    def add_plan(self, **asked):
        if len(self.plans) >= PLANS:
            raise ValueError('too many')
        self.plans.append(dict(self._plan(**asked), id=self._new([])))
        self._save()

    def go_back_when_low(self, on):
        self.back_when_low = on is True
        self._save()

    def replace(self, told):
        """Everything as in `told`, another Home."""
        self._empty()
        self._read(told.as_told())
        self._save()

    def remove(self, number_):
        all_ = self.places + self.zones + self.plans
        if not any(v['id'] == number_ for v in all_):
            raise ValueError('no such place')
        self.places, self.zones, self.plans = ([v for v in some if v['id'] != number_] for some in (self.places, self.zones, self.plans))
        self.plans = [p for p in (dict(p, places=[n for n in p['places'] if n != number_]) for p in self.plans) if p['places']]
        self._save()

    def set_aside(self):
        """The map it belongs to is gone: home.json.old."""
        if self.file and self.file.exists():
            os.replace(self.file, self.file.with_name(self.file.name + '.old'))
        self._empty()
        self.version += 1
