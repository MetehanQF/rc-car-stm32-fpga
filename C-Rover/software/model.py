"""Makes the panel's model of the car out of the CAD parts: python3 model.py

Reads ../mechanical/cikti/*.stl, keeps only what can be seen from outside, drops detail finer than the panel can show
and writes panel/files/rover.bin. Run it again when the car's shape changes.

The file: three little-endian uint32 (vertices of the body, of one wheel, and indices of the body; the rest are the
wheel's), then 12 bytes a vertex (int16 x, y, z in 0.05 mm; int8 normal; uint8 colour), then uint16 indices. The
wheel's origin is its own centre; it is the left one, and turned half round it is the right one."""
from pathlib import Path

import numpy as np

HERE = Path(__file__).parent
PARTS, OUT = HERE.parent / 'mechanical/cikti', HERE / 'panel/files/rover.bin'
UNIT = 0.05
WHEEL = np.array([110, 130, 50])                # centre of the front left one, mm
# first matching name wins; what is not here is inside the car. The last number is the detail kept, mm.
WHEEL_PARTS = (('jant_on_sol', '#e07a2e', 1.6), ('lastik_tpu_on_sol', '#26272a', 1.6), ('kilit_halkasi_on_sol', '#e07a2e', 1.6),
               ('_gobek_on_sol', '#c9ced3', 1.6))
BODY_PARTS = (('govde', '#3b4048', 1.6), ('alt_kapak', '#3b4048', 3), ('kapak', '#4a5058', 1.6), ('kabin', '#e6e1d6', 1.2),
              ('camurluk', '#e07a2e', 1.2), ('tampon', '#2b2f35', 1.6), ('tavan_rafi', '#22252a', 0.5), ('lidar_diregi', '#22252a', 1.6),
              ('cizgi', '#22252a', 1.6), ('kamera_', '#22252a', 1.6), ('cam_', '#2c3640', 0.4), ('_lidar', '#2a2a2a', 1), ('_kamera', '#111111', 1),
              ('_tof', '#2f7d55', 1), ('_qtr', '#a0302a', 1), ('_lamba_on', '#fff3cf', 1.8), ('_lamba_arka', '#ff5a48', 1.8),
              ('_acil_stop', '#c8302a', 1.6), ('_anahtar', '#111111', 1))


def read(path):
    data = path.read_bytes()
    return np.frombuffer(data, np.dtype([('n', '<f4', 3), ('v', '<f4', (3, 3)), ('a', '<u2')]), int.from_bytes(data[80:84], 'little'), 84)['v'].astype(float)


def collect(parts):
    triangles, colours, detail = [], [], []
    for path in sorted(PARTS.glob('*.stl')):
        for name, colour, fine in parts:
            if path.stem.startswith(name):
                t = read(path)
                triangles.append(t)
                colours.append(np.tile([int(colour[i:i + 2], 16) for i in (1, 3, 5)], (len(t), 1)))
                detail.append(np.full(len(t), fine))
                break
    return np.concatenate(triangles), np.concatenate(colours), np.concatenate(detail)


def outside(t, cell=1.0, slack=1.6):
    """Which triangles are seen from somewhere around: their points against the nearest ones along many directions."""
    cross = np.cross(t[:, 1] - t[:, 0], t[:, 2] - t[:, 0])
    count = np.clip(np.linalg.norm(cross, axis=1) / 2 / (cell / 2) ** 2, 3, None).astype(int)
    owner = np.repeat(np.arange(len(t)), count)
    a, b = np.random.default_rng(0).random((2, len(owner)))
    a, b = np.where(a + b > 1, 1 - a, a), np.where(a + b > 1, 1 - b, b)
    points = t[owner, 0] + a[:, None] * (t[owner, 1] - t[owner, 0]) + b[:, None] * (t[owner, 2] - t[owner, 0])
    seen = np.zeros(len(t), bool)
    for i in range(60):                         # evenly over the sphere, little from below
        z = 1 - 1.5 * (i + 0.5) / 60
        look = np.array([np.sqrt(1 - z * z) * np.cos(i * 2.39996), np.sqrt(1 - z * z) * np.sin(i * 2.39996), z])
        side = np.cross(look, [0, 0, 1]) if abs(z) < 0.99 else np.array([1.0, 0, 0])
        side /= np.linalg.norm(side)
        u, v, depth = points @ side, points @ np.cross(look, side), points @ look
        facing = (cross @ look > 0)[owner]
        u, v = ((x - x.min()) / cell for x in (u, v))
        pixel = u.astype(int) * (int(v.max()) + 1) + v.astype(int)
        nearest = np.full(pixel.max() + 1, -np.inf)
        np.maximum.at(nearest, pixel, depth)
        seen[owner[facing & (depth > nearest[pixel] - slack)]] = True
    return seen


def simplify(t, colours, detail):
    """Corners closer than `detail` become one; triangles that vanish by it are dropped."""
    cells = np.round(t / detail[:, None, None]).astype(int)
    key = np.concatenate([cells, np.repeat(np.round(detail * 10).astype(int)[:, None, None], 3, 1),
                          np.repeat(colours.sum(1)[:, None, None], 3, 1)], 2).reshape(-1, 5)
    _, corner = np.unique(key, axis=0, return_inverse=True)
    corner = corner.reshape(-1)
    middle = np.stack([np.bincount(corner, t.reshape(-1, 3)[:, i]) for i in range(3)], 1) / np.bincount(corner)[:, None]
    corner = corner.reshape(-1, 3)
    good = (corner[:, 0] != corner[:, 1]) & (corner[:, 1] != corner[:, 2]) & (corner[:, 0] != corner[:, 2])
    corner, colours = corner[good], colours[good]
    _, first = np.unique(np.sort(corner, 1), axis=0, return_index=True)
    corner, colours = corner[first], colours[first]
    t = middle[corner]
    cross = np.cross(t[:, 1] - t[:, 0], t[:, 2] - t[:, 0])
    big = np.linalg.norm(cross, axis=1) > 1e-3
    return corner[big], middle, cross[big], colours[big]


def shaded(corner, cross, crease=38):
    """A normal for each triangle's corners: smooth over faces that bend less than `crease` degrees."""
    unit = cross / np.linalg.norm(cross, axis=1, keepdims=True)
    order = np.argsort(corner.reshape(-1), kind='stable')
    start = np.searchsorted(corner.reshape(-1)[order], np.arange(corner.max() + 2))
    normals = np.zeros((len(corner), 3, 3))
    for c in range(corner.max() + 1):
        mine = order[start[c]:start[c + 1]]
        if len(mine):
            f = mine // 3
            near = unit[f] @ unit[f].T > np.cos(np.radians(crease))
            total = near @ cross[f]
            normals[f, mine % 3] = total / np.maximum(np.linalg.norm(total, axis=1, keepdims=True), 1e-9)
    return normals


def mesh(parts, origin=(0, 0, 0)):
    t, colours, detail = collect(parts)
    before = len(t)
    seen = outside(t)
    corner, middle, cross, colours = simplify(t[seen], colours[seen], detail[seen])
    vertex = np.zeros((len(corner), 3), np.dtype([('p', '<i2', 3), ('n', 'i1', 3), ('c', 'u1', 3)]))
    vertex['p'] = np.round((middle[corner] - origin) / UNIT)
    vertex['n'] = np.round(shaded(corner, cross) * 127)
    vertex['c'] = colours[:, None]
    unique, index = np.unique(vertex.reshape(-1), return_inverse=True)
    print(f'{before} triangles, {seen.sum()} seen from outside, {len(corner)} kept, {len(unique)} vertices')
    assert len(unique) < 65536
    return unique, index.reshape(-1).astype('<u2')


if __name__ == '__main__':
    body, body_index = mesh(BODY_PARTS)
    wheel, wheel_index = mesh(WHEEL_PARTS, WHEEL)
    OUT.write_bytes(np.array([len(body), len(wheel), len(body_index)], '<u4').tobytes() + body.tobytes() + wheel.tobytes()
                    + body_index.tobytes() + wheel_index.tobytes())
    print(OUT.name, OUT.stat().st_size // 1000, 'kB')
