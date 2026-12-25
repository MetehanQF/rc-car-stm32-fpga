"""The LiDAR driver against a stand-in that speaks the RPLIDAR's protocol."""
import os
import unittest

os.environ.setdefault('OPENBLAS_NUM_THREADS', '1')
import numpy as np

from rover.interface import LidarScan
from rover.lidar import SILENCE, Rplidar
from sim.lidar import FakeRplidar, true_ranges

TURN = 0.1


class Driver(unittest.TestCase):
    def setUp(self):
        self.device, self.scans, self.t = FakeRplidar(), [], 0.0
        self.lidar = Rplidar(self.device, self.scans.append)
        self.angles, self.ranges = true_ranges()

    def turn(self, times, pieces=10, damage=lambda data: data):
        """`times` revolutions; the driver looks `pieces` times during each."""
        n = len(self.angles)
        for _ in range(times):
            before = len(self.device.outgoing)
            if self.device.scanning and self.device.rpm:
                self.device.outgoing += self.device.encode(LidarScan(0, self.angles, self.ranges, None))
            data, self.device.outgoing = damage(self.device.outgoing[before:]), self.device.outgoing[:before]
            for k in range(pieces):
                self.t += TURN / pieces
                self.device.outgoing += data[len(data) * k // pieces:len(data) * (k + 1) // pieces]
                self.lidar.receive(self.t)

    def assert_true(self, scan):
        self.assertEqual(len(scan.ranges), len(self.ranges))
        np.testing.assert_allclose(np.cos(scan.angles - self.angles), 1, atol=1e-4)
        np.testing.assert_allclose(scan.ranges, self.ranges, atol=0.0002)

    def test_starts_and_measures(self):
        self.turn(20)
        self.assertEqual((self.lidar.state, self.lidar.model, self.device.rpm), ('turning', (0x41, '1.01', 0x12), 600))
        self.assertGreater(len(self.scans), 13)
        for scan in self.scans:
            self.assert_true(scan)

    def test_left_is_left(self):
        """The head counts clockwise, the car counterclockwise."""
        self.ranges = np.where(np.abs(self.angles + 3 * np.pi / 2) < 0.3, 1.0, 3.0)        # 270 deg clockwise
        self.turn(12)
        scan = self.scans[-1]
        near = scan.ranges < 2
        self.assertAlmostEqual(float(np.mean(np.sin(scan.angles[near]))), 1, delta=0.05)

    def test_time_of_each_beam(self):
        for pieces in (1, 7, 50):
            self.setUp()
            self.turn(30, pieces)
            scan = self.scans[-1]
            self.assertLess(abs(scan.t - (self.t - TURN)), 0.003 + TURN / pieces)
            self.assertAlmostEqual(scan.offsets[0], -TURN, delta=0.002)
            self.assertTrue(-0.001 < scan.offsets[-1] <= 0 and (np.diff(scan.offsets) > 0).all())

    def test_no_answer_and_out_of_reach(self):
        self.ranges[:5] = [0, 0.03, 12.5, 0.06, 11.9]
        self.turn(12)
        np.testing.assert_array_equal(np.isnan(self.scans[-1].ranges[:6]), [True, True, True, False, False, False])

    def test_lost_and_damaged_bytes(self):
        rng = np.random.default_rng(1)

        def damage(data):
            data = bytearray(data)
            for _ in range(3):
                if data:
                    at = rng.integers(len(data))
                    if rng.random() < 0.5:
                        del data[at]
                    else:
                        data[at] = rng.integers(256)
            return bytes(data)
        self.turn(10)
        self.scans.clear()
        self.turn(200, damage=damage)
        self.assertGreater(len(self.scans), 195)
        wrong = total = 0
        for scan in self.scans:
            true = np.interp(-scan.angles % (2 * np.pi), -self.angles, self.ranges)
            wrong += (np.abs(scan.ranges - true) > 0.05).sum()
            total += len(scan.ranges)
        self.assertLess(wrong / total, 0.006)               # one or two beams per damaged byte, never the rest of the turn
        self.assertGreater(total / len(self.scans), 485)
        self.assertEqual(self.lidar.restarts, 0)

    def test_falls_silent_and_comes_back(self):
        self.turn(12)
        self.device.scanning, count = False, len(self.scans)                # as after a dip in its supply
        self.turn(round(SILENCE / TURN) + 20)
        self.assertEqual(self.lidar.restarts, 1)
        self.assertGreater(len(self.scans), count + 3)
        self.assert_true(self.scans[-1])

    def test_switched_on_late(self):
        outgoing, self.device.write = self.device.write, lambda data: None  # does not answer yet
        self.turn(50)
        self.assertEqual((self.lidar.state, self.scans), ('starting', []))
        self.device.write = outgoing
        self.turn(30)
        self.assert_true(self.scans[-1])

    def test_already_turning(self):
        """The program was restarted, the LiDAR was not: old measurements are still coming in."""
        self.device.scanning, self.device.rpm = True, 600
        self.turn(25, pieces=3)
        self.assert_true(self.scans[-1])

    def test_reports_a_fault(self):
        self.device.fault = True
        self.turn(15)
        self.assertEqual((self.lidar.state, self.scans), ('broken', []))
        self.device.fault = False
        self.turn(35)
        self.assertEqual(self.lidar.state, 'turning')

    def test_something_else_on_the_line(self):
        rng = np.random.default_rng(2)
        self.device.write = lambda data: None
        for _ in range(300):
            self.device.outgoing = rng.integers(0, 256, 500, dtype=np.uint8).tobytes()
            self.t += 0.02
            self.lidar.receive(self.t)
        self.assertEqual(self.scans, [])


if __name__ == '__main__':
    unittest.main()
