"""How the Raspberry Pi itself is: heat, supply voltage, room on its disk. Asked now and then beside the main loop, which
must not wait for another program."""
import shutil
import subprocess
import threading
import time
from pathlib import Path

EVERY = 10.0
HEAT = Path('/sys/class/thermal/thermal_zone0/temp')


class Health:
    def __init__(self, folder):
        self.folder = Path(folder)
        self.now = {}
        threading.Thread(target=self._run, daemon=True).start()

    def _run(self):
        while True:
            self.now = self.look()
            time.sleep(EVERY)

    def look(self):
        out = {}
        try:
            out['heat'] = round(int(HEAT.read_text()) / 1000)
        except (OSError, ValueError):
            pass
        try:                                    # bit 0: too little voltage now, bit 16: since it was switched on
            said = subprocess.run(['vcgencmd', 'get_throttled'], capture_output=True, text=True, timeout=5).stdout
            bits = int(said.split('=')[1], 16)
            out['weak'], out['was_weak'] = bool(bits & 1), bool(bits & 1 << 16)
        except (OSError, ValueError, IndexError, subprocess.SubprocessError):
            pass
        try:
            there = next(p for p in (self.folder, *self.folder.parents) if p.exists())
            out['room'] = round(shutil.disk_usage(there).free / 1e9, 1)
        except (OSError, StopIteration):
            pass
        return out
