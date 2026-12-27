"""The map on disk, so that the car knows the house after it was switched off. Its battery may go at any moment: a new file
takes the old one's place only when it is complete, and the one before is kept."""
import os
import threading
from pathlib import Path

import numpy as np

from .grid import RES, GridMap

FOLDER = Path.home() / '.local/share/rover'
FILE = FOLDER / 'map.npz'
KEPT = ('log', 'low', 'low_from', 'count', 'cx', 'cy')              # not what was felt or checked: that does not last
ADDED = ('drop', 'trodden')      # layers that older files do not have
EVERY = 20.0                     # seconds between two saves
FORMAT = 1


def pack(grid):
    """What goes into the file: the part of the map where anything is known."""
    some = (np.abs(grid.log) > 0.1) | (grid.low > 0) | grid.drop
    rows, cols = np.nonzero(some.any(1))[0], np.nonzero(some.any(0))[0]
    if not len(rows):
        return None
    part = np.s_[rows[0]:rows[-1] + 1, cols[0]:cols[-1] + 1]
    return dict(format=FORMAT, res=RES, r0=grid.r0 + rows[0], c0=grid.c0 + cols[0], **{k: getattr(grid, k)[part].copy() for k in KEPT + ADDED})


def unpack(data):
    if int(data['format']) != FORMAT or float(data['res']) != RES:
        raise ValueError('another kind of map')
    rows, cols = data['log'].shape
    grid = GridMap(int(data['r0']), int(data['c0']), rows, cols)
    for k in KEPT:
        if data[k].shape != (rows, cols):
            raise ValueError('damaged')
        setattr(grid, k, data[k].astype(np.float32))
    for k in ADDED:
        if k in data and data[k].shape == (rows, cols):
            setattr(grid, k, data[k].astype(bool))
    if not np.isfinite(grid.log).all():
        raise ValueError('damaged')
    return grid


class Keeper:
    def __init__(self, file=FILE):
        self.file = Path(file)
        self.before = self.file.with_name(self.file.name + '.before')
        self.saved = None                       # version of the map in the file
        self._next = 0.0
        self._writing = None

    def load(self):
        """The saved map, or the one before if that cannot be read; None without either."""
        for file in (self.file, self.before):
            try:
                with np.load(file, allow_pickle=False) as data:
                    return unpack(data)
            except FileNotFoundError:
                continue
            except Exception as e:              # whatever a half-written or foreign file makes numpy say
                print(f'{file} okunamadı: {e}', flush=True)
        return None

    def tend(self, grid, t, now=False):
        """Called often; saves when it is time and there is something new. Compressing and writing happen beside."""
        busy = self._writing is not None and self._writing.is_alive()
        if self.saved == (id(grid), grid.version) or busy and not now or t < self._next and not now:
            return
        if busy:
            self._writing.join()
        data = pack(grid)
        if data is None:
            return
        self._next, self.saved = t + EVERY, (id(grid), grid.version)
        self._writing = threading.Thread(target=self._write, args=(data,))
        self._writing.start()
        if now:
            self._writing.join()

    def _write(self, data):
        try:
            self.file.parent.mkdir(parents=True, exist_ok=True)
            new = self.file.with_name(self.file.name + '.new')
            with open(new, 'wb') as f:
                np.savez_compressed(f, **data)
                f.flush()
                os.fsync(f.fileno())
            if self.file.exists():
                os.replace(self.file, self.before)
            os.replace(new, self.file)
        except OSError as e:
            self.saved = None
            print(f'Harita kaydedilemedi: {e}', flush=True)

    def forget(self):
        """The saved map is put aside, not deleted: map.npz.old."""
        if self._writing is not None:
            self._writing.join()
        if self.file.exists():
            os.replace(self.file, self.file.with_name(self.file.name + '.old'))
        self.before.unlink(missing_ok=True)
        self.saved, self._next = None, 0.0
