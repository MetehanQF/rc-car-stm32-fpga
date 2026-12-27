"""How full three lithium-ion cells are, guessed from their voltage. Good enough for "half" or "nearly empty", no more:
the voltage drops while the motors pull and recovers afterwards."""
import math

CELLS = 3
CURVE = ((3.20, 0), (3.50, 10), (3.60, 20), (3.68, 30), (3.74, 40), (3.80, 50), (3.87, 60), (3.95, 70), (4.03, 80), (4.10, 90), (4.18, 100))
SLOWLY = 12.0                   # seconds over which readings are averaged
LOW, EMPTY = 20, 8              # percent


def percent(volts):
    v = volts / CELLS
    for (v0, p0), (v1, p1) in zip(CURVE, CURVE[1:]):
        if v < v1:
            return max(0.0, p0 + (p1 - p0) * (v - v0) / (v1 - v0))
    return 100.0


class Battery:
    def __init__(self):
        self.volts = self._at = None
        self.told = 'ok'                        # then low, then empty; it goes back only when clearly fuller

    def read(self, t, volts):
        if not volts:
            self.volts = self._at = None
            return
        if self.volts is None or abs(volts - self.volts) > 1.5:                 # just switched on, or another battery
            self.volts = volts
        else:
            self.volts += (volts - self.volts) * (1 - math.exp(-(t - self._at) / SLOWLY))
        self._at = t
        full = percent(self.volts)
        if full < EMPTY:
            self.told = 'empty'
        elif full < LOW and self.told != 'empty':
            self.told = 'low'
        elif full > LOW + 8:
            self.told = 'ok'

    @property
    def percent(self):
        return None if self.volts is None else round(percent(self.volts))
