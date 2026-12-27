"""The car as a browser or a recording needs it, small enough to be sent five times a second."""
import base64
import math
import time
import zlib

import numpy as np

from rover.geometry import transform
from rover.grid import RES
from rover.params import CAMERA_TILT, CAMERA_WIDE, CAMERA_X, CAMERA_Z, FITTED, HALF_L, HALF_W, SENSORS, TRACK, V_MAX

MAP_EVERY = 1.0


def report(car, camera, seen, name='', recorder=None, album=None, health=None, map_every=MAP_EVERY):
    """The car as one browser needs it; what seldom changes only when it did since `seen`."""
    with car.lock:
        a, link, lidar = car.autonomy, car.stm32, car.lidar
        driving = a.plan is not None and a.state == 'driving'
        f = a.follower
        cm = lambda points: np.round(np.asarray(points, float).reshape(-1, 2) * 100).astype(int).ravel().tolist()
        out = dict(
            t=round(car.t, 3), autonomy=a.state, hindrance=car.hindrance(), dropped=car.goal_dropped,
            pose=[round(float(v), 3) for v in a.pose], goal=None if a.goal is None else np.round(a.goal, 2).tolist(),
            path=cm(a.plan.path[::2]) if driving else cm(f.way(a.pose)) if f else [], left=round(float(a.plan.along[-1]), 2) if driving else None,
            scan=cm(transform(a.last_scan_at, a.last_scan_pts[::2])), quality=round(a.match_quality, 2),
            speed=round(float(a._v), 2), limit=round(a.limit * V_MAX * max(a.speed_scale, 1), 2),
            stm32=link.state if link else None, battery=link.battery if link else None, charge=car.battery.percent, low=car.battery.told,
            contacts=a.felt, waiting=a.waiting, floor=[None if f is None else int(f) for f in a.floor], drops=a.drops, scale=round(a.speed_scale, 2), house=car.knows_house(), tour=car.tour and dict(car.tour, stops=[dict(name=s['name'], state=s['state']) for s in car.tour['stops']]),
            ranges=[None if r is None else -1 if r == math.inf else round(r, 2) for r in (link.ranges if link else [None] * 5)],
            working={'stm32': car.hindrance() not in ('stm32_missing', 'stm32_silent'), **{n: car.working(n) for n in ('lidar', 'gyro', 'ranges')}},
            follow=f and dict(kind=f.kind, phase=f.phase, held=a.held), eyes=link.eyes if link else None,
            place=a.place, frame=a.frame, camera=camera.state if camera else 'none',
            events=[e for e in car.events if e[0] > seen.get('event', 0)][-40:])
        if out['events']:
            seen['event'] = out['events'][-1][0]
        g, now = a.grid, time.monotonic()
        version = id(g), g.version
        if seen.get('map') != version and now - seen.get('map_at', -1e9) > map_every:
            seen['map'], seen['map_at'] = version, now
            cells = np.where(g.log < -0.3, 1, 0).astype(np.uint8)
            cells[g.walls] = 2
            cells[g.low_obstacles] = 3
            cells[g.drop] = 4
            rows, cols = np.nonzero(cells.any(1))[0], np.nonzero(cells.any(0))[0]
            if len(rows):
                r0, r1, c0, c1 = rows[0], rows[-1] + 1, cols[0], cols[-1] + 1
                out['map'] = dict(w=int(c1 - c0), h=int(r1 - r0), res=RES, x=round((g.c0 + float(c0)) * RES, 3),
                                  y=round((g.r0 + float(r0)) * RES, 3),
                                  cells=base64.b64encode(zlib.compress(cells[r0:r1, c0:c1].tobytes(), 5)).decode())
            else:
                out['map'] = None
        if seen.get('home') != car.home.version:
            seen['home'] = car.home.version
            out['home'] = car.home.as_told()
    for what, value in (('drive', recorder and recorder.last), ('photos', album and album.version), ('health', health and health.now)):
        if value is not None and seen.get(what) != value:
            seen[what] = out[what] = value
    if 'greeted' not in seen:           # what does not change
        seen['greeted'] = True
        out['name'] = name
        out['shape'] = dict(length=2 * HALF_L, width=2 * HALF_W, fastest=V_MAX, track=TRACK,
                            camera=dict(x=CAMERA_X, z=CAMERA_Z, tilt=CAMERA_TILT, wide=CAMERA_WIDE),
                            sensors=[dict(look=SENSORS[i][0], x=SENSORS[i][1], y=SENSORS[i][2], fitted=i in FITTED) for i in range(5)])
    return out
