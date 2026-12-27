"""RPLIDAR C1 on a USB serial port (Slamtec's protocol, "standard" scan mode: 5000 measurements a second).

The head turns clockwise and counts its angle that way, from the triangle on its lid, which looks forwards on
the car. One LidarScan is handed on per revolution.

    python3 -m rover.lidar /dev/ttyUSB0        shows revolutions, and the nearest thing in each direction"""
import argparse
import math
import time

import numpy as np

from .interface import LidarScan
from .params import LIDAR_YAW
from .serialport import SerialPort

BAUD = 460800
RPM = 600
NEAREST, FARTHEST = 0.05, 12.0      # metres, data sheet
SILENCE = 1.0                       # seconds without a revolution: start it again (spinning up takes a while too)
SPIN_UP = 5.0

STOP, RESET, SCAN, INFO, HEALTH, SPEED = b'\xA5\x25', b'\xA5\x40', b'\xA5\x20', b'\xA5\x50', b'\xA5\x52', 0xA8
INFO_ANSWER, HEALTH_ANSWER, SCAN_ANSWER = b'\xA5\x5A\x14\0\0\0\x04', b'\xA5\x5A\x03\0\0\0\x06', b'\xA5\x5A\x05\0\0\x40\x81'


def with_payload(command, payload):
    body = bytes([0xA5, command, len(payload)]) + payload
    check = 0
    for byte in body:
        check ^= byte
    return body + bytes([check])


class Rplidar:
    """`port` has read(), which returns at once with what is there, and write(data). Call receive() often; it never
    waits, and starts the LiDAR again whenever it falls silent."""
    def __init__(self, port, on_scan):
        self.port, self.on_scan = port, on_scan
        self.state = 'starting'                 # starting, turning, broken (it reports a fault itself)
        self.model = None                       # (model, firmware, hardware)
        self.revolutions = 0
        self.restarts = -1
        self._step, self._next, self._data, self._deadline = 0, -math.inf, b'', math.inf

    # -------------------------------------------------------------- starting it
    def _restart(self, t):
        self.restarts += 1
        self.state = 'starting'
        self._step, self._next, self._deadline = 0, t, math.inf
        self._forget()

    def _forget(self):
        self._data = b''
        self._angles, self._ranges = [], []
        self._previous = None                   # angle of the last measurement, degrees
        self._whole = False                     # a revolution counts only when its beginning was seen
        self._began = None

    def _start(self, t):
        """One step after the other, each after the pause the protocol asks for."""
        if t < self._next:
            return
        self._step += 1
        if self._step == 1:
            self.port.write(STOP)
            self._next = t + 0.1
        elif self._step == 2:                   # whatever was still under way has arrived: drop it
            self.port.read()
            self._data = b''
            self.port.write(INFO)
            self._next = t + 0.1
        elif self._step == 3:
            self.port.write(HEALTH)
            self._next = t + 0.1
        elif self._step == 4:
            info, health = self._answer(INFO_ANSWER, 20), self._answer(HEALTH_ANSWER, 3)
            if info is None or health is None:  # not there yet, or not a LiDAR
                self._restart_later(t)
            elif health[0] == 2:
                self.state = 'broken'
                self.port.write(RESET)
                self._restart_later(t)
                self.state = 'broken'
            else:
                self.model = info[0], f'{info[2]}.{info[1]:02d}', info[3]
                self._data = b''
                self.port.write(with_payload(SPEED, RPM.to_bytes(2, 'little')))
                self._next = t + 0.02
        elif self._step == 5:
            self.port.write(SCAN)
            self._deadline = t + SPIN_UP
            self.state = 'waiting'

    def _restart_later(self, t):
        self._restart(t)
        self._next = t + 1.0

    def _answer(self, descriptor, length):
        at = self._data.find(descriptor)
        body = self._data[at + 7:at + 7 + length]
        return body if at >= 0 and len(body) == length else None

    # ------------------------------------------------------------ measurements
    def receive(self, t):
        if self.restarts < 0 or t > self._deadline:
            self._restart(t)
        if self.state in ('starting', 'broken'):
            self._data = (self._data + self.port.read())[-4096:]
            self._start(t)
            return
        self._data += self.port.read()
        if self.state == 'waiting':
            at = self._data.find(SCAN_ANSWER)
            if at < 0:
                self._data = self._data[-4096:]
                return
            self._data = self._data[at + 7:]
            self.state = 'turning'
        self._measurements(t)

    def _measurements(self, t):
        data, at, end = self._data, 0, len(self._data) - 4
        while at < end:
            first, low, high = data[at], data[at + 1], data[at + 2]
            angle = (high << 7 | low >> 1) / 64
            begins = first & 1
            step = 0.0 if self._previous is None or begins else angle - self._previous
            if step < -340:                     # past 0: the measurement marked as the first one was lost
                step, wrapped = step + 360, True
            else:
                wrapped = begins
            # Two check bits, and an angle that moves on: a lost byte puts everything after it out of place, and
            # moving along byte by byte until it all fits again finds the way back.
            if begins == first >> 1 & 1 or not low & 1 or angle >= 360 or not -3 < step < 20 \
                    or begins and 10 < angle < 350:
                at += 1
                self._misfits += 1
                if self._misfits > 25:
                    self._previous = None
                continue
            self._misfits = 0
            if wrapped:
                # what is still in the buffer came after this measurement; 200 us each
                self._revolution(t - (len(data) - at) / 5 * 0.0002)
            self._previous = angle
            self._angles.append(angle)
            self._ranges.append((data[at + 4] << 8 | data[at + 3]) / 4000)
            at += 5
        self._data = data[at:]
        if len(self._angles) > 5000:            # never a beginning: this is not a scan
            self._deadline = t

    _misfits = 0

    def _revolution(self, t):
        angles, ranges, whole, began = self._angles, self._ranges, self._whole, self._began
        self._angles, self._ranges, self._whole, self._began = [], [], True, t
        if not whole or len(angles) < 100 or not 0.05 < t - began < 0.3:
            return
        n = len(angles)
        ranges = np.array(ranges)
        ranges[(ranges < NEAREST) | (ranges > FARTHEST)] = np.nan       # 0 stands for no answer
        self.revolutions += 1
        self._deadline = t + SILENCE
        self.on_scan(LidarScan(t, LIDAR_YAW - np.radians(angles), ranges, (np.arange(n) - n) * (t - began) / n))


def main():
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument('port')
    a = p.parse_args()
    shown = [0.0, 0]

    def show(scan):
        shown[1] += 1
        if scan.t - shown[0] < 0.5:
            return
        sides = []
        for name, middle in (('front', 0), ('left', 90), ('back', 180), ('right', -90)):
            off = np.abs((np.degrees(scan.angles) - middle + 180) % 360 - 180)
            near = scan.ranges[(off < 20) & np.isfinite(scan.ranges)]
            sides.append(f'{name} {near.min():5.2f} m' if len(near) else f'{name}   --   ')
        print(f'{shown[1] / (scan.t - shown[0]):4.1f} turns/s  {np.isfinite(scan.ranges).sum():4} of {len(scan.ranges)} beams   '
              + '   '.join(sides), flush=True)
        shown[:] = scan.t, 0

    lidar = Rplidar(SerialPort(a.port, BAUD), show)
    state = None
    while True:
        lidar.receive(time.monotonic())
        if lidar.state != state:
            state = lidar.state
            print(state, 'model %s, firmware %s, hardware %s' % lidar.model if lidar.model else '', flush=True)
        time.sleep(0.01)


if __name__ == '__main__':
    try:
        main()
    except KeyboardInterrupt:
        pass
