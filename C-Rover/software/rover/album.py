"""Photos the car took, kept on its own disk: one JPEG and one small JSON file each. Only the newest stay."""
import json
import threading
import time
from pathlib import Path

MOST = 200


class Album:
    def __init__(self, folder, camera):
        self.folder, self.camera = Path(folder), camera
        self.version = 0
        self._lock = threading.Lock()

    def shoot(self, label='', then=lambda good: None):
        """Takes a picture from now on, not one from before; the camera may have to be switched on first. Returns at once."""
        threading.Thread(target=self._shoot, args=(str(label)[:40], then), daemon=True).start()

    def _shoot(self, label, then):
        good = False
        try:
            with self._lock:
                got = self.camera and self._picture()
                if got:
                    self.folder.mkdir(parents=True, exist_ok=True)
                    name = str(int(time.time() * 1000))
                    (self.folder / f'{name}.json').write_text(json.dumps(dict(id=name, when=time.time(), label=label), ensure_ascii=False))
                    (self.folder / f'{name}.jpg').write_bytes(got[1])
                    for old in self.list()[MOST:]:
                        self.remove(old['id'])
                    good = True
        except OSError as e:
            print(f'Fotoğraf kaydedilemedi: {e}', flush=True)
        self.version += 1
        then(good)

    def _picture(self):
        cold = self.camera.state != 'on'
        got = self.camera.picture(self.camera.number, wait=8)
        if got and cold:                        # its first pictures are too dark or too bright
            time.sleep(1.0)
            got = self.camera.picture(got[0], wait=3) or got
        return got

    def list(self):
        """Newest first."""
        found = []
        for file in sorted(self.folder.glob('*.json'), reverse=True):
            try:
                one = json.loads(file.read_text())
                if file.with_suffix('.jpg').exists():
                    found.append(dict(id=file.stem, when=float(one['when']), label=str(one['label'])))
            except (OSError, ValueError, KeyError, TypeError):
                continue
        return found

    def _file(self, name):
        if not name.isdigit():
            raise ValueError('no such photo')
        return self.folder / f'{name}.jpg'

    def read(self, name):
        return self._file(name).read_bytes()

    def remove(self, name):
        file = self._file(name)
        file.unlink(missing_ok=True)
        file.with_suffix('.json').unlink(missing_ok=True)
        self.version += 1
