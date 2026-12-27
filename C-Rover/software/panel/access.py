"""Who may open the control panel: one password, kept only as a hash, and a cookie for browsers that knew it.

    python3 -m panel.access            asks for the new password"""
import getpass
import hashlib
import hmac
import json
import os
import secrets
import threading
import time
from pathlib import Path

FILE = Path(os.environ.get('ROVER_PASSWORD_FILE', Path.home() / '.config/rover/panel.json'))
SHORTEST = 10
STAYS = 7 * 24 * 3600                   # seconds a browser stays logged in; starting the program logs all out
TRIES, PER = 5, 60                      # wrong passwords from one address, seconds
TRIES_IN_ALL = 50


def scramble(password, salt):
    return hashlib.scrypt(password.encode(), salt=salt, n=2 ** 14, r=8, p=1).hex()


def set_password(password, file=FILE):
    if len(password) < SHORTEST:
        raise ValueError(f'en az {SHORTEST} karakter olmalı')
    salt = secrets.token_bytes(16)
    file.parent.mkdir(parents=True, exist_ok=True)
    with open(os.open(file, os.O_WRONLY | os.O_CREAT | os.O_TRUNC, 0o600), 'w') as f:
        json.dump({'salt': salt.hex(), 'hash': scramble(password, salt)}, f)


class Access:
    def __init__(self, file=FILE, now=time.monotonic, sessions=None):
        stored = json.loads(file.read_text())
        self.salt, self.hash, self.now = bytes.fromhex(stored['salt']), stored['hash'], now
        self.sessions = dict(sessions or {})    # hash of the cookie: end
        self.wrong = []                         # (time, address)
        self.lock = threading.Lock()

    def log_in(self, password, address):
        """A new cookie, None for a wrong password. Raises PermissionError after too many of them."""
        with self.lock:                         # one at a time, so that guessing in parallel gains nothing
            now = self.now()
            self.wrong = [w for w in self.wrong if now - w[0] < PER]
            if sum(a == address for _, a in self.wrong) >= TRIES or len(self.wrong) >= TRIES_IN_ALL:
                raise PermissionError
            if len(password) > 200 or not hmac.compare_digest(scramble(password, self.salt), self.hash):
                self.wrong.append((now, address))
                return None
            self.sessions = {k: end for k, end in self.sessions.items() if end > now}
            cookie = secrets.token_urlsafe(32)
            self.sessions[self._key(cookie)] = now + STAYS
            return cookie

    def knows(self, cookie):
        return bool(cookie) and self.sessions.get(self._key(cookie), -1) > self.now()

    def log_out(self, cookie):
        with self.lock:
            self.sessions.pop(self._key(cookie), None)

    @staticmethod
    def _key(cookie):
        return hashlib.sha256(cookie.encode()).hexdigest()


if __name__ == '__main__':
    first = getpass.getpass('Panel için yeni parola: ')
    if first != getpass.getpass('Bir daha: '):
        raise SystemExit('İkisi aynı değil, bir şey değişmedi.')
    try:
        set_password(first)
    except ValueError as e:
        raise SystemExit(f'Parola {e}.')
    print(f'Kaydedildi: {FILE}. Çalışan panel yeniden başlatılınca geçerli olur.')
