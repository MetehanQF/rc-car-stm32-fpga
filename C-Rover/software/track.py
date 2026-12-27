"""Tape on the floor: does the car stay on the line, and in the lane?

    python3 track.py [trials] [first] [processes] [kind ...]

With the STM32's own program, which reads the line sensor. Kinds: bends, corners, gaps and crossing for the line under the
bumper, lane for the camera. A trial is one round of a closed course, or 150 seconds."""
import os
import sys

os.environ.setdefault('OPENBLAS_NUM_THREADS', '1')
from multiprocessing import Pool

import numpy as np

from rover.geometry import transform
from rover.params import FLOOR, HALF_L, HALF_W
from sim import track
from sim.simulation import Simulation

LINES = ('bends', 'corners', 'gaps', 'crossing')
KINDS = (*LINES, 'lane')
CORNERS = np.array([(x, y) for x in (HALF_L, -HALF_L) for y in (HALF_W, -HALF_W)])


class Judge:
    """How far round the car has come, and how far off it was."""
    def __init__(self, course):
        self.course, self.at, self.gone = course[:-1], 0, 0
        self.off = []

    def look(self, spot):
        """`spot` belongs on the course; where it is on it, is looked for near the last place."""
        near = (self.at + np.arange(-12, 26)) % len(self.course)
        far = np.hypot(*(self.course[near] - spot).T)
        k = int(far.argmin())
        self.gone += k - 12
        self.at = int(near[k])
        self.off.append(far[k])

    @property
    def rounds(self):
        return self.gone / len(self.course)


def trial(job):
    seed, kind = job
    world, start, course, *width = track.lane(seed) if kind == 'lane' else track.line(seed, kind)
    sim, judge, over = Simulation(world, start, seed, stm32=True), Judge(course), 0
    lead = 0.0 if kind == 'lane' else FLOOR[1][0]
    while sim.t < 150 and judge.rounds < 1:
        sim.step()
        if sim.n == 100:
            sim.car.follow('lane', round(width[0], 2)) if width else sim.car.follow('line')
        if sim.n > 100:
            judge.look(transform(sim.vehicle.pose, np.array([lead, 0.0])))
            if width and sim.n % 5 == 0:                          # does a corner of the car stand over a line?
                far = np.hypot(*(transform(sim.vehicle.pose, CORNERS)[:, None] - course).transpose(2, 0, 1)).min(1).max()
                over = max(over, far - width[0] / 2)
            if not sim.autonomy.busy:
                break
    off = np.array(judge.off or [np.inf])
    return seed, judge.rounds >= 1, sim.autonomy.state, judge.rounds, float(np.sqrt((off ** 2).mean())), float(off.max()), over, sim.vehicle.collisions, sim.t


if __name__ == '__main__':
    given = sys.argv[1:]
    count, first, procs = (int(a) for a in given[:3] + ['12', '0', '3'][len(given[:3]):])
    with Pool(procs) as pool:
        for kind in given[3:] or KINDS:
            rows = pool.map(trial, [(s, kind) for s in range(first, first + count)], chunksize=1)
            good = [r for r in rows if r[1]]
            print(f'{kind:9} round {len(good)}/{count}, contacts {sum(r[7] for r in rows)}, off by {100 * np.mean([r[4] for r in rows]):.1f} cm, '
                  f'at most {100 * max(r[5] for r in rows):.1f}' + (f', over the lane\'s edge at most {100 * max(r[6] for r in rows):.1f} cm' if kind == 'lane' else '')
                  + f', {np.mean([r[8] for r in rows]):.0f} s each', flush=True)
            for r in rows:
                if not r[1]:
                    print(f'          {r[0]}: {r[2]} after {r[3]:.2f} rounds, {r[8]:.0f} s')
