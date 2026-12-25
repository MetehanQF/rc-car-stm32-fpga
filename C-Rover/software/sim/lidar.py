"""A stand-in for the RPLIDAR C1 at the other end of the serial line: speaks its protocol, tells what sim/sensors.py saw."""
import math

import numpy as np

from rover.lidar import HEALTH_ANSWER, INFO_ANSWER, SCAN_ANSWER, with_payload


class FakeRplidar:
    """The port that rover.lidar.Rplidar talks to: read() and write(). turn(scan) is one revolution."""
    def __init__(self):
        self.outgoing = b''
        self.scanning = self.unplugged = False
        self.fault = False
        self.rpm = 0
        self.asked = []

    def read(self):
        if self.unplugged:
            raise OSError('unplugged')
        data, self.outgoing = self.outgoing, b''
        return data

    def write(self, data):
        if self.unplugged:
            raise OSError('unplugged')
        self.asked.append(data)
        command = data[1]
        if data[2:] and data != with_payload(command, data[3:-1]):
            return                                          # wrong checksum: the real one ignores it too
        if command in (0x25, 0x40):
            self.scanning = False
        elif command == 0x50:
            self.outgoing += INFO_ANSWER + bytes([0x41, 0x01, 0x01, 0x12]) + bytes(range(16))
        elif command == 0x52:
            self.outgoing += HEALTH_ANSWER + bytes([2 if self.fault else 0, 0, 0])
        elif command == 0xA8:
            self.rpm = data[3] | data[4] << 8
        elif command == 0x20 and not self.fault:
            self.scanning = True
            self.outgoing += SCAN_ANSWER

    @staticmethod
    def encode(scan):
        angle = np.round(np.degrees(-scan.angles) % 360 * 64).astype(int) % (360 * 64)
        far = np.where(np.isfinite(scan.ranges), np.round(np.nan_to_num(scan.ranges) * 4000), 0).astype(int)
        first = np.zeros(len(angle), int)
        first[0] = 1
        quality = np.where(far > 0, 47, 0)
        nodes = np.stack([quality << 2 | (1 - first) << 1 | first, (angle << 1 | 1) & 255, angle >> 7, far & 255, far >> 8], -1)
        return nodes.astype(np.uint8).tobytes()

    def turn(self, scan):
        """The measurements come in a steady stream, so the first one of the next revolution is right behind."""
        if not (self.scanning and self.rpm):
            self._under_way = False
            return
        data = self.encode(scan)
        self.outgoing += data[5 * self._under_way:] + data[:5]
        self._under_way = True

    _under_way = False


def true_ranges(n=500, shape=lambda a: 2 + np.sin(3 * a)):
    """Angles and distances of a made-up room, in the order the head sees them."""
    a = -np.arange(n) * 2 * math.pi / n
    return a, shape(a)
