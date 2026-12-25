"""Runs the real firmware image in QEMU and talks to its serial ports: does it start, receive, drive the
timer and stop in time? The clock tree, the watchdog, the emergency stop pin and the PWM waveform are not
emulated; those have to be checked on the board. Nor are the I2C buses: to the firmware it looks as if every
transfer hangs, which must not disturb the driving.

    make emulate        (needs qemu-system-arm; QEMU=/path/to/it if it is not in the PATH)"""
import os
import re
import socket
import subprocess
import sys
import tempfile
import time

sys.path.insert(0, os.path.join(os.path.dirname(__file__), '..', 'tools'))
from send import controller, packet, status

MANUAL, AUTONOMOUS, NO_LINK = 1, 3, 6


class Rover:
    def __init__(self, image, folder):
        ends = [os.path.join(folder, n) for n in ('usart1', 'radio', 'pi', 'monitor')]
        serial = [x for e in ends[:3] for x in ('-serial', f'unix:{e},server=on,wait=off')]
        self.process = subprocess.Popen([os.environ.get('QEMU', 'qemu-system-arm'), '-M', 'netduinoplus2', '-kernel', image,
                                         '-display', 'none', *serial, '-monitor', f'unix:{ends[3]},server=on,wait=off'])
        time.sleep(1)
        self.radio, self.pi, self.monitor = (self.connect(e) for e in ends[1:])
        self.sequence, self.text, self.state = 0, b'', None
        self.log, self.pi_text = [], b''

    @staticmethod
    def connect(path):
        s = socket.socket(socket.AF_UNIX)
        s.connect(path)
        s.setblocking(False)
        return s

    def run(self, seconds, pi=None, raw=None, **sticks):
        """Sends for a while, 50 packets a second; sticks=None stays silent."""
        end = time.monotonic() + seconds
        while time.monotonic() < end:
            self.sequence += 1
            if raw is not None:
                self.radio.send(raw)
            elif sticks.get('throttle', 0) is not None:
                self.radio.send(controller(self.sequence, **sticks))
            if pi:
                self.pi.send(packet(f'P,{self.sequence & 0xFFFF},{pi[0]},{pi[1]}'))
            time.sleep(0.02)
            self.listen()
        return self.state

    def listen(self):
        try:
            self.pi_text += self.pi.recv(4096)
        except BlockingIOError:
            pass
        try:
            self.text += self.radio.recv(4096)
        except BlockingIOError:
            return
        *lines, self.text = self.text.split(b'\n')
        for line in lines:
            s = status(line)
            if s:
                self.state = s
                self.log.append((time.monotonic(), s))

    def compare_registers(self):
        """TIM3 CCR1..CCR4 as the timer sees them."""
        self.monitor.setblocking(True)
        self.monitor.settimeout(2)
        self.monitor.send(b'xp /4wx 0x40000434\n')
        time.sleep(0.1)
        words = re.findall(rb'0x([0-9a-f]{8})', self.monitor.recv(65536).split(b'40000434:')[-1])
        return [int(w, 16) for w in words[:4]]


def main():
    failed = 0

    def check(what, good, seen):
        nonlocal failed
        failed += not good
        print('ok  ' if good else 'FAIL', what, '' if good else seen)

    with tempfile.TemporaryDirectory() as folder:
        rover = Rover(sys.argv[1], folder)
        try:
            s = rover.run(1.2)
            check('starts, answers and unlocks', s and s['state'] == MANUAL, s)
            s = rover.run(1, throttle=1000, speed=2)
            check('drives forwards', s['left'] == s['right'] == 1000, s)
            check('forward channels on, reverse channels off', rover.compare_registers() == [4200, 0, 4200, 0], rover.compare_registers())
            s = rover.run(1, throttle=-1000, speed=0)
            check('reverses at the slow setting', s['left'] == s['right'] == -300, s)
            check('reverse channels on, forward channels off', rover.compare_registers() == [0, 1260, 0, 1260], rover.compare_registers())

            rover.run(1, throttle=1000, speed=2)
            silent = time.monotonic()
            s = rover.run(1.2, throttle=None)
            stopped = next((t - silent for t, x in rover.log if t > silent and x['left'] == 0), None)
            check('silence stops it', s['state'] == NO_LINK and s['left'] == 0, s)
            check('within 300 + 150 ms (+ 100 ms between reports)', stopped is not None and stopped < 0.65, stopped)
            check('all channels off', rover.compare_registers() == [0, 0, 0, 0], rover.compare_registers())

            rover.run(1.2)
            rover.run(0.5, throttle=1000, speed=2)
            s = rover.run(0.8, raw=b'K,1,0,1000,0,0,2,0*0000\nx\xff\x00garbage' * 3)
            check('garbage is silence', s['state'] == NO_LINK and s['left'] == 0, s)

            rover.run(1.2, pi=(400, -200))
            rover.run(0.3, pi=(400, -200), mode=2, speed=2)
            s = rover.run(1, pi=(400, -200), mode=2, speed=2, auto=True)
            check('hands over to the Pi', s == dict(state=AUTONOMOUS, left=400, right=-200, pi=1, limit=1000, battery=0), s)
            check('says that no sensor answers', rover.pi_text.count(b',-1,-1,-1,-1,-1*') > 20 and b'\nG,' not in rover.pi_text,
                  rover.pi_text[-200:])
            check('Pi drives the timer', rover.compare_registers() == [1680, 0, 0, 840], rover.compare_registers())
            s = rover.run(1, mode=2, speed=2, auto=True)
            check('stops when the Pi goes quiet', s['state'] == MANUAL and s['left'] == s['right'] == 0, s)
        finally:
            rover.process.kill()
    sys.exit(bool(failed))


if __name__ == '__main__':
    main()
