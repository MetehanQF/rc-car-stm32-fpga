"""How well do the front sensors protect the front corners? A low box stands beside the rover's nose, on
the inside of the first turn, where neither the LiDAR (too low) nor the three ToF sensors (too far to the
side) see it. Compares steering with and without the caution for unchecked floor, and with a second pair of
side sensors. A pair at 60 degrees is not tried: on the real car it would look at its own fender.

    python3 corner.py [trials]"""
import math
import os
import sys

os.environ.setdefault('OPENBLAS_NUM_THREADS', '1')
from multiprocessing import Pool

CAUTION = None
SIDE_X, SIDE_Y = 0.163, 0.074          # where a sensor fits in the bumper corner (C-Rover/mechanical/rover.py)
CASES = [('3 sensors, plain steering', None, 0.0), ('3 sensors, cautious steering', None, None),
         ('+ 45 deg pair, plain steering', 45, 0.0), ('+ 45 deg pair, cautious steering', 45, None),
         ('+ 50 deg pair, plain steering', 50, 0.0)]


def trial(job):
    case, seed = job
    _, extra, blind = CASES[case]
    from rover import params
    side = tuple((math.radians(a), SIDE_X, y) for a, y in ((-extra, -SIDE_Y), (extra, SIDE_Y))) if extra else ()
    tof = [t for t in params.TOF if abs(t[0]) < 0.6]
    tof = tuple(tof) + side
    import numpy as np
    from rover import autonomy, controller, grid
    global CAUTION
    CAUTION = CAUTION or controller.BLIND
    from sim import sensors
    from sim.simulation import Simulation
    from sim.world import World, box
    params.TOF = grid.TOF = sensors.TOF = tof
    autonomy.TOF_STOP = (0.09, 0.14, 0.09) + (0.05, 0.05) * bool(extra)
    controller.BLIND = CAUTION if blind is None else blind
    rng = np.random.default_rng(seed)
    world = World(6, 6)
    side = rng.choice([-1, 1])
    goal, at = side * math.radians(rng.uniform(40, 110)), side * math.radians(rng.uniform(35, 75))
    far = rng.uniform(0.42, 0.60)
    world.add(box(3 + far * math.cos(at), 3 + far * math.sin(at), 0.15, 0.15, rng.uniform(0, 1.5)), low=True)
    sim = Simulation(world, (3, 3, 0), seed)
    sim.set_goal(3 + 2 * math.cos(goal), 3 + 2 * math.sin(goal))
    state = sim.run(60)
    return case, state == 'arrived', sim.vehicle.collisions > 0, sim.t


if __name__ == '__main__':
    trials = int(sys.argv[1]) if len(sys.argv) > 1 else 60
    with Pool(3) as pool:
        rows = pool.map(trial, [(c, s) for s in range(trials) for c in range(len(CASES))], chunksize=1)
    for c, (name, _, _) in enumerate(CASES):
        mine = [r for r in rows if r[0] == c]
        print(f'{name:34} contact {sum(r[2] for r in mine):3}/{trials}   arrived {sum(r[1] for r in mine):3}/{trials}'
              f'   mean time {sum(r[3] for r in mine) / trials:.0f} s')
