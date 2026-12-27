"""A house in one file: its map, and what the owner told about it. The panel gives it out and takes it back, and walk.py
makes one from the LiDAR alone."""
import io
import json
import time
import zipfile

import numpy as np

from .home import Home
from .store import pack, unpack

LARGEST = 20_000_000            # bytes, unpacked too


def write(grid, home=None):
    data = pack(grid)
    if data is None:
        raise ValueError('empty map')
    raw, out = io.BytesIO(), io.BytesIO()
    np.savez_compressed(raw, **data)
    with zipfile.ZipFile(out, 'w') as z:
        z.writestr('house.json', json.dumps(dict(kind='c-rover house', version=1, made=time.time())))
        z.writestr('map.npz', raw.getvalue())
        z.writestr('home.json', json.dumps((home or Home()).as_told(), ensure_ascii=False))
    return out.getvalue()


def read(data):
    """(grid, what was told); ValueError when it is anything else than such a file."""
    try:
        with zipfile.ZipFile(io.BytesIO(data)) as z:
            if sum(i.file_size for i in z.infolist()) > LARGEST:
                raise ValueError
            if json.loads(z.read('house.json'))['kind'] != 'c-rover house':
                raise ValueError
            raw = z.read('map.npz')
            with zipfile.ZipFile(io.BytesIO(raw)) as inner:             # an .npz is one too: nothing in it may swell up
                if sum(i.file_size for i in inner.infolist()) > 30 * LARGEST:
                    raise ValueError
            with np.load(io.BytesIO(raw), allow_pickle=False) as saved:
                grid = unpack(saved)
            told = Home()
            told._read(json.loads(z.read('home.json')))
            return grid, told
    except (zipfile.BadZipFile, KeyError, ValueError, TypeError, OSError, EOFError, NotImplementedError, RuntimeError) as e:
        raise ValueError('not a house') from e
