"""The autonomy driving through the STM32's real driving logic, and everything that can come between them."""
import os
import threading
import time
import tty
import unittest

os.environ.setdefault('OPENBLAS_NUM_THREADS', '1')
import numpy as np

from rover.interface import TrackCommand
from rover.params import V_MAX
from rover.stm32 import AUTONOMOUS, SerialPort, Stm32, crc16
from sim.simulation import DT, Simulation
from sim.stm32 import Board
from sim.world import World, box

WAITING, MANUAL, STOPPED, EMERGENCY = 0, 1, 5, 7


class Listener:
    def __init__(self):
        self.heard = []

    def on_motors(self, *report):
        self.heard.append(report)


class Line(unittest.TestCase):
    def setUp(self):
        self.board, self.ear = Board(), Listener()
        self.link = Stm32(self.board, self.ear, 0.0)

    def run_board(self, ms, command=None):
        for _ in range(ms // 20):
            if command:
                self.link.send(command)
            self.board.run(20)
            self.link.receive(self.board.sequence * DT)

    def hand_over(self, command):
        self.run_board(1000, TrackCommand())
        self.board.controller['auto'] = True
        self.run_board(1000, command)

    def test_not_driving_until_told(self):
        self.assertEqual(self.ear.heard, [(0.0, 0.0, 0.0, False, 0.3)])

    def test_wheels_get_what_was_asked(self):
        self.hand_over(TrackCommand(0.4567, -0.25))
        self.assertEqual((self.board.state, self.board.wheels), (AUTONOMOUS, (0.457, -0.25)))
        self.assertEqual(self.ear.heard[-1][1:], (0.457, -0.25, True, 1.0))

    def test_too_much_is_full_speed(self):
        self.hand_over(TrackCommand(1.7, -9))
        self.assertEqual(self.board.wheels, (1.0, -1.0))

    def test_nonsense_is_not_sent(self):
        self.hand_over(TrackCommand(0.5, 0.5))
        with self.assertRaises(ValueError):
            self.link.send(TrackCommand(float('nan'), 0.5))
        self.assertEqual(self.board.incoming, b'')

    def test_speed_switch_is_reported(self):
        for level, limit in enumerate((0.3, 0.6, 1.0)):
            self.board.controller['speed'] = level
            self.run_board(200)
            self.assertEqual(self.ear.heard[-1][4], limit)

    def test_numbering_past_65535(self):
        self.hand_over(TrackCommand(0.5, 0.5))
        self.link.sequence = 0                              # the STM32 must not see it jump back
        self.run_board(200, TrackCommand(0.5, 0.5))
        self.assertEqual(self.board.wheels, (0.5, 0.5))
        self.setUp()
        self.link.sequence = 65436                          # wraps in the middle of driving
        self.hand_over(TrackCommand(0.5, 0.5))
        self.run_board(1000, TrackCommand(0.5, 0.5))
        self.assertLess(self.link.sequence, 100)
        self.assertEqual((self.board.state, self.board.wheels), (AUTONOMOUS, (0.5, 0.5)))

    def test_damaged_reports_are_dropped(self):
        def line(body):
            return b'%s*%04X\n' % (body, crc16(body))
        good = line(b'S,5,3,100,-200,1,600')
        for bad in (good.replace(b'100', b'900'), good[:-6] + b'\n', b'\n', b'*\n', b'S\n', line(b'X,5,3,100,-200,1,600'),
                    bytes(range(256)) * 40 + b'\n'):
            self.board.outgoing = bad
            self.link.receive(1.0)
            self.assertEqual(len(self.ear.heard), 1, bad[:30])
        for byte in good:                                   # arrives in pieces
            self.board.outgoing = bytes([byte])
            self.link.receive(1.0)
        self.assertEqual(self.ear.heard[1:], [(1.0, 0.1, -0.2, True, 0.6)])


class RealPort(unittest.TestCase):
    def test_through_a_real_terminal_in_real_time(self):
        """The same bytes through the operating system's serial layer; only the cable is missing."""
        ours, theirs = os.openpty()
        tty.setraw(ours)
        os.set_blocking(ours, False)
        port, board, ear, over = SerialPort(os.ttyname(theirs)), Board(), Listener(), threading.Event()

        def run_board():
            due = time.monotonic()
            while not over.is_set():
                try:
                    board.write(os.read(ours, 4096))
                except BlockingIOError:
                    pass
                board.run(20)
                os.write(ours, board.read())
                due += 0.02
                time.sleep(max(0, due - time.monotonic()))
        thread = threading.Thread(target=run_board)
        thread.start()
        try:
            link = Stm32(port, ear, 0.0)
            for n in range(120):
                if n == 60:
                    board.controller['auto'] = True
                link.send(TrackCommand(0.5, -0.5))
                link.receive(n * DT)
                time.sleep(DT)
            self.assertEqual(ear.heard[-1][1:], (0.5, -0.5, True, 1.0))
            time.sleep(0.6)                                 # this program hangs
            link.receive(3.0)
            self.assertEqual(ear.heard[-1][1:4], (0.0, 0.0, False))
        finally:
            over.set()
            thread.join()
            port.close()
            os.close(ours)
            os.close(theirs)


class Driving(unittest.TestCase):
    def setUp(self):
        self.sim = Simulation(World(7, 3), (0.8, 1.5, 0.0), 2, stm32=True)
        self.board, self.autonomy = self.sim.board, self.sim.autonomy

    def drive(self, seconds, each=lambda: None):
        for _ in range(round(seconds / DT)):
            each()
            self.sim.step()

    def under_way(self):
        self.sim.set_goal(6, 1.5)
        self.drive(5)
        self.assertGreater(self.sim.vehicle.wheels.min(), 0.15)

    def assert_still(self, seconds=2):
        x = self.sim.vehicle.pose.copy()
        self.drive(seconds)
        self.assertLess(np.hypot(*(self.sim.vehicle.pose - x)[:2]), 0.01)

    def flick(self):
        self.board.controller['auto'] = False
        self.drive(0.7)
        self.board.controller['auto'] = True

    def assert_arrives(self):
        self.assertEqual((self.sim.run(self.sim.t + 90), self.sim.vehicle.collisions), ('arrived', 0))
        self.assertLess(np.hypot(*(self.sim.vehicle.pose[:2] - (6, 1.5))), 0.25)

    def test_goes_round_a_box(self):
        self.sim.world.add(box(3, 1.5, 0.2, 0.3), low=True)
        self.sim.set_goal(6, 1.5)
        self.assert_arrives()

    def test_slow_setting_is_planned_with_not_cut(self):
        self.sim.world.add(box(3, 1.5, 0.2, 0.3), low=True)
        self.board.controller['speed'] = 0
        asked, planned = [], []
        send = self.sim.link.send
        self.sim.link.send = lambda c: (asked.append(max(abs(c.left), abs(c.right))), planned.append(self.autonomy._cmd[0]), send(c))
        self.sim.set_goal(6, 1.5)
        self.assert_arrives()
        self.assertLessEqual(max(asked), 0.3 + 1e-9)
        self.assertGreater(max(asked), 0.25)
        self.assertLess(max(planned), 0.3 * V_MAX)

    def test_waits_for_the_switch(self):
        self.sim.set_goal(6, 1.5)
        self.board.controller['auto'] = False
        self.drive(1)
        for _ in range(500):
            self.board.controller['auto'] = False
            self.sim.step()
        self.assertEqual(self.board.state, MANUAL)
        self.assertLess(np.hypot(*(self.sim.vehicle.pose[:2] - (0.8, 1.5))), 0.01)
        self.assertEqual(self.autonomy.state, 'driving')    # still wants to, and has not called itself stuck
        self.board.controller['auto'] = True
        self.assert_arrives()

    def test_sticks_take_over_and_give_back(self):
        self.under_way()
        self.board.controller.update(throttle=700, steering=600)
        self.drive(3)
        self.assertEqual(self.board.state, MANUAL)
        self.assertAlmostEqual(self.autonomy._v, self.sim.vehicle.wheels.mean(), delta=0.05)     # knows it is being driven
        self.board.controller.update(throttle=0, steering=0)
        self.drive(1)
        self.assertLess(self.sim.error()[0], 0.05)          # it kept track while being driven
        self.assert_still()
        self.assertEqual(self.autonomy.state, 'driving')
        self.flick()
        self.assert_arrives()

    def test_stop_and_emergency_stop(self):
        for press, release, state in ((lambda: self.board.controller.update(stop=True), lambda: self.board.controller.update(stop=False), STOPPED),
                                      (lambda: setattr(self.board, 'emergency', True), lambda: setattr(self.board, 'emergency', False), EMERGENCY)):
            self.setUp()
            self.under_way()
            press()
            self.drive(0.8)
            self.assertEqual(self.board.state, state)
            self.assert_still()
            release()
            self.drive(1)
            self.assert_still()
            self.flick()
            self.assert_arrives()

    def test_controller_switched_off(self):
        self.under_way()
        held, self.board.controller = self.board.controller, None
        self.drive(1.2)
        self.assert_still()
        self.board.controller = held
        self.assert_still(45)                               # longer than it takes to call itself stuck
        self.flick()
        self.assert_arrives()

    def test_pi_program_hangs(self):
        self.under_way()
        send, self.sim.link.send = self.sim.link.send, lambda command: None
        self.drive(1.2)
        self.assert_still()
        self.sim.link.send = send
        self.drive(1)
        self.assert_still()                                 # nor does it set off when the program is back
        self.flick()
        self.assert_arrives()

    def test_either_wire_breaks(self):
        for wire in ('pi_to_board', 'board_to_pi'):
            self.setUp()
            self.under_way()
            setattr(self.board, wire, False)
            self.drive(1.5)
            self.assert_still()
            setattr(self.board, wire, True)
            self.drive(1)
            self.flick()
            self.assert_arrives()

    def test_stm32_restarts(self):
        self.under_way()
        self.board.restart()
        self.board.controller['auto'] = True                # the switch is still on
        self.drive(1)
        self.assert_still()
        self.flick()
        self.assert_arrives()

    def test_a_sensor_dies(self):
        for name in ('on_gyro', 'on_tof', 'on_scan'):
            self.setUp()
            self.under_way()
            works = getattr(self.autonomy, name)
            x = self.sim.vehicle.pose[0]
            setattr(self.autonomy, name, lambda *a: None)
            self.drive(1.5)
            self.assertLess(self.sim.vehicle.pose[0] - x, 0.30, name)
            self.assert_still(10)                           # caution for unchecked floor alone gives up after 7 s
            setattr(self.autonomy, name, works)             # it is back: the switch was on all the time
            self.assert_arrives()


if __name__ == '__main__':
    unittest.main()
