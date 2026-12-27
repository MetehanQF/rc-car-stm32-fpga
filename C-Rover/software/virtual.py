"""A virtual car and the car's real program: python3 virtual.py, then open the two addresses it prints.

drive.py runs unchanged; the STM32's program, the LiDAR, the sensors and the camera at the other end of its serial
ports are models in a made-up room."""
import argparse
import os
import shlex
import signal
import subprocess
import sys
import tempfile
import time

os.environ.setdefault('OPENBLAS_NUM_THREADS', '1')
from sim.virtual import VirtualCar, furnish, serve


def main():
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument('--port', type=int, default=8091, help='the control panel')
    p.add_argument('--remote-port', type=int, default=8092, help='the page with the controller and the true room')
    p.add_argument('--room', type=int, default=7)
    p.add_argument('--house', type=int, help='a whole flat with this number instead of a room; its map and the names of its rooms are there already')
    p.add_argument('--track', choices=('bends', 'corners', 'gaps', 'crossing', 'lane'), help='tape on the floor of a bare room: a line to follow, or a lane')
    p.add_argument('--people', type=int, default=0, help='so many people walk about in it')
    p.add_argument('--data', help='folder the map, drives and photos stay in; without it they are gone at the end')
    p.add_argument('--attendant', action='store_true',
                   help='somebody in the room flicks the autonomy switch again whenever it was dropped; for running unwatched')
    p.add_argument('--password', action='store_true', help='ask for the password in the panel, as on the car')
    a = p.parse_args()
    signal.signal(signal.SIGTERM, lambda *_: exit(0))
    with tempfile.TemporaryDirectory() as folder:
        data = a.data or f'{folder}/data'
        car = VirtualCar(folder, a.room if a.house is None else a.house, a.attendant, a.house is not None, a.people, a.track)
        if a.house is not None:
            furnish(car.body.world, car.body.start, car.places, data)
        serve(car, a.remote_port)
        command = [sys.executable, 'drive.py', '--stm32', f'{folder}/stm32', '--lidar', f'{folder}/lidar',
                   '--camera', shlex.join([sys.executable, '-m', 'sim.watch', f'{folder}/camera']),
                   '--port', str(a.port), '--data', data, '--name', 'Sanal araç', *([] if a.password else ['--no-password'])]
        print(f'Sanal oda ve kumanda: http://127.0.0.1:{a.remote_port}', flush=True)
        while True:
            program = subprocess.Popen(command, cwd=os.path.dirname(os.path.abspath(__file__)),
                                       env=dict(os.environ, ROVER_SETUP_FILE=f'{data}/measures.json'))
            try:
                if program.wait() == 1:         # it could not start and has said why
                    raise SystemExit(1)
            finally:
                program.terminate()
                program.wait()                  # it saves its map first
            time.sleep(2)                       # as deploy/rover.service does


if __name__ == '__main__':
    try:
        main()
    except KeyboardInterrupt:
        pass
