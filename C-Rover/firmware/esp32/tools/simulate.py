"""The phone page without a car: runs the real bridge.ino and the real STM32 driving logic on this computer.

    python3 tools/simulate.py             then open http://localhost:8080
    python3 tools/simulate.py --lan       also reachable from a phone on the same network

While it runs, type a letter and Enter:  a emergency stop on/off, s STM32 on/off, k controller on/off,
d the controller's STOP on/off."""
import argparse
import base64
import ctypes
import hashlib
import os
import socket
import subprocess
import sys
import threading
import time
from pathlib import Path

ESP32 = Path(__file__).resolve().parent.parent
STM32 = ESP32.parent / 'stm32'
LOGIC = STM32 / 'logic'
sys.path.insert(0, str(ESP32.parent / 'stm32' / 'tools'))
from send import STATES, controller

DISCONNECTED, CONNECTED, TEXT = range(3)


def build(sketch=ESP32 / 'bridge', out=ESP32 / 'build', quiet=False):
    """Compiles bridge.ino for this computer. A config.h with a password is made up for it."""
    out.mkdir(exist_ok=True)
    work = out / 'host'
    work.mkdir(exist_ok=True)
    (work / 'bridge').mkdir(exist_ok=True)
    (work / 'test').mkdir(exist_ok=True)
    for name in ('bridge.ino', 'page.h', 'radio.h'):
        (work / 'bridge' / name).write_text((sketch / name).read_text())
    example = (sketch / 'config.example.h').read_text()
    (work / 'bridge' / 'config.h').write_text(example.replace('PASSWORD ""', 'PASSWORD "simulated"').replace('RADIO_KEY ""', 'RADIO_KEY "0123456789abcdef"'))
    (work / 'test' / 'host.cpp').write_text((ESP32 / 'test' / 'host.cpp').read_text())
    library = out / f'bridge-{os.getpid()}-{time.monotonic_ns()}.so'
    flags = ['-O1', '-g', '-fPIC', '-Wall', '-Wextra', '-Werror', '-fsanitize=undefined', '-fno-sanitize-recover=all', f'-I{LOGIC}', f'-I{STM32}/test']
    options = dict(check=True, text=True, stderr=subprocess.PIPE if quiet else None)
    objects = []
    for source in (*sorted(LOGIC.glob('*.c')), STM32 / 'test' / 'bench.c'):
        objects.append(work / f'{source.stem}.o')
        subprocess.run(['gcc', '-std=c11', *flags, '-c', source, '-o', objects[-1]], **options)
    subprocess.run(['g++', '-std=c++17', *flags, f'-I{ESP32}/test/fake', '-include', 'Arduino.h', '-shared',
                    work / 'test' / 'host.cpp', *objects, '-o', library], **options)
    return library


class Car:
    """The bridge and the STM32; time only passes in run()."""
    def __init__(self, library):
        self.c = ctypes.CDLL(str(library))
        self.c.host_http.restype = self.c.host_wire.restype = ctypes.c_char_p
        self.c.host_start()
        self.remote = None                  # what the controller sends, as for send.controller(); None is off
        self.remote_sequence = self.now = 0

    def run(self, ms, every_20_ms=lambda: None):
        for _ in range(ms):
            if self.now % 20 == 0:
                every_20_ms()
                if self.remote is not None:
                    self.remote_sequence += 1
                    self.c.host_controller(controller(self.remote_sequence, **self.remote))
            self.now += 1
            self.c.host_millisecond()

    def phone(self, number, event, data=b''):
        self.c.host_phone(number, event, data, len(data))

    def messages(self):
        """[(phone, text)]; an empty text means that the bridge closed the connection."""
        found, text = [], ctypes.create_string_buffer(100)
        while (number := self.c.host_message(text, 100)) >= 0:
            found.append((number, text.value.decode()))
        return found

    @property
    def state(self):
        return self.c.host_state()

    @property
    def wheels(self):
        return self.c.host_left(), self.c.host_right()


class Live:
    """A Car in real time, with a web server and WebSocket connections for real browsers."""
    def __init__(self, car, address, port):
        self.car, self.lock = car, threading.Lock()
        self.sockets = {}                   # phone number: socket
        self.frozen = False                 # the network is gone: nothing gets through, nothing is closed
        for number, serve in ((port, self.http), (port + 1, self.websocket)):
            listener = socket.create_server((address, number))
            threading.Thread(target=self.accept, args=(listener, serve), daemon=True).start()
        threading.Thread(target=self.clock, daemon=True).start()

    def accept(self, listener, serve):
        while True:
            threading.Thread(target=self.guarded, args=(serve, listener.accept()[0]), daemon=True).start()

    @staticmethod
    def guarded(serve, s):
        try:
            with s, s.makefile('rb') as f:
                request = f.readline().split()
                headers = {}
                while (line := f.readline().strip()):
                    name, _, value = line.partition(b':')
                    headers[name.lower()] = value.strip()
                if len(request) > 1:
                    serve(s, f, request[1].decode(), headers)
        except OSError:
            pass

    def http(self, s, f, path, headers):
        with self.lock:
            answer = self.car.c.host_http(path.encode())
        s.sendall(answer)

    def websocket(self, s, f, path, headers):
        key = headers.get(b'sec-websocket-key', b'') + b'258EAFA5-E914-47DA-95CA-C5AB0DC85B11'
        s.sendall(b'HTTP/1.1 101 Switching Protocols\r\nUpgrade: websocket\r\nConnection: Upgrade\r\nSec-WebSocket-Accept: '
                  + base64.b64encode(hashlib.sha1(key).digest()) + b'\r\n\r\n')
        with self.lock:
            number = next(n for n in range(200) if n not in self.sockets)
            self.sockets[number] = s
            self.car.phone(number, CONNECTED)
        try:
            while len(head := f.read(2)) == 2 and head[0] & 15 != 8:
                length = head[1] & 127
                if length > 125:            # the page sends nothing this long
                    break
                mask, data = f.read(4), f.read(length)
                with self.lock:
                    if head[0] & 15 == 1 and self.sockets.get(number) is s and not self.frozen:
                        self.car.phone(number, TEXT, bytes(b ^ mask[i % 4] for i, b in enumerate(data)))
        finally:
            with self.lock:
                if self.sockets.get(number) is s:
                    del self.sockets[number]
                    self.car.phone(number, DISCONNECTED)

    def clock(self):
        began, passed = time.monotonic(), 0
        while True:
            time.sleep(0.005)
            with self.lock:
                due = int((time.monotonic() - began) * 1000)
                self.car.run(due - passed)
                passed = due
                for number, text in self.car.messages():
                    s = self.sockets.get(number)
                    if not s or self.frozen:
                        continue
                    try:
                        if text:
                            s.sendall(bytes([0x81, len(text)]) + text.encode())
                        else:
                            del self.sockets[number]
                            s.sendall(b'\x88\x02\x03\xe8')
                            s.shutdown(socket.SHUT_RDWR)
                    except OSError:
                        pass


def main():
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument('--port', type=int, default=8080, help='the page; the WebSocket gets the next one')
    p.add_argument('--lan', action='store_true', help='accept connections from other devices')
    a = p.parse_args()

    library = build()
    car = Car(library)
    library.unlink()
    live = Live(car, '0.0.0.0' if a.lan else '127.0.0.1', a.port)
    print(f'http://localhost:{a.port}   (a, s, k, d + Enter; Ctrl-C ends)')

    on = dict.fromkeys('askd', False)

    def keys():
        for line in sys.stdin:
            key = line.strip()
            if key not in on:
                continue
            on[key] = not on[key]
            with live.lock:
                car.c.host_emergency(on['a'])
                car.c.host_stm32(not on['s'])
                car.remote = dict(stop=on['d']) if on['k'] else None
    threading.Thread(target=keys, daemon=True).start()

    shown = None
    while True:
        time.sleep(0.1)
        with live.lock:
            now = car.state, car.wheels
        if now != shown:
            print(f'{STATES[now[0]]:13} left {now[1][0]:5}  right {now[1][1]:5}', flush=True)
            shown = now


if __name__ == '__main__':
    try:
        main()
    except KeyboardInterrupt:
        pass
