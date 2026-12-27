"""What the car's pages keep about building it: which part is printed, how many of a part are at hand, which trial passed,
where the assembly is. One small file of names and short values, each with the time it was set. A new file takes the old
one's place only when it is complete. The panel keeps it beside the map (drive.py --data)."""
import json
import os
import re
import threading
import time
from pathlib import Path

NAME = re.compile(r'(baski|malzeme|deneme|montaj):[a-z0-9_.:-]{1,80}')
LONGEST = 300                   # characters in a value
MOST = 3000                     # names in the file


class Notes:
    def __init__(self, file):
        self.file = Path(file)
        self.lock = threading.Lock()
        self._all = None

    def _load(self):
        if self._all is None:
            try:
                got = json.loads(self.file.read_text(encoding='utf-8'))
                self._all = got if isinstance(got, dict) else {}
            except (OSError, ValueError):
                self._all = {}
        return self._all

    def all(self):
        """{name: {'v': value, 't': seconds since 1970}}"""
        with self.lock:
            return dict(self._load())

    def put(self, name, value):
        """None takes the name away. Raises ValueError for a name or a value that has no place here."""
        if not isinstance(name, str) or not NAME.fullmatch(name):
            raise ValueError('bad name')
        if value is not None and not (isinstance(value, (bool, int)) or (isinstance(value, str) and len(value) <= LONGEST)):
            raise ValueError('bad value')
        with self.lock:
            notes = self._load()
            if value is None:
                notes.pop(name, None)
            elif name not in notes and len(notes) >= MOST:
                raise ValueError('full')
            else:
                notes[name] = {'v': value, 't': int(time.time())}
            self.file.parent.mkdir(parents=True, exist_ok=True)
            part = self.file.with_name(self.file.name + '.new')
            part.write_text(json.dumps(notes, ensure_ascii=False, separators=(',', ':')), encoding='utf-8')
            os.replace(part, self.file)
