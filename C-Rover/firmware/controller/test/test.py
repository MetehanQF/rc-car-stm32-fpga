"""The controller's logic by itself, and driving the rover: the real bridge.ino and the STM32's real program at the
other end of an imaginary radio.

    python3 test/test.py [folder]     with a folder: also writes the screens there as PNG"""
import ctypes
import os
import struct
import subprocess
import sys
import tempfile
from pathlib import Path

HERE = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(HERE.parent / 'esp32' / 'tools'))
from simulate import CONNECTED, TEXT, Car, build

WAITING, MANUAL, ASSISTED, AUTONOMOUS, PHONE, STOPPED, NO_LINK, EMERGENCY = range(8)
LEFT, RIGHT, BUZZER = 1, 2, 4
LOW, CENTRE, HIGH = [400, 420, 380, 410], [1650, 1600, 1700, 1640], [2900, 2850, 2950, 2880]
CONTROLLER_ADDRESS = bytes([2, 0x43, 0x52, 0x4F, 0x56, 2])
OPEN = 0xFF


def report(state=MANUAL, stm32=1, pi=0, left=0, right=0, battery=11800, ranges=(9999,) * 5):
    return struct.pack('<cBBBhhH5h', b'S', stm32, state, pi, left, right, battery, *ranges)


class Hand:
    """The controller in somebody's hands. Stick positions -1..1; switches are the names of closed contacts."""
    PINS = dict(slow=0, fast=1, light=2, manual=3, auto_mode=4, tank=5, auto=6)

    def __init__(self, c, calibrated=True):
        self.c, self.app, self.now = c, c.app_new(), 1000
        self.sticks, self.closed, self.buttons, self.stop = [0, 0, 0, 0], {'manual'}, 0, False
        self.expanders, self.wires = True, {}
        self.sent = []
        if calibrated:
            c.app_calibrate(self.app, (ctypes.c_uint16 * 12)(*LOW, *CENTRE, *HIGH))
        self.run(60)

    def axis(self, i):
        v = self.sticks[i]
        return self.wires.get(i, round(CENTRE[i] + v * (HIGH[i] - CENTRE[i] if v > 0 else CENTRE[i] - LOW[i])))

    def run(self, ms, each_20=lambda packet: None):
        for _ in range(ms // 10):
            self.now += 10
            switches = OPEN
            for name in self.closed:
                switches &= ~(1 << self.PINS[name])
            self.c.app_input(self.app, (ctypes.c_uint16 * 4)(*map(self.axis, range(4))), self.expanders, switches & 255,
                             ~self.buttons & 255, self.stop, self.now)
            if self.now % 20 == 0:
                buffer = ctypes.create_string_buffer(32)
                length = self.c.app_packet(self.app, buffer)
                packet = buffer.raw[:length]
                self.sent.append(packet)
                each_20(packet)

    def hear(self, data, strength=-50):
        self.c.app_report(self.app, data, strength, self.now)

    def heard(self, ms, **what):
        for _ in range(ms // 100):
            self.hear(report(**what))
            self.run(100)

    @property
    def packet(self):
        kind, sequence, a, b, c, d, switches, buttons = struct.unpack('<cH4h2B', self.sent[-1])
        return dict(axis=[a, b, c, d], speed=switches & 3, light=switches >> 2 & 1, mode=switches >> 3 & 3, tank=switches >> 5 & 1,
                    auto=switches >> 6 & 1, stop=switches >> 7, buttons=buttons, sequence=sequence)

    def outputs(self, at=0):
        light = ctypes.create_string_buffer(24)
        on = self.c.app_outputs(self.app, light, self.now + at)
        return on, [tuple(light.raw[i:i + 3]) for i in range(0, 24, 3)]

    def count(self, bit, ms=1000):
        """How often it switches on, and for how long altogether."""
        times, on, before = 0, 0, False
        for t in range(0, ms, 10):
            now = bool(self.outputs(t)[0] & bit)
            times += now and not before
            on += 10 * now
            before = now
        return times, on

    def picture(self, name, folder):
        pixels = (ctypes.c_uint16 * (320 * 240))()
        self.c.app_draw(self.app, pixels, self.now)
        if folder:
            from PIL import Image
            points = bytearray()
            for p in pixels:
                points += bytes([(p >> 11) * 255 // 31, (p >> 5 & 63) * 255 // 63, (p & 31) * 255 // 31])
            Image.frombytes('RGB', (320, 240), bytes(points)).resize((640, 480), 0).save(Path(folder) / f'{name}.png')
        return bytes(pixels)


def library(folder):
    out = Path(folder) / 'controller.so'
    subprocess.run(['g++', '-std=c++17', '-O1', '-g', '-fPIC', '-shared', '-Wall', '-Wextra', '-Werror', '-fsanitize=undefined',
                    '-fno-sanitize-recover=all', HERE / 'test/host.cpp', '-o', out], check=True)
    c = ctypes.CDLL(str(out))
    c.app_new.restype = ctypes.c_void_p
    p, n, u = ctypes.c_void_p, ctypes.c_int, ctypes.c_uint32
    for name, *types in (('input', p, p, ctypes.c_bool, n, n, ctypes.c_bool, u), ('report', p, ctypes.c_char_p, n, u), ('battery', p, n),
                         ('turned', p, n), ('pressed', p), ('packet', p, p), ('outputs', p, p, u), ('draw', p, p, u), ('calibrate', p, p),
                         ('calibration', p, p), ('settings', p)):
        getattr(c, 'app_' + name).argtypes = types
    return c


def rules(c, folder):
    failed = 0

    def check(what, good, seen=''):
        nonlocal failed
        failed += not good
        print('ok  ' if good else 'FAIL', what, '' if good else seen)

    check('both sketches speak the same radio language', (HERE / 'controller/radio.h').read_bytes() == (HERE.parent / 'esp32/bridge/radio.h').read_bytes())
    check('the report has the size that is unpacked here', c.report_size() == len(report()))

    # ---- sticks and switches
    h = Hand(c)
    check('at rest', h.packet['axis'] == [0, 0, 0, 0] and not h.packet['stop'], h.packet)
    for i in range(4):
        for v in (1, -1, 0.5):
            h.sticks = [0, 0, 0, 0]
            h.sticks[i] = v
            h.run(20)
            want = [0, 0, 0, 0]
            want[i] = round(v * 1000)
            check(f'stick {i} at {v}', all(abs(a - b) <= 2 for a, b in zip(h.packet['axis'], want)), h.packet)
    h.sticks = [1.1, -1.1, 0, 0]
    h.run(20)
    check('never more than full', h.packet['axis'][:2] == [1000, -1000], h.packet)
    h.sticks = [0] * 4
    for closed, name, value in (({'slow'}, 'speed', 0), (set(), 'speed', 1), ({'fast'}, 'speed', 2), ({'manual'}, 'mode', 0), (set(), 'mode', 1),
                                ({'auto_mode'}, 'mode', 2), ({'light'}, 'light', 1), ({'tank'}, 'tank', 1), ({'auto'}, 'auto', 1),
                                (set(), 'auto', 0), (set(), 'tank', 0), (set(), 'light', 0)):
        h.closed = closed
        h.run(60)
        check(f'{closed or "nothing"} closed: {name} {value}', h.packet[name] == value, h.packet)
    h.buttons = 0b0101
    h.run(60)
    check('buttons', h.packet['buttons'] == 5, h.packet)
    h.buttons = 0
    before = h.packet['light']
    h.closed = {'light'}
    h.run(20)
    h.closed = set()
    h.run(100)
    check('a bouncing contact does not count', not any(s[-2] >> 2 & 1 for s in h.sent[-6:]) and before == 0)
    numbers = [struct.unpack_from('<H', s, 1)[0] for s in h.sent]
    check('numbers every packet', all(b - a == 1 for a, b in zip(numbers, numbers[1:])))
    count = len(h.sent)
    h.run(1000)
    check('50 a second', len(h.sent) - count == 50)

    # ---- STOP, and everything that must stop the rover
    h = Hand(c)
    h.closed = {'auto_mode', 'auto', 'fast'}
    h.sticks = [0, 1, 0, 0]
    h.run(100)
    check('drives and has autonomy on', h.packet['axis'][1] == 1000 and h.packet['auto'] and not h.packet['stop'], h.packet)
    h.stop = True
    h.run(20)
    check('STOP goes out at once', h.packet['stop'] == 1, h.packet)
    h.stop = False
    h.run(100)
    for name, broken in (('cut wire', {1: 0}), ('short to the supply', {3: 3290})):
        h.wires = broken
        h.run(60)
        check(f'{name}: not yet, it may be noise', not h.packet['stop'] and h.packet['axis'][1] == 1000, h.packet)
        h.run(100)
        check(f'{name}: stops', h.packet['stop'] == 1 and h.packet['axis'] == [0] * 4 and not h.packet['auto'], h.packet)
        h.picture('cubuk-arizasi', folder)
        h.wires = {}
        h.run(100)
        check(f'{name}: works again', not h.packet['stop'] and h.packet['axis'][1] == 1000, h.packet)
    h.expanders = False
    h.run(60)
    check('switch boards silent for a moment: keeps the last', h.packet['speed'] == 2 and not h.packet['stop'], h.packet)
    h.run(100)
    check('for longer: stops', h.packet['stop'] == 1 and not h.packet['auto'], h.packet)

    # ---- calibration
    h = Hand(c, calibrated=False)
    h.sticks = [0, 1, 0, 0]
    h.run(100)
    check('does not drive uncalibrated', h.packet['stop'] == 1 and h.packet['axis'] == [0] * 4, h.packet)
    h.picture('ayarsiz', folder)
    h.sticks = [0] * 4
    c.app_pressed(h.app)
    h.picture('menu', folder)
    c.app_pressed(h.app)
    h.run(100)
    c.app_pressed(h.app)
    h.run(100)
    h.picture('ayar1', folder)
    h.run(1500)
    c.app_pressed(h.app)
    h.run(100)
    for sticks in ([1, 1, 1, 1], [-1, -1, -1, 0.2], [0, 0, 0, -1]):
        h.sticks = sticks
        h.run(200)
        if sticks[3] == 0.2:
            h.picture('ayar2', folder)
    h.sticks = [0, 1, 0, 0]
    h.run(100)
    check('nothing drives during the calibration', h.packet['stop'] == 1 and h.packet['axis'] == [0] * 4, h.packet)
    c.app_pressed(h.app)
    h.run(100)
    kept = (ctypes.c_uint16 * 12)()
    c.app_calibration(h.app, kept)
    check('finds the ends and the middle', list(kept) == LOW + CENTRE + HIGH, list(kept))
    check('asks for it to be stored', c.app_settings(h.app) >> 10 == 1 and c.app_settings(h.app) >> 10 == 0)
    check('and drives', not h.packet['stop'] and h.packet['axis'][1] == 1000, h.packet)
    h.sticks = [0] * 4
    c.app_pressed(h.app)
    c.app_pressed(h.app)
    h.run(500)
    c.app_pressed(h.app)
    h.run(100)
    c.app_pressed(h.app)                                    # the sticks were not moved
    c.app_calibration(h.app, kept)
    check('a careless calibration changes nothing', list(kept) == LOW + CENTRE + HIGH, list(kept))

    # ---- menu
    h = Hand(c)
    c.app_pressed(h.app)
    c.app_turned(h.app, 1)
    c.app_pressed(h.app)
    c.app_turned(h.app, -3)
    h.picture('parlaklik', folder)
    c.app_pressed(h.app)
    check('brightness', c.app_settings(h.app) & 255 == 50)
    c.app_turned(h.app, 1)
    c.app_pressed(h.app)
    c.app_turned(h.app, 1)
    c.app_pressed(h.app)
    check('vibration and sound off', c.app_settings(h.app) >> 8 & 3 == 0)
    h.sticks = [0, 1, 0, 0]
    h.run(100)
    check('the menu does not disturb the driving', h.packet['axis'][1] == 1000 and not h.packet['stop'], h.packet)
    h.stop = True
    h.run(20)
    check('silent when told so', h.count(LEFT)[1] == h.count(BUZZER)[1] == 0)

    for name, steps, clicks in (('right', [3, 2, 0, 1, 3], -1), ('left', [3, 1, 0, 2, 3], 1), ('bounce', [3, 2, 3, 2, 3, 1, 3], 0),
                                ('bouncing right', [3, 2, 3, 2, 0, 2, 0, 1, 3, 1, 3], -1), ('twice', [3, 1, 0, 2, 3, 1, 0, 2, 3], 2)):
        check(f'knob: {name}', c.knob(bytes(steps), len(steps)) == clicks, c.knob(bytes(steps), len(steps)))

    # ---- lights, vibration, sound
    h = Hand(c)
    lit = [sum(any(x) for x in h.outputs(t)[1]) for t in range(0, 1100, 90)]
    check('looks for the rover: one blue light wanders', max(lit) == 1 and h.outputs(0)[1] != h.outputs(90)[1], lit)
    h.picture('araniyor', folder)
    h.hear(report())
    h.run(10)
    check('connected: green, one short pulse, one beep', h.outputs()[1][0] == (0, 51, 0) and h.count(LEFT)[0] == h.count(BUZZER)[0] == 1, h.outputs())
    h.heard(1500)
    check('manual: white', h.outputs()[1][3] == (40, 40, 40), h.outputs())
    h.picture('manuel', folder)
    brightest = max(max(x) for t in range(0, 3000, 50) for x in h.outputs(t)[1])
    check('never brighter than 20 %', brightest <= 51, brightest)
    for closed, colour in (({'auto_mode'}, (32, 0, 51)), (set(), (0, 40, 51))):
        h.closed = closed
        h.heard(300)
        check(f'colour of the mode {closed}', h.outputs()[1][3] == colour, h.outputs())
    h.closed = {'manual'}
    h.heard(300, ranges=(100, 9999, 350, 9999, 100))
    pulses = h.count(LEFT)
    check('something near: orange, pulses', h.outputs()[1][0] == (51, 18, 0) and 1 <= pulses[0] <= 4 and pulses[1] < 400, pulses)
    h.heard(300, ranges=(9999, 9999, 230, 9999, 9999))
    check('nearer: faster', h.count(LEFT)[0] > pulses[0], h.count(LEFT))
    h.heard(300, ranges=(9999, 150, 9999, 9999, 9999))
    check('very near: red, no pause, fast beeps', h.outputs()[1][0] == (51, 0, 0) and h.count(LEFT)[1] == 1000 and h.count(BUZZER)[0] >= 6, h.count(BUZZER))
    h.heard(300, ranges=(-1, -1, -1, -1, -1))
    check('broken sensors warn of nothing', h.count(LEFT)[1] == 0 and h.outputs()[1][0] == (40, 40, 40), h.outputs())
    h.buttons = 1
    h.heard(300)
    on, off = (max((h.outputs(t)[1] for t in range(0, 500, 20)), key=lambda x: f(x[0])) for f in (lambda c: sum(c), lambda c: -sum(c)))
    check('left signal: only the left side blinks', on[0] == (51, 34, 0) and off[0] == (0, 0, 0) and on[7] == (40, 40, 40), (on, off))
    h.buttons = 4
    h.heard(300)
    check('horn', h.count(BUZZER)[1] == 1000)
    h.buttons = 0
    h.stop = True
    h.heard(100)
    check('STOP: red, one long pulse', h.outputs()[1][0] == (51, 0, 0) and h.count(RIGHT)[0] == 1 and h.count(RIGHT)[1] >= 450, h.count(RIGHT))
    h.heard(300, state=STOPPED)
    h.picture('stop', folder)
    h.stop = False
    h.heard(1000)
    for _ in range(200):
        c.app_battery(h.app, 3350)
    h.heard(100)
    levels = [h.outputs(t)[1][0][0] for t in range(0, 3000, 100)]
    check('low battery: slow orange breathing', max(levels) > 45 and min(levels) < 5, levels)
    h.picture('pil', folder)
    h.run(400)                                              # the last report is 500 ms old now
    pulses, beeps = h.count(LEFT), h.count(BUZZER)
    check('link lost: blinks red, three pulses, two beeps', pulses[0] == 3 and beeps[0] == 2 and
          {h.outputs(t)[1][0] for t in range(0, 500, 20)} == {(51, 0, 0), (0, 0, 0)}, (pulses, beeps))
    h.picture('koptu', folder)

    # ---- driving the rover through the real bridge and the STM32's program
    bridge = build()
    car = Car(bridge)
    os.unlink(bridge)
    h = Hand(c)
    h.closed = {'manual', 'fast'}
    range_ = True

    def together(ms, before=lambda: None):
        buffer = ctypes.create_string_buffer(100)
        for _ in range(ms // 10):
            before()
            h.run(10, lambda packet: range_ and car.c.host_radio(CONTROLLER_ADDRESS, packet, len(packet)))
            car.run(10)
            while n := car.c.host_radio_sent(buffer):
                if range_:
                    h.hear(buffer.raw[:n])
    for sensor in range(5):
        car.c.host_distance(sensor, 600 + 100 * sensor)
    car.c.host_battery(11700)
    together(1500)
    check('unlocks the rover', car.state == MANUAL, car.state)
    h.sticks = [0, 1, 0, 0]
    together(600)
    check('drives forwards', car.wheels == (1000, 1000), car.wheels)
    h.picture('suruyor', folder)
    h.sticks = [0, 0, 1, 0]
    together(600)
    check('turns right', car.wheels == (1000, -1000), car.wheels)
    h.sticks, h.closed = [0, 1, 0, -1], {'manual', 'tank'}
    together(800)
    check('tank steering, medium speed', car.wheels == (600, -600), car.wheels)
    h.sticks, h.closed = [0, 1, 0, 0], {'fast'}
    together(800)
    check('assisted: drives while it is clear', car.wheels == (1000, 1000) and car.state == ASSISTED, car.wheels)
    car.c.host_distance(2, 150)
    together(500)
    check('and not into something', car.wheels == (0, 0), car.wheels)
    h.picture('engel', folder)
    car.c.host_distance(2, 800)
    together(800)
    range_ = False
    together(600)
    check('out of reach: the rover stands', car.wheels == (0, 0) and car.state == NO_LINK, car.state)
    range_ = True
    together(1500)
    check('back in reach with the stick pushed: still stands', car.wheels == (0, 0) and car.state == WAITING, car.state)
    h.picture('birak', folder)
    h.sticks = [0] * 4
    together(700)
    h.sticks = [0, 0.5, 0, 0]
    together(600)
    check('and drives after letting go', car.wheels[0] > 400, car.wheels)
    h.stop = True
    together(200)
    check('STOP', car.wheels == (0, 0) and car.state == STOPPED, car.state)
    h.stop = False
    together(1000)
    check('no driving until the stick was let go', car.wheels == (0, 0), car.wheels)
    h.sticks = [0] * 4
    together(700)
    h.sticks = [0, 0.5, 0, 0]
    together(500)
    h.wires = {1: 0}
    together(400)
    check('a cut stick wire stops the rover', car.wheels == (0, 0) and car.state == STOPPED, car.state)
    h.wires, h.sticks = {}, [0] * 4
    together(800)
    car.c.host_emergency(True)
    together(300)
    h.picture('acil', folder)
    check('hears of the emergency stop', car.state == EMERGENCY, car.state)
    car.c.host_emergency(False)
    car.c.host_stm32(False)
    together(900)
    h.picture('stm32', folder)
    print(f'{failed} failed')
    return not failed


if __name__ == '__main__':
    with tempfile.TemporaryDirectory() as work:
        sys.exit(not rules(library(work), sys.argv[1] if len(sys.argv) > 1 else None))
