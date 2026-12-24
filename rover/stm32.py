"""The serial line to the STM32, which has the last word on who drives (C-Rover/docs/kumanda.md).

Each command goes out once and is never repeated here: if the autonomy stops calling send(), the Pi falls
silent and the STM32 stops the rover after 300 ms. What the STM32 reports goes to the autonomy, so it knows
whether it is really driving, how fast it may go, and what the wheels do while somebody else drives.

    python3 -m rover.stm32 /dev/ttyAMA0                            show the reports, ask for standstill
    python3 -m rover.stm32 /dev/ttyAMA0 --left 0.2 --right 0.2     ask for a speed, for the bench"""
import argparse
import os
import termios
import time
import tty

from .interface import TrackCommand

STATES = ('waiting', 'manual', 'assisted', 'autonomous', 'phone', 'stopped', 'no link', 'emergency stop')
AUTONOMOUS = 3


def crc16(data):                                # CRC-16/CCITT-FALSE
    crc = 0xFFFF
    for byte in data:
        crc ^= byte << 8
        for _ in range(8):
            crc = (crc << 1 ^ 0x1021 if crc & 0x8000 else crc << 1) & 0xFFFF
    return crc


class SerialPort:
    def __init__(self, path):
        self.fd = os.open(path, os.O_RDWR | os.O_NOCTTY | os.O_NONBLOCK)
        tty.setraw(self.fd)
        settings = termios.tcgetattr(self.fd)
        settings[4] = settings[5] = termios.B115200
        termios.tcsetattr(self.fd, termios.TCSAFLUSH, settings)

    def read(self):
        try:
            return os.read(self.fd, 4096)
        except BlockingIOError:
            return b''

    def write(self, data):
        try:
            os.write(self.fd, data)
        except BlockingIOError:                 # a lost line is made up for by the next one
            pass

    def close(self):
        os.close(self.fd)


class Stm32:
    """`port` has read(), which returns at once with what is there, and write(data)."""
    def __init__(self, port, autonomy, t):
        self.port, self.autonomy = port, autonomy
        self.sequence, self.text = 0, b''
        self.state = None                       # index into STATES once something was heard
        autonomy.on_motors(t, 0.0, 0.0, False, 0.3)

    def receive(self, t):
        self.text = (self.text + self.port.read())[-4096:]
        *lines, self.text = self.text.split(b'\n')
        for line in lines:
            body, star, crc = line.partition(b'*')
            if not star or not body.startswith(b'S,') or crc != b'%04X' % crc16(body):
                continue
            state, left, right, _, limit = (int(x) for x in body.split(b',')[2:])
            self.state = state
            self.autonomy.on_motors(t, left / 1000, right / 1000, state == AUTONOMOUS, limit / 1000)

    def send(self, command):
        left, right = (round(1000 * min(max(x, -1), 1)) for x in (command.left, command.right))
        body = b'P,%d,%d,%d' % (self.sequence, left, right)
        self.sequence = (self.sequence + 1) % 65536
        self.port.write(b'%s*%04X\n' % (body, crc16(body)))


class _Printer:
    """Stands in for the autonomy on the bench."""
    shown = None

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
    a = p.parse_args()
    began = time.monotonic()
    link = Stm32(SerialPort(a.port), _Printer(), 0.0)
    shown = None
    while True:
        link.receive(time.monotonic() - began)
        if link.state != shown:
            shown = link.state
            print(STATES[shown], flush=True)
        link.send(TrackCommand(a.left, a.right))
        time.sleep(0.02)


if __name__ == '__main__':
    try:
        main()
    except KeyboardInterrupt:
        pass
