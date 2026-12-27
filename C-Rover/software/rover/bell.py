"""Tells the owner's phone that something happened, through the push service of its browser (RFC 8030, 8292).

The push carries no words: it only wakes the panel's own service worker (panel/sw.js) on the phone, which then asks the
car what happened. So Google, Mozilla or Apple learn that there was something, never what. Signing needs the openssl
program; nothing is sent before somebody has switched it on in the panel."""
import base64
import json
import os
import queue
import subprocess
import threading
import time
import urllib.error
import urllib.request
from pathlib import Path
from urllib.parse import urlsplit

SERVICES = ('fcm.googleapis.com', '.push.services.mozilla.com', '.push.apple.com', '.notify.windows.com')
MOST = 10                       # phones
LASTS = 900                     # seconds a push service keeps trying: later it is no news
HOLDS = 3.0                     # something is in the way for so long before it is told


def plain(data):
    return base64.urlsafe_b64encode(data).rstrip(b'=').decode()


def raw_signature(der):
    """openssl writes the two numbers of a signature as ASN.1; a token wants 32 bytes of each."""
    def one(at):
        size = der[at + 1]
        return int.from_bytes(der[at + 2:at + 2 + size], 'big').to_bytes(32, 'big'), at + 2 + size
    r, at = one(2)
    return r + one(at)[0]


def post(address, headers):
    """The answer's number, or None when nothing was reached."""
    class Stay(urllib.request.HTTPRedirectHandler):
        def redirect_request(self, *arguments):
            return None
    try:
        with urllib.request.build_opener(Stay).open(urllib.request.Request(address, b'', headers), timeout=15) as r:
            return r.status
    except urllib.error.HTTPError as e:
        with e:
            return e.code
    except OSError:
        return None


class Bell:
    def __init__(self, file, send=post):
        self.file, self.key, self.send = Path(file), Path(file).with_suffix('.pem'), send
        self.phones = []
        self.last = None                        # dict(when, what, value), what the phone comes to ask for
        self._public = None
        self._lock = threading.Lock()
        self._waiting = queue.Queue(20)
        try:
            self.phones = [a for a in json.loads(self.file.read_text()) if self.proper(a)][:MOST]
        except (OSError, ValueError, TypeError):
            pass
        threading.Thread(target=self._run, daemon=True).start()

    @staticmethod
    def proper(address):
        """Only the browsers' own push services: the car does not call any address it is given."""
        if not isinstance(address, str) or len(address) > 700:
            return False
        parts = urlsplit(address)
        return parts.scheme == 'https' and parts.port in (None, 443) and parts.username is None \
            and any(parts.hostname == s or s.startswith('.') and (parts.hostname or '').endswith(s) for s in SERVICES)

    def public(self):
        """The key a browser needs to subscribe; made the first time."""
        with self._lock:
            if self._public is None:
                if not self.key.exists():
                    self.key.parent.mkdir(parents=True, exist_ok=True)
                    made = subprocess.run(['openssl', 'ecparam', '-name', 'prime256v1', '-genkey', '-noout'], capture_output=True, check=True).stdout
                    with open(os.open(self.key, os.O_WRONLY | os.O_CREAT | os.O_TRUNC, 0o600), 'wb') as f:
                        f.write(made)
                out = subprocess.run(['openssl', 'ec', '-in', str(self.key), '-pubout', '-outform', 'DER'], capture_output=True, check=True).stdout
                self._public = plain(out[-65:])
            return self._public

    def add(self, address):
        if not self.proper(address):
            raise ValueError('not a push service')
        with self._lock:
            self.phones = [a for a in self.phones if a != address][-(MOST - 1):] + [address]
            self._save()

    def remove(self, address):
        with self._lock:
            self.phones = [a for a in self.phones if a != address]
            self._save()

    def _save(self):
        self.file.parent.mkdir(parents=True, exist_ok=True)
        with open(os.open(self.file, os.O_WRONLY | os.O_CREAT | os.O_TRUNC, 0o600), 'w') as f:
            json.dump(self.phones, f)

    def ring(self, what, value):
        self.last = dict(when=time.time(), what=what, value=value)
        if self.phones:
            try:
                self._waiting.put_nowait(None)
            except queue.Full:
                pass

    def _token(self, address):
        parts = urlsplit(address)
        says = dict(aud=f'{parts.scheme}://{parts.netloc}', exp=int(time.time()) + 3600, sub='https://example.com')     # whom to ask: nobody
        text = '.'.join(plain(json.dumps(p, separators=(',', ':')).encode()) for p in (dict(typ='JWT', alg='ES256'), says))
        signed = subprocess.run(['openssl', 'dgst', '-sha256', '-sign', str(self.key)], input=text.encode(), capture_output=True, check=True).stdout
        return f'{text}.{plain(raw_signature(signed))}'

    def _run(self):
        while True:
            self._waiting.get()
            for address in list(self.phones):
                try:
                    headers = {'TTL': str(LASTS), 'Urgency': 'high', 'Authorization': f'vapid t={self._token(address)}, k={self.public()}'}
                    if self.send(address, headers) in (404, 410):               # that browser wants no more
                        self.remove(address)
                except (OSError, subprocess.SubprocessError) as e:
                    print(f'Bildirim gönderilemedi: {e}', flush=True)


class Watch:
    """Decides what is worth a message; look() is called now and then with the car locked."""
    def __init__(self, car, bell):
        self.car, self.bell = car, bell
        self._read = 0
        self._since = None                      # (hindrance, when) while it is on its way to a goal
        self._was = None

    def look(self, t):
        car = self.car
        for number, _, what, value in list(car.events):
            if number <= self._read:
                continue
            self._read = number
            touring = car.tour is not None and (len(car.tour['stops']) > 1 or car.tour['photos'])         # that has its own message
            if what == 'autonomy' and (value in ('arrived', 'unreachable', 'stuck', 'off_track') and not touring
                                       or value == 'lost' and self._was in ('driving', 'following')) \
                    or what == 'tour' or what == 'battery' and value != 'ok' or what == 'plan' and value != 'begun':
                self.bell.ring(what, value)
            if what == 'autonomy':
                self._was = value
        why = car.hindrance() if car.autonomy.busy else None
        if why is None or why == 'calibrating':
            self._since = None
        elif self._since is None or self._since[0] != why:
            self._since = why, t, False
        elif not self._since[2] and t - self._since[1] > HOLDS:
            self._since = why, self._since[1], True
            self.bell.ring('hindrance', why)
