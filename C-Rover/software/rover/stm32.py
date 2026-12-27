"""The serial line to the STM32, which has the last word on who drives (C-Rover/docs/kumanda.md).

Each command goes out once and is never repeated here: if the autonomy stops calling send(), the Pi falls
silent and the STM32 stops the rover after 300 ms. What the STM32 reports goes to the autonomy: its gyro and
distance sensors, whether the autonomy is really driving, how fast it may go, and what the wheels do while
somebody else drives.

    python3 -m rover.stm32 /dev/ttyAMA0                            show the reports, ask for standstill
    python3 -m rover.stm32 /dev/ttyAMA0 --left 0.2 --right 0.2     ask for a speed, for the bench"""
import argparse
import math
import time

from .interface import TrackCommand
from .params import FITTED
from .serialport import SerialPort

STATES = ('waiting', 'manual', 'assisted', 'autonomous', 'phone', 'stopped', 'no link', 'emergency stop')
AUTONOMOUS = 3
CLEAR = 9999                                    # a distance sensor that sees nothing within its reach


def crc16(data):                                # CRC-16/CCITT-FALSE
    crc = 0xFFFF
    for byte in data:
        crc ^= byte << 8
        for _ in range(8):
            crc = (crc << 1 ^ 0x1021 if crc & 0x8000 else crc << 1) & 0xFFFF
    return crc


class Stm32:
    """`port` has read(), which returns at once with what is there, and write(data)."""
    def __init__(self, port, autonomy, t):
        self.port, self.autonomy = port, autonomy
        self.sequence, self.text = 0, b''
        self.state = None                       # index into STATES once something was heard
        self.heard = None                       # when
        self.battery = None                     # volts, None when it is not measured
        self.ranges = (None,) * 5               # metres from right to left, None for a sensor that does not work
        self.floor = (None,) * 3                # right, middle, left: is there a floor? None where no sensor is
        self.eyes = None                        # how long the line sensor's eyes took, us, from right to left
        autonomy.on_motors(t, 0.0, 0.0, False, 0.3)

    def receive(self, t):
        self.text = (self.text + self.port.read())[-4096:]
        *lines, self.text = self.text.split(b'\n')
        for line in lines:
            body, star, crc = line.partition(b'*')
            if not star or crc != b'%04X' % crc16(body):
                continue
            letter, _, *numbers = body.split(b',')
            v = [int(x) for x in numbers]
            if letter == b'S':
                self.state, self.heard, self.battery = v[0], t, v[5] / 1000 or None
                self.autonomy.on_motors(t, v[1] / 1000, v[2] / 1000, v[0] == AUTONOMOUS, v[4] / 1000)
            elif letter == b'G':
                self.autonomy.on_gyro(t, v[0] / 1000)
            elif letter == b'D':
                self.ranges = tuple(None if mm < 0 else math.inf if mm == CLEAR else mm / 1000 for mm in v)
                seen = [self.ranges[i] for i in FITTED]
                if None not in seen:            # with one eye shut the autonomy hears nothing, and stops
                    self.autonomy.on_tof(t, seen)

            elif letter == b'F':
                self.floor = tuple(None if x < 0 else bool(x) for x in v)
                self.autonomy.on_floor(t, self.floor)
            elif letter == b'L':
                self.eyes = v
                self.autonomy.on_eyes(t, v)

    def send(self, command):
        left, right = (round(1000 * min(max(x, -1), 1)) for x in (command.left, command.right))
        body = b'P,%d,%d,%d' % (self.sequence, left, right)
        self.sequence = (self.sequence + 1) % 65536
        self.port.write(b'%s*%04X\n' % (body, crc16(body)))


class _Printer:
    """Stands in for the autonomy on the bench."""
    shown = None
    turn_rate, next_print = 0.0, 0.0

    def on_gyro(self, t, yaw_rate):
        self.turn_rate = yaw_rate

    def on_tof(self, t, ranges):
        pass

    def on_floor(self, t, floor):
        pass

    def on_eyes(self, t, took):
        pass

    def on_motors(self, t, left, right, engaged, limit):
        now = left, right, engaged, limit
        if now != self.shown:
            print(f'{t:7.2f} s  left {left:6.3f}  right {right:6.3f}  limit {limit:.1f}  '
                  + ('the Pi drives' if engaged else 'the Pi does not drive'), flush=True)
            self.shown = now


def main():
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument('port')
    p.add_argument('--left', type=float, default=0.0, help='-1..1')
    p.add_argument('--right', type=float, default=0.0, help='-1..1')
    p.add_argument('--sensors', action='store_true', help='print distances and the line sensor (right to left), turn rate and battery')
    a = p.parse_args()
    began = time.monotonic()
    printer = _Printer()
    link = Stm32(SerialPort(a.port), printer, 0.0)
    shown = None
    while True:
        link.receive(time.monotonic() - began)
        if link.state != shown:
            shown = link.state
            print(STATES[shown], flush=True)
        link.send(TrackCommand(a.left, a.right))
        if a.sensors and link.heard is not None and link.heard >= printer.next_print:
            printer.next_print = link.heard + 0.5
            print('  '.join('  ?  ' if r is None else 'clear' if r == math.inf else f'{r:5.2f}' for r in link.ranges)
                  + f'  m   turning {math.degrees(printer.turn_rate):7.1f} deg/s'
                  + (f'   battery {link.battery:.1f} V' if link.battery else '')
                  + ('   line ' + ' '.join(f'{x:4d}' for x in link.eyes) if link.eyes else ''), flush=True)
        time.sleep(0.02)


if __name__ == '__main__':
    try:
        main()
    except KeyboardInterrupt:
        pass
