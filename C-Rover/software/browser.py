"""The control panel in a real browser, with the virtual car behind it.

    NODE_PATH=/path/to/node_modules CHROME=/path/to/chrome python3 browser.py flat|house|3d|line|lane [folder for screenshots]

`flat` is the panel in one room with the map from above, `house` what it does in a flat (places, tours, recorded
drives, measures), `3d` the view into the room, `line` and `lane` what it does with tape on the floor. Needs node and playwright-core. browser.js does the clicking."""
import os
import subprocess
import sys
import tempfile
import time
from pathlib import Path

from panel.access import set_password

PASSWORD = 'deneme parolası'

if __name__ == '__main__':
    if sys.argv[1:2] not in (['flat'], ['house'], ['3d'], ['line'], ['lane']):
        sys.exit(__doc__)
    with tempfile.TemporaryDirectory() as folder:
        file = Path(folder) / 'panel.json'
        set_password(PASSWORD, file)
        car = subprocess.Popen([sys.executable, 'virtual.py', '--password', '--port', '8291', '--remote-port', '8292',
                                *(['--house', '3', '--attendant'] if sys.argv[1] == 'house' else []),
                                *({'line': ['--track', 'bends'], 'lane': ['--track', 'lane']}.get(sys.argv[1], []))],
                               env=dict(os.environ, ROVER_PASSWORD_FILE=str(file)), stdout=subprocess.PIPE, text=True)
        try:
            while 'Panel' not in car.stdout.readline():
                pass
            time.sleep(1)
            program = subprocess.run(['pgrep', '-P', str(car.pid), '-f', 'drive.py'], capture_output=True, text=True).stdout.split()[0]
            result = subprocess.run(['node', 'browser.js', PASSWORD, program, *sys.argv[1:]], stdin=subprocess.DEVNULL).returncode
        finally:
            car.terminate()
            car.wait()
    sys.exit(result)
