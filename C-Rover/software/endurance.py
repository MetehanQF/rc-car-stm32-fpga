"""Runs the virtual car in real time for a while: goals all over the room, and every now and then something breaks.

    python3 endurance.py [minutes] [seed]

Whatever breaks, the car has to stand still within a second, must not set off again by itself where the rules say
so, and has to drive on once things are put right. Also watches the program's memory and computing time."""
import json
import os
import random
import subprocess
import sys
import time
import urllib.request

import numpy as np

from rover.geometry import compose, inverse
from sim.survey import spots as reachable
from sim.world import World

PANEL, ROOM = 8391, 8392
minutes = float(sys.argv[1]) if len(sys.argv) > 1 else 5
rng = random.Random(int(sys.argv[2]) if len(sys.argv) > 2 else 1)
failed = 0


def ask(port, path, body=None):
    data = None if body is None else json.dumps(body).encode()
    with urllib.request.urlopen(urllib.request.Request(f'http://127.0.0.1:{port}{path}', data, {'Content-Type': 'application/json'}), timeout=5) as r:
        return json.loads(r.read() or b'{}')


def room(**command):
    return ask(ROOM, '/command', command)


def truth():
    return ask(ROOM, '/state')


def panel():
    """One report, as the page gets it."""
    with urllib.request.urlopen(f'http://127.0.0.1:{PANEL}/events', timeout=5) as r:
        return json.loads(r.readline()[6:])


def check(what, good, seen=''):
    global failed
    if not good:
        failed += 1
        print('FAIL', what, seen, flush=True)


def moved(seconds):
    a = np.array(truth()['pose'])
    time.sleep(seconds)
    b = np.array(truth()['pose'])
    return float(np.hypot(*(b - a)[:2])) + abs(float(np.sin((b - a)[2] / 2))) * 0.3


def somewhere():
    """A reachable place in the room, in the car's own coordinates."""
    s = truth()
    world = World(*s['room'])
    for shape in s['shapes'][1:]:
        world.add(np.array(shape['points']), shape['low'])
    spots = reachable(world, s['pose'])
    while True:
        x, y = spots[rng.randrange(len(spots))]
        if np.hypot(x - s['pose'][0], y - s['pose'][1]) > 1:
            return compose(inverse(s['start']), (x, y, 0))[:2]


def flick():
    room(do='set', name='auto', value=False)
    time.sleep(0.8)
    room(do='set', name='auto', value=True)


# name, how to break it, how to put it right, does the car drive on without somebody flicking the switch?
FAULTS = [
    ('STOP', dict(do='set', name='stop', value=True), dict(do='set', name='stop', value=False), False),
    ('emergency stop', dict(do='emergency', on=True), dict(do='emergency', on=False), False),
    ('cable', dict(do='break', name='cable', on=True), dict(do='break', name='cable', on=False), False),
    ('controller off', dict(do='controller', on=False), dict(do='controller', on=True), False),
    ('LiDAR', dict(do='break', name='lidar', on=True), dict(do='break', name='lidar', on=False), True),
    ('gyro', dict(do='break', name='gyro', on=True), dict(do='break', name='gyro', on=False), True),
    ('distance sensor', dict(do='break', name='1', on=True), dict(do='break', name='1', on=False), True),
]


def main():
    car = subprocess.Popen([sys.executable, 'virtual.py', '--port', str(PANEL), '--remote-port', str(ROOM), '--room', '12'], stdout=subprocess.DEVNULL)
    states, faults, slowest = {}, {}, 0.0
    try:
        time.sleep(6)
        program = int(subprocess.run(['pgrep', '-P', str(car.pid), '-f', 'drive.py'], capture_output=True, text=True).stdout.split()[0])
        usage = lambda: (sum(map(int, open(f'/proc/{program}/stat').read().rsplit(')', 1)[1].split()[11:13])) / os.sysconf('SC_CLK_TCK'),
                         int(open(f'/proc/{program}/statm').read().split()[1]) * 4096 / 1e6)
        began, (cpu, memory) = time.monotonic(), usage()
        end = began + 60 * minutes
        while time.monotonic() < end:
            x, y = somewhere()
            ask(PANEL, '/command', dict(do='goal', x=float(x), y=float(y)))
            until, broken = time.monotonic() + 60, False
            at = time.monotonic() + rng.uniform(1, 9)
            while time.monotonic() < until:
                time.sleep(0.25)
                state = panel()['autonomy']
                if state != 'driving':
                    break
                if not broken and time.monotonic() > at:
                    broken = True
                    name, hurt, heal, alone = rng.choice(FAULTS)
                    faults[name] = faults.get(name, 0) + 1
                    room(**hurt)
                    time.sleep(1)
                    way = moved(0.7)
                    check(f'{name}: stands still within a second', way < 0.01, way)
                    room(**heal)
                    if not alone:
                        time.sleep(1.5)
                        way = moved(0.7)
                        check(f'{name}: does not set off by itself', way < 0.01, way)
                        flick()
            else:
                state = 'too slow'
            states[state] = states.get(state, 0) + 1
            slowest = max(slowest, truth()['late'])
        spent = time.monotonic() - began
        cpu2, memory2 = usage()

        x, y = somewhere()                                      # and now the program is killed while driving
        ask(PANEL, '/command', dict(do='goal', x=float(x), y=float(y)))
        time.sleep(3)
        os.kill(program, 9)
        time.sleep(1)
        way = moved(0.7)
        check('program killed: stands still within a second', way < 0.01, way)
        time.sleep(6)
        s, back = truth(), panel()
        check('and after its restart too', back['goal'] is None and moved(0.7) < 0.01, back['autonomy'])
        check('it knows the room again', back['place'] == 'found', back['place'])
        flick()
        time.sleep(1)
        check('ready again', panel()['hindrance'] is None, panel()['hindrance'])
        check('nothing was touched', s['collisions'] == 0, s['collisions'])
        print(f'{sum(states.values())} goals in {spent / 60:.1f} min: ' + ', '.join(f'{k} {v}' for k, v in states.items()))
        print('faults: ' + ', '.join(f'{k} {v}' for k, v in faults.items()))
        print(f'computing {100 * (cpu2 - cpu) / spent:.0f}% of one core, memory {memory:.0f} -> {memory2:.0f} MB, '
              f'virtual car at most {1000 * slowest:.0f} ms late')
        check('memory does not grow', memory2 < memory + 30, memory2)
    finally:
        car.terminate()
        car.wait()
    print(f'{failed} failed')
    return failed


if __name__ == '__main__':
    sys.exit(bool(main()))
