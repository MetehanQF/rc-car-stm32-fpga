"""Stairs going down, which neither the LiDAR nor the distance sensors see: does the car stop in front of them?

    python3 stairs.py [trials] [first] [processes]

With the STM32's own program, which does the stopping. Compares the car without floor sensors, with the line sensor in the
middle only, and with a switch at both front corners as well."""
import os
import sys

os.environ.setdefault('OPENBLAS_NUM_THREADS', '1')
from multiprocessing import Pool

import numpy as np

from sim.life import dig
from sim.simulation import Simulation
from sim.world import random_room

KINDS = {'no floor sensor': (0, 0, 0), 'middle only': (0, 1, 0), 'middle and both corners': (1, 1, 1)}


def trial(job):
    seed, fitted, holes = job
    rng = np.random.default_rng([seed, 31])
    world, start, goal = random_room(seed)
    for _ in range(holes):
        dig(world, start, [goal], rng)
    sim = Simulation(world, start, seed, stm32=True)
    see = sim.sensors.floor
    sim.sensors.floor = lambda pose, world: tuple(there if there_is else -1 for there, there_is in zip(see(pose, world), fitted))
    if not any(fitted):
        sim.autonomy.drops = 0
    sim.set_goal(*goal)
    while sim.t < 160 and not sim.vehicle.fallen and sim.autonomy.state in ('calibrating', 'driving'):
        sim.step()
    return seed, sim.vehicle.fallen, sim.autonomy.state, sim.vehicle.collisions, sim.autonomy.drops, sim.t


if __name__ == '__main__':
    count, first, procs = (int(a) for a in sys.argv[1:] + ['30', '0', '3'][len(sys.argv) - 1:])
    with Pool(procs) as pool:
        for name, fitted in KINDS.items():
            rows = pool.map(trial, [(s, fitted, 2) for s in range(first, first + count)], chunksize=1)
            fell = [r[0] for r in rows if r[1]]
            print(f'{name:26} fell {len(fell)}/{count} {fell}; arrived {sum(r[2] == "arrived" and not r[1] for r in rows)}, contacts {sum(r[3] for r in rows)}, '
                  f'edges found {sum(r[4] for r in rows)}, {np.mean([r[5] for r in rows]):.0f} s each', flush=True)
