"""Drives the rover through many random rooms and reports how often it gets there.

    python3 bench.py [rooms] [first seed] [processes] [--harsh] [--drop] [--stm32] [--slow] [--low=0.05] [--gives]

--harsh makes the sensors, floor and battery far worse than expected.
--drop puts a low box, invisible to the LiDAR, on the route while the rover is driving.
--stm32 puts the STM32's real driving logic between the autonomy and the motors.
--slow also sets the controller's speed switch to its lowest position.
--low=0.05 makes every low thing that many metres tall; otherwise they are 4 to 15 cm, the dropped one 12.
--gives lets the car swing about what it ran into, instead of standing still."""
import os
import sys
import time

os.environ.setdefault('OPENBLAS_NUM_THREADS', '1')
from multiprocessing import Pool

import numpy as np

from rover.geometry import compose, transform
from sim.simulation import Simulation
from sim.world import drop_in_the_way, random_room

LIMIT = 240.0 * (3 if '--slow' in sys.argv else 1)
HARSH, DROP, SLOW = '--harsh' in sys.argv, '--drop' in sys.argv, '--slow' in sys.argv
LOW = next((float(a[6:]) for a in sys.argv if a.startswith('--low=')), None)
STM32 = SLOW or '--stm32' in sys.argv


def drive(seed):
    world, start, goal = random_room(seed, LOW)
    sim = Simulation(world, start, seed, HARSH, STM32)
    sim.vehicle.gives = '--gives' in sys.argv
    if SLOW:
        sim.board.controller['speed'] = 0
    sim.set_goal(*goal)
    began = time.perf_counter()
    dropped = False
    if DROP:
        while sim.driven < 0.6 and sim.t < 30:
            sim.step()
        if sim.autonomy.plan is not None and sim.autonomy.state == 'driving':
            route = transform(start, sim.autonomy.plan.path)
            dropped = drop_in_the_way(world, sim.vehicle.pose, goal, route, True, np.random.default_rng(seed), LOW or 0.12)
    state = sim.run(LIMIT)
    miss = float(np.hypot(*(sim.vehicle.pose[:2] - goal)))
    return dict(seed=seed, dropped=dropped, state=state, time=sim.t, miss=miss, collisions=sim.vehicle.collisions,
                felt=sim.autonomy.felt, imagined=sim.imagined, error=sim.error()[0], max_error=sim.max_error, driven=sim.driven,
                blind=float(np.hypot(*(compose(sim.start, sim.blind) - sim.vehicle.pose)[:2])),
                cpu=(time.perf_counter() - began) / sim.t)


def main():
    given = [a for a in sys.argv[1:] if not a.startswith('--')]
    rooms, first, procs = (int(a) for a in given + ['60', '0', '3'][len(given):])
    with Pool(procs) as pool:
        rows = []
        for r in pool.imap_unordered(drive, range(first, first + rooms)):
            rows.append(r)
            if r['state'] != 'arrived' or r['collisions'] or r['max_error'] > 0.15 or r['miss'] > 0.25:
                print('  room {seed}: {state}, {collisions} collisions, {miss:.2f} m from goal, '
                      'worst position error {max_error:.2f} m, {time:.0f} s'.format(**r), flush=True)
    if DROP:
        rows = [r for r in rows if r['dropped']]
        print(f'box dropped on the route in {len(rows)} rooms; the rest are left out')
    good = [r for r in rows if r['state'] == 'arrived' and not r['collisions'] and r['miss'] <= 0.25]
    col = lambda k: np.array([r[k] for r in rows])
    print(f'{len(good)}/{len(rows)} rooms: at the goal (true position within 25 cm), no contact')
    print(f"rooms with contact: {(col('collisions') > 0).sum()}   states: "
          + ', '.join(f'{s} {(col("state") == s).sum()}' for s in sorted(set(col('state')))))
    print(f"contacts the rover noticed: {col('felt').sum()}, of them imagined: {col('imagined').sum()}   "
          f"most contacts in one room: {col('collisions').max()}")
    print(f"position error: median {np.median(col('error')) * 100:.1f} cm at the end, "
          f"worst moment in any room {col('max_error').max() * 100:.1f} cm")
    print(f"without LiDAR correction: median {np.median(col('blind')) * 100:.0f} cm at the end")
    print(f"driven: median {np.median(col('driven')):.1f} m in {np.median(col('time')):.0f} s; "
          f"computing takes {np.median(col('cpu')) * 100:.0f}% of real time on one core")


if __name__ == '__main__':
    main()
