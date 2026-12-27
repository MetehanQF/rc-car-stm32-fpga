"""The car among people, a cat, glass and mirrors: does it arrive, and does it touch anything?

    python3 lively.py [trials] [first] [processes] [people] [cats] [glass] [mirrors]        default: 12 0 3, then each kind alone

People and the cat see the car and stop in front of it. A contact is the car driving against something; a leg that swings
against the car is counted apart."""
import os
import sys

os.environ.setdefault('OPENBLAS_NUM_THREADS', '1')
from collections import Counter
from multiprocessing import Pool

import numpy as np

from sim.life import GLASS, MIRROR, furnish, move_in
from sim.simulation import Simulation
from sim.world import random_house


def trial(job):
    seed, people, cats, glass, mirrors = job
    rng = np.random.default_rng([seed, 21])
    world, start, places = random_house(seed)
    goals = [places[i] for i in rng.permutation(len(places))[:2]]
    for stuff, count in ((GLASS, glass), (MIRROR, mirrors)):
        for _ in range(count):
            furnish(world, start, goals, rng, stuff)
    move_in(world, start, rng, people, cats)
    sim = Simulation(world, start, seed)
    states, seconds, asked = [], 0.0, 0
    for goal in goals:
        for _ in range(3):                                  # somebody in the doorway: one asks again
            began, asked = sim.t, asked + 1
            sim.set_goal(*goal)
            state = sim.run(sim.t + 150)
            seconds += sim.t - began
            if state == 'arrived':
                break
            for _ in range(250):
                sim.step()
        near = np.hypot(*(sim.vehicle.pose[:2] - goal)) < 0.35
        states.append(state if near or state != 'arrived' else 'wrong place')
    return seed, states, sim.vehicle.collisions, seconds, sim.max_error, sim.driven, asked, sim.vehicle.kicked


def bench(name, jobs, pool):
    rows = []
    for r in pool.imap_unordered(trial, jobs):
        rows.append(r)
        if r[2] or set(r[1]) != {'arrived'}:
            print(f'   flat {r[0]}: {r[1]}, {r[2]} contacts, position error {100 * r[4]:.0f} cm', flush=True)
    states = Counter(s for r in rows for s in r[1])
    touched = [f'{r[0]}:{r[2]}' for r in rows if r[2]]
    print(f'{name:28} reached {states["arrived"]}/{sum(states.values())} in {sum(r[6] for r in rows)} tries, {dict(states)}; contacts {sum(r[2] for r in rows)} ({" ".join(touched)}), walked into {sum(r[7] for r in rows)}; '
          f'{sum(r[5] for r in rows) / max(sum(r[3] for r in rows), 1):.2f} m/s; worst position error {100 * max(r[4] for r in rows):.0f} cm', flush=True)


if __name__ == '__main__':
    given = [int(a) for a in sys.argv[1:]]
    count, first, procs = (given + [12, 0, 3][len(given):])[:3]
    kinds = {'as asked': given[3:7]} if len(given) > 3 else {'nothing': (0, 0, 0, 0), '2 people': (2, 0, 0, 0), 'a cat': (0, 1, 0, 0), '2 glass walls': (0, 0, 2, 0),
                                                             '2 mirrors': (0, 0, 0, 2), 'all of it': (2, 1, 1, 1)}
    with Pool(procs) as pool:
        for name, kind in kinds.items():
            bench(name, [(seed, *kind) for seed in range(first, first + count)], pool)
