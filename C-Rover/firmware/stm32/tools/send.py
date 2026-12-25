"""Drives the board from a PC or a Raspberry Pi over a 3.3 V USB-serial adapter on the radio port, in place
of the handheld controller. For the first tests on the bench, wheels off the ground.

    python3 tools/send.py /dev/ttyUSB0 --throttle 300 --seconds 3
    python3 tools/send.py /dev/ttyUSB0 --throttle 300 --seconds 3 --drop      # stop sending while driving
    python3 tools/send.py /dev/ttyUSB0 --auto --seconds 10                    # let the Raspberry Pi drive

It lets the sticks rest for a second, drives, lets go again, and prints what the rover reports."""
import argparse
import os
import termios
import time
import tty

STATES = ['BEKLİYOR', 'MANUEL', 'YARDIMLI', 'OTONOM', 'TELEFON', 'DURDU', 'BAĞLANTI YOK', 'ACİL STOP']


def crc16(data):
    crc = 0xFFFF
    for byte in data:
        crc ^= byte << 8
        for _ in range(8):
            crc = (crc << 1 ^ 0x1021 if crc & 0x8000 else crc << 1) & 0xFFFF
    return crc


def packet(body):
    data = body.encode()
    return data + b'*%04X\n' % crc16(data)


def controller(sequence, throttle=0, steering=0, speed=0, mode=0, auto=False, stop=False):
    switches = speed | mode << 3 | auto << 6 | stop << 7
    return packet(f'K,{sequence & 0xFFFF},0,{throttle},{steering},0,{switches},0')


def status(line):
    """{state, left, right, pi, limit, battery} from an S line, or None."""
    body, star, crc = line.strip().partition(b'*')
    if not star or not body.startswith(b'S,') or crc != b'%04X' % crc16(body):
        return None
    return dict(zip(('state', 'left', 'right', 'pi', 'limit', 'battery'), map(int, body.split(b',')[2:])))


def main():
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument('port')
    p.add_argument('--throttle', type=int, default=0, help='-1000..1000')
    p.add_argument('--steering', type=int, default=0, help='-1000..1000, right is positive')
    p.add_argument('--speed', type=int, default=0, choices=(0, 1, 2), help='0 slow (30%%), 1 medium, 2 fast')
    p.add_argument('--seconds', type=float, default=2)
    p.add_argument('--drop', action='store_true', help='go silent instead of letting go of the sticks')
    p.add_argument('--auto', action='store_true', help='mode AUTO and the autonomy switch on, sticks in the middle')
    a = p.parse_args()

    port = os.open(a.port, os.O_RDWR | os.O_NOCTTY | os.O_NONBLOCK)
    tty.setraw(port)
    settings = termios.tcgetattr(port)
    settings[4] = settings[5] = termios.B115200
    termios.tcsetattr(port, termios.TCSANOW, settings)

    began, sequence, received, shown = time.monotonic(), 0, b'', None
    while (t := time.monotonic() - began) < a.seconds + 2.5:
        driving = 1 <= t < 1 + a.seconds
        if not (a.drop and t >= 1 + a.seconds):
            handed = a.auto and driving
            os.write(port, controller(sequence, a.throttle * driving, a.steering * driving, a.speed, 2 * handed, handed))
            sequence += 1
        try:
            received += os.read(port, 1000)
        except BlockingIOError:
            pass
        *lines, received = received.split(b'\n')
        for line in lines:
            s = status(line)
            now = s and (s['state'], s['left'], s['right'])
            if s and now != shown:
                battery = f"  battery {s['battery'] / 1000:.1f} V" if s['battery'] else ''
                print(f"{t:5.2f} s  {STATES[s['state']]:13} left {s['left']:5}  right {s['right']:5}{battery}")
                shown = now
        time.sleep(0.02)
    if shown is None:
        print('Karttan hiç yanıt gelmedi: kabloyu (TX-RX çapraz, ortak GND) ve portu kontrol et.')


if __name__ == '__main__':
    main()
