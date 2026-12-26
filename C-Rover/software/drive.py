"""The program on the car: autonomy, camera and control panel.

    python3 drive.py --stm32 /dev/ttyAMA0 --lidar /dev/ttyUSB0

The panel needs a password first (python3 -m panel.access). Without the car: python3 virtual.py"""
import argparse
import os
import shlex
import signal
import time

os.environ.setdefault('OPENBLAS_NUM_THREADS', '1')
from panel.access import FILE, Access
from panel.server import serve
from rover import camera, lidar
from rover.car import Car
from rover.serialport import SerialPort
from rover.store import FILE as MAP
from rover.store import Keeper

PERIOD = 0.02


def main():
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument('--stm32', default='/dev/ttyAMA0')
    p.add_argument('--lidar', default='/dev/ttyUSB0')
    p.add_argument('--camera', default=shlex.join(camera.RPICAM), help='program that writes JPEG pictures; "" for none')
    p.add_argument('--host', default='127.0.0.1', help='address the panel listens on (default: this computer only)')
    p.add_argument('--port', type=int, default=8091)
    p.add_argument('--no-password', action='store_true', help='anybody who reaches the panel may use it; for trying things out')
    p.add_argument('--map', default=str(MAP), help='file the map of the house is kept in; "" to begin afresh at every start')
    p.add_argument('--name', default='', help='shown in the panel beside the title')
    a = p.parse_args()
    try:
        access = None if a.no_password else Access()
    except FileNotFoundError:
        raise SystemExit(f'Panelin parolası yok ({FILE}). Önce: python3 -m panel.access')

    car = Car(lambda: SerialPort(a.stm32), lambda: SerialPort(a.lidar, lidar.BAUD), Keeper(a.map) if a.map else None)
    eye = camera.Camera(shlex.split(a.camera)) if a.camera else None
    serve(car, eye, access, a.host, a.port, a.name)
    print(f'Panel: http://{a.host}:{a.port}', flush=True)
    signal.signal(signal.SIGTERM, lambda *_: exit(0))

    began = due = time.monotonic()
    told = 0
    try:
        while True:
            car.step(time.monotonic() - began)
            for number, _, what, value in list(car.events):
                if number > told:
                    told = number
                    print(f'{time.strftime("%H:%M:%S")} {what}: {value or "yok"}', flush=True)
            due = max(due + PERIOD, time.monotonic() - PERIOD)      # after a long step, do not rush through the missed ones
            time.sleep(max(0, due - time.monotonic()))
    finally:
        car.save(now=True)                                          # switched off in the proper way


if __name__ == '__main__':
    try:
        main()
    except KeyboardInterrupt:
        pass
