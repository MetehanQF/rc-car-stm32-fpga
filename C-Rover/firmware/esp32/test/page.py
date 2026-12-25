"""The phone page in a real browser, driven by touch, against the real bridge.ino and STM32 logic.

    NODE_PATH=/path/to/node_modules CHROME=/path/to/chrome python3 test/page.py [folder for screenshots]

Needs node and playwright-core. page.js holds the finger; this side is the car and answers its questions."""
import json
import subprocess
import sys
import time
from pathlib import Path

ESP32 = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ESP32 / 'tools'))
from simulate import Car, Live, build

PORT = 8290


def main():
    library = build()
    car = Car(library)
    library.unlink()
    live = Live(car, '127.0.0.1', PORT)
    browser = subprocess.Popen(['node', ESP32 / 'test' / 'page.js', str(PORT), *sys.argv[1:]],
                               stdin=subprocess.PIPE, stdout=subprocess.PIPE, text=True)
    since = None
    for line in browser.stdout:
        if not line.startswith('{'):
            print(line, end='', flush=True)
            continue
        ask = json.loads(line)
        with live.lock:
            if 'emergency' in ask:
                car.c.host_emergency(ask['emergency'])
            if 'stm32' in ask:
                car.c.host_stm32(ask['stm32'])
            if 'controller' in ask:
                car.remote = ask['controller']
            if 'battery' in ask:
                car.c.host_battery(ask['battery'])
            if 'frozen' in ask:
                live.frozen = ask['frozen']
            if 'until_stopped' in ask:
                since = time.monotonic()
        while since and car.wheels != (0, 0) and time.monotonic() - since < 5:
            time.sleep(0.002)
        with live.lock:
            answer = dict(state=car.state, wheels=car.wheels, took=since and round((time.monotonic() - since) * 1000),
                          wire=car.c.host_wire().decode().split('\n')[:-1], phones=len(live.sockets))
        since = None
        browser.stdin.write(json.dumps(answer) + '\n')
        browser.stdin.flush()
    return browser.wait()


if __name__ == '__main__':
    sys.exit(main())
