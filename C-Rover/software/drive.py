"""The program on the car: autonomy, camera and control panel.

    python3 drive.py --stm32 /dev/ttyAMA0 --lidar /dev/ttyUSB0

The panel needs a password first (python3 -m panel.access). Without the car: python3 virtual.py"""
import argparse
import json
import os
import shlex
import signal
import sys
import threading
import time
from pathlib import Path

os.environ.setdefault('OPENBLAS_NUM_THREADS', '1')
os.environ.setdefault('ROVER_SETUP_FILE', str(Path.home() / '.config/rover/measures.json'))        # read by rover/params.py
from panel.access import FILE, Access
from panel.notes import Notes
from panel.recorder import Recorder
from panel.server import serve
from rover import camera, lidar
from rover.album import Album
from rover.bell import Bell, Watch
from rover.car import Car
from rover.home import Home
from rover.pi import Health
from rover.serialport import SerialPort
from rover.store import FOLDER, Keeper

PERIOD = 0.02
SESSIONS = 'ROVER_SESSIONS'           # hands those logged in on to the program started in its own place


def main():
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument('--stm32', default='/dev/ttyAMA0')
    p.add_argument('--lidar', default='/dev/ttyUSB0')
    p.add_argument('--camera', default=shlex.join(camera.RPICAM), help='program that writes JPEG pictures; "" for none')
    p.add_argument('--host', default='127.0.0.1', help='address the panel listens on (default: this computer only)')
    p.add_argument('--port', type=int, default=8091)
    p.add_argument('--no-password', action='store_true', help='anybody who reaches the panel may use it; for trying things out')
    p.add_argument('--data', default=str(FOLDER), help='folder for the map of the house, drives and photos; "" to keep nothing')
    p.add_argument('--name', default='', help='shown in the panel beside the title')
    a = p.parse_args()
    try:
        access = None if a.no_password else Access(sessions=json.loads(os.environ.pop(SESSIONS, '{}')))
    except FileNotFoundError:
        raise SystemExit(f'Panelin parolası yok ({FILE}). Önce: python3 -m panel.access')

    eye = camera.Camera(shlex.split(a.camera)) if a.camera else None
    data = Path(a.data) if a.data else None
    kept = dict(keeper=Keeper(data / 'map.npz'), home=Home(data / 'home.json'), album=Album(data / 'photos', eye) if eye else None) if data else {}
    car = Car(lambda: SerialPort(a.stm32), lambda: SerialPort(a.lidar, lidar.BAUD), **kept)
    recorder = Recorder(car, data / 'drives') if data else None
    bell = Bell(data / 'phones.json') if data else None
    watch = Watch(car, bell) if bell else None
    again = threading.Event()

    def measure(values):
        """Everything is worked out from the measures at the start, so the program starts again with the new ones."""
        file = Path(os.environ['ROVER_SETUP_FILE'])
        file.parent.mkdir(parents=True, exist_ok=True)
        file.with_suffix('.new').write_text(json.dumps(values))
        os.replace(file.with_suffix('.new'), file)
        threading.Timer(0.5, again.set).start()                     # the answer goes out first
    serve(car, eye, access, a.host, a.port, a.name, recorder=recorder, album=kept.get('album'), bell=bell, health=Health(data or Path('/')), measure=measure,
          notes=Notes(data / 'notlar.json') if data else None)
    print(f'Panel: http://{a.host}:{a.port}', flush=True)
    signal.signal(signal.SIGTERM, lambda *_: exit(0))

    began = due = time.monotonic()
    told = 0
    try:
        while not again.is_set():
            car.step(time.monotonic() - began)
            if watch:
                watch.look(car.t)
            for number, _, what, value in list(car.events):
                if number > told:
                    told = number
                    print(f'{time.strftime("%H:%M:%S")} {what}: {value or "yok"}', flush=True)
            due = max(due + PERIOD, time.monotonic() - PERIOD)      # after a long step, do not rush through the missed ones
            time.sleep(max(0, due - time.monotonic()))
    finally:
        car.save(now=True)                                          # switched off in the proper way
        if recorder:
            recorder.close()
    if eye:
        eye.close()
    if access:
        os.environ[SESSIONS] = json.dumps(access.sessions)
    os.execv(sys.executable, [sys.executable, *sys.argv])


if __name__ == '__main__':
    try:
        main()
    except KeyboardInterrupt:
        pass
