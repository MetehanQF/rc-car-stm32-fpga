"""Whole flats: does the car find its way through all rooms, and itself when it is started or put down somewhere?

    python3 house.py [flats] [first] [processes]

In each flat it first drives from room to room without knowing anything, then is started again at three places with the
map it made, and at each is carried to another."""
import os
import sys

os.environ.setdefault('OPENBLAS_NUM_THREADS', '1')
from multiprocessing import Pool

import numpy as np

from sim.simulation import Simulation
from sim.survey import spots
from sim.world import random_house


def wait(sim, until, limit):
    end = sim.t + limit
    while sim.t < end and not until():
        sim.step()
    return until()


def flat(seed):
    rng = np.random.default_rng([seed, 9])
    world, start, places = random_house(seed)
    sim, reached, worst = Simulation(world, start, seed), 0, 0.0
    for place in places:
        sim.autonomy.cancel()
        sim.set_goal(*place)
        wait(sim, lambda: sim.autonomy.state in ('arrived', 'unreachable', 'stuck', 'lost'), 240)
        reached += sim.autonomy.state == 'arrived' and np.hypot(*(sim.vehicle.pose[:2] - place)) < 0.25
        worst = max(worst, sim.error()[0])
    grid, somewhere = sim.autonomy.grid, spots(world, start)
    found = noticed = wrong = 0
    seconds = []
    for _ in range(3):
        put = lambda: np.array([*somewhere[rng.integers(len(somewhere))], rng.uniform(-np.pi, np.pi)])
        again = Simulation(world, put(), seed, saved=grid, origin=start)
        if wait(again, lambda: again.autonomy.place == 'found', 30):
            seconds.append(again.t)
            found += again.error()[0] < 0.1
            wrong += again.error()[0] >= 0.1
            wait(again, lambda: False, 1)
            again.vehicle.pose = put()
            wait(again, lambda: False, 1)
            right = wait(again, lambda: again.autonomy.state != 'lost' and again.error()[0] < 0.1, 40)
            noticed += right
            wrong += not right and again.autonomy.state != 'lost'
    return seed, len(places), int(reached), sim.vehicle.collisions, worst, sim.driven, found, noticed, wrong, seconds


if __name__ == '__main__':
    count, first, procs = (int(a) for a in sys.argv[1:] + ['6', '0', '3'][len(sys.argv) - 1:])
    rows = []
    with Pool(procs) as pool:
        for r in pool.imap_unordered(flat, range(first, first + count)):
            rows.append(r)
            print('  flat {}: {}/{} rooms, {} contacts, worst position error {:.1f} cm in {:.0f} m; found itself {}/3, after being carried {}, wrong {}'
                  .format(r[0], r[2], r[1], r[3], 100 * r[4], r[5], *r[6:9]), flush=True)
    total = lambda k: sum(r[k] for r in rows)
    times = [s for r in rows for s in r[9]]
    print(f'{total(2)}/{total(1)} rooms reached, {total(3)} contacts, worst position error {100 * max(r[4] for r in rows):.1f} cm')
    print(f'found itself after the start {total(6)}/{3 * len(rows)}, in {np.mean(times):.0f} s; after being carried {total(7)}/{len(times)}; wrong {total(8)}')
