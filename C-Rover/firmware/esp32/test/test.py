"""Runs the real bridge.ino against the real STM32 driving logic, both compiled for this computer.

    python3 test/test.py             the rules
    python3 test/test.py --mutate [first] [last]    do they notice a broken bridge? One bug at a time"""
import ctypes
import struct
import subprocess
import sys
import tempfile
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

ESP32 = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ESP32 / 'tools'))
from simulate import CONNECTED, DISCONNECTED, TEXT, Car, build, controller
from send import packet, status

WAITING, MANUAL, PHONE, STOPPED, NO_LINK, EMERGENCY = 0, 1, 4, 5, 6, 7

BUGS = [  # what is there, what the bug makes of it
    ('driver = phone;\n    driverHeard', 'driverHeard'),
    ('driver != NOBODY && millis() - driverHeard < DRIVER_QUIET_MS', 'driver != NOBODY'),
    ('driver != NOBODY && millis() - driverHeard < DRIVER_QUIET_MS', 'false'),
    ('    driverHeard = millis();\n    if (previous', '    if (previous'),
    ('if (previous != NOBODY) ws.disconnect(previous);', '(void)previous;'),
    ('      ws.disconnect(phone);\n', ''),
    ('type == WStype_DISCONNECTED && phone == driver', 'type == WStype_DISCONNECTED'),
    ('    driver = NOBODY;\n', ''),
    ('type == WStype_TEXT && phone == driver &&', 'type == WStype_TEXT &&'),
    ('passToStm32(data, length)) {\n    driverHeard = millis();', 'passToStm32(data, length)) {'),
    ('(unsigned)sequence++', '(unsigned)sequence'),
    ('length == 0 || length > 20', 'length == 0'),
    ('length == 0 || length > 20', 'length > 20'),
    ("text[i] != ',' && text[i] != '-'", "text[i] != ',' && text[i] != '-' && text[i] != '\\n'"),
    ('if (length < sizeof line - 1) line', 'if (length < 20) line'),
    ("strtoul(line + length - 4, nullptr, 16) == crc16(line, length - 5)", 'true'),
    ("line[0] == 'S' && ", ''),
    ('  stickWaits = false;                       // once, and never again\n', ''),
    ('length != sizeof stick || ', 'length < 1 || '),
    ("data[0] != 'K' || ", ''),
    (' || memcmp(from->src_addr, CONTROLLER_ADDRESS, 6)', ' || !from'),
    ('peer.encrypt = true', 'peer.encrypt = false'),
    ('millis() - stm32Heard <= STM32_QUIET_MS && stm32Heard != 0', '1'),
    ('millis() - told < REPORT_MS', 'millis() - told < 2 * REPORT_MS'),
    ('p.axis[2], p.axis[3],', 'p.axis[3], p.axis[2],'),
    ('      stm32Heard = millis();\n', ''),
    ('now - silenceTold > STM32_QUIET_MS', 'true'),
    ('tellDriver("-");', ''),
    ('0x1021', '0x1020'),
]


def rules(library):
    failed = []

    def check(what, good, seen=''):
        print('ok  ' if good else 'FAIL', what, '' if good else seen)
        if not good:
            failed.append(what)

    def drive(car, number, text):
        return lambda: car.phone(number, TEXT, text)

    def lines(car):
        return [x for x in car.c.host_wire().split(b'\n') if x]

    car = Car(library)          # one after another on the same car, as in real life
    run, phone = car.run, car.phone
    rest, forward = drive(car, 1, b'0,0,2'), drive(car, 1, b'1000,0,2')

    run(1000)
    check('says nothing to the STM32 by itself', lines(car) == [])
    check('says nothing to nobody', car.messages() == [])

    phone(1, CONNECTED)
    check('the first phone may drive', car.messages() == [(1, 'OK')])
    run(800, rest)
    check('unlocks after resting', car.state == PHONE, car.state)
    run(600, forward)
    check('drives', car.wheels == (1000, 1000), car.wheels)
    told = [m for m in car.messages() if m[1][0] == 'S']
    check('the phone sees the state and the wheels, without a checksum',
          told[-1][0] == 1 and told[-1][1].split(',')[2:] == ['4', '1000', '1000', '0', '300', '0'], told[-1])
    check('ten reports a second', 13 <= len(told) <= 15, len(told))
    run(1, lambda: None)
    lines(car)
    phone(1, TEXT, b'-1000,-999,2')
    run(1)
    sent = lines(car)
    check('one message, one line', len(sent) == 1 and sent[0].split(b',')[2:5] == [b'-1000', b'-999', b'2*' + sent[0][-4:]], sent)
    run(299)
    check('never repeats one', lines(car) == [])
    run(200)
    check('so a silent phone stops the rover', car.wheels == (0, 0) and car.state == WAITING, (car.wheels, car.state))
    run(1500, forward)
    check('and it does not set off by itself', car.wheels == (0, 0), car.wheels)
    run(700, rest)
    run(500, drive(car, 1, b'500,1000,0'))
    check('steers right at the slow setting', car.wheels == (300, -159), car.wheels)
    run(500, rest)

    lines(car)
    for junk in (b'', b'0,0,2\n5', b'K,1,0,1000,0,0,2,0', b'0,0,2\nT,1,1000,0,2', b'0,0,2\r', b'0, 0,2', b'1' * 21, b'0,0,2*1234', b'+1,0,2', b'\xff\x00'):
        phone(1, TEXT, junk)
        run(1)
        check(f'refuses {junk!r}', lines(car) == [])
    run(500, rest)
    check('still unlocked', car.state == PHONE, car.state)
    for junk in (b'1001,0,2', b'0,0,3', b'0,0', b'0,0,0,0', b'--5,0,1', b',,,'):    # only the numbers are wrong
        run(400, drive(car, 1, junk))
        check(f'the STM32 refuses {junk!r}', car.state == WAITING, car.state)
        run(700, rest)

    car.messages()
    phone(2, CONNECTED)
    check('a second phone is sent away', car.messages() == [(2, 'BUSY'), (2, '')])
    lines(car)
    phone(2, TEXT, b'1000,0,2')
    run(5)
    check('and cannot steer', lines(car) == [])
    run(300, forward)
    check('the first keeps driving', car.wheels == (1000, 1000) and car.messages()[-1][0] == 1, car.wheels)
    run(970)                    # its last message is 20 ms old already
    car.messages()
    phone(2, CONNECTED)
    check('not even just before it counts as gone', car.messages() == [(2, 'BUSY'), (2, '')])
    run(1100, drive(car, 1, b'!'))
    car.messages()
    phone(2, CONNECTED)
    check('a phone that sends nothing useful gives way', car.messages() == [(1, ''), (2, 'OK')])
    lines(car)
    phone(1, TEXT, b'1000,0,2')
    run(5)
    check('and is not listened to any more', lines(car) == [])
    phone(1, CONNECTED)
    check('nor let back in at once', car.messages() == [(1, 'BUSY'), (1, '')])
    run(1500, drive(car, 2, b'0,0,1'))
    run(400, drive(car, 2, b'1000,0,1'))
    check('the new one drives', car.wheels == (600, 600), car.wheels)
    phone(2, DISCONNECTED)
    run(200)
    car.messages()
    run(500)
    check('nothing is sent to a phone that left', car.messages() == [])
    phone(1, CONNECTED)
    check('its place is free at once', car.messages() == [(1, 'OK')])
    run(1000, rest)

    car.messages()
    good = packet('S,7,4,12,-12,1,300,11900').decode()
    for bad in (good.replace('12', '13'), good[:-6] + '0000\n', 'S\n', '\n', '*0000\n', packet('X,7,4,12,-12,1,300,11900').decode(), packet('D,7,-1,9999,300,12,9999').decode(),
                'S' * 500 + '\n'):
        car.c.host_stm32(False)
        car.c.host_from_stm32(bad.encode())
        run(5, rest)
        check(f'a damaged report is dropped {bad[:24]!r}', car.messages() == [], bad)
    car.c.host_from_stm32(good.encode())
    run(5, rest)
    check('a good one is not', car.messages() == [(1, 'S,7,4,12,-12,1,300,11900')])
    longest = packet('S,65535,4,-1000,-1000,1,1000,12600').decode()
    car.c.host_from_stm32(longest.encode())
    run(5, rest)
    check('nor the longest one', car.messages() == [(1, 'S,65535,4,-1000,-1000,1,1000,12600')])
    run(490, rest)
    check('no alarm yet', car.messages() == [])
    run(2010, rest)
    silent = car.messages()
    check('a silent STM32 is reported twice a second', set(silent) == {(1, '-')} and 4 <= len(silent) <= 5, silent)
    car.c.host_stm32(True)
    run(2000, rest)
    check('and its return', car.messages()[-1][1].startswith('S,') and car.state == PHONE, car.state)

    run(500, forward)
    car.c.host_emergency(True)
    run(20, forward)
    check('emergency stop', car.wheels == (0, 0) and car.state == EMERGENCY, car.state)
    car.c.host_emergency(False)
    run(1000, rest)
    run(400, forward)
    car.remote = {}
    run(700, forward)
    check('the controller takes over', car.wheels == (0, 0) and car.state == MANUAL, car.state)
    car.remote = dict(stop=True)
    run(200, rest)
    car.remote = None
    run(3000, rest)
    run(500, forward)
    check('its STOP holds after it is switched off, and the phone is told', car.wheels == (0, 0) and car.state == STOPPED, car.state)
    car.remote = {}
    run(1000, rest)
    car.remote = None
    run(1500, rest)
    check('until it is released there', car.state == PHONE, car.state)

    lines(car)
    numbers = []
    car.c.host_stm32(False)                                 # far more than the wire could carry
    for _ in range(70):                                     # past 65535: the numbering starts over
        for _ in range(1000):
            phone(1, TEXT, b'0,0,0')
        run(1)
        numbers += [int(x.split(b',')[1]) for x in lines(car)]
    check('numbers every line, also past 65535', all((b - a) % 65536 == 1 for a, b in zip(numbers, numbers[1:])) and len(numbers) == 70000)
    car.c.host_stm32(True)
    run(1000, rest)
    run(400, forward)
    check('and goes on driving', car.wheels == (1000, 1000), car.wheels)

    # ---- the handheld controller, by radio
    controller_address, stranger = bytes([2, 0x43, 0x52, 0x4F, 0x56, 2]), bytes([2, 0x43, 0x52, 0x4F, 0x56, 3])
    count = 0

    def sticks(throttle=0, steering=0, switches=2, sender=controller_address, kind=b'K', cut=0, sequence=None):
        nonlocal count
        count += 1
        data = kind + struct.pack('<H4h2B', count % 65536 if sequence is None else sequence, 0, throttle, steering, 0, switches, 0)
        car.c.host_radio(sender, data[:len(data) - cut], len(data) - cut)

    def reports():
        got, buffer = [], ctypes.create_string_buffer(100)
        while n := car.c.host_radio_sent(buffer):
            got.append(struct.unpack('<cBBBhhH5h', buffer.raw[:n]))
        return got
    check('listens with the secret key', car.c.host_radio_on())
    phone(1, DISCONNECTED)
    run(600)
    lines(car)
    sticks(100, -200, 66)
    run(1)
    sent = lines(car)
    check('one packet, one K line', len(sent) == 1 and sent[0].split(b'*')[0] == b'K,%d,0,100,-200,0,66,0' % count, sent)
    run(299)
    check('never repeated either', lines(car) == [])
    for wrong in (dict(sender=stranger), dict(kind=b'S'), dict(cut=1)):
        sticks(**wrong)
        run(1)
        check(f'refuses {wrong}', lines(car) == [])
    run(1000, sticks)
    check('the controller unlocks', car.state == MANUAL, car.state)
    run(600, lambda: sticks(1000))
    check('and drives', car.wheels == (1000, 1000), car.wheels)
    for sensor in range(5):
        car.c.host_distance(sensor, 300 + sensor)
    car.c.host_battery(11800)
    run(500, lambda: sticks(1000))
    reports()
    run(1000, lambda: sticks(1000))
    got = reports()
    check('hears ten reports a second', 9 <= len(got) <= 11, len(got))
    check('with everything in them', got[-1] == (b'S', 1, MANUAL, 0, 1000, 1000, 11800, 300, 301, 302, 303, 304), got[-1])
    phone(1, CONNECTED)
    run(600, lambda: (sticks(1000), forward()))
    check('the phone does not disturb it', car.wheels == (1000, 1000) and car.state == MANUAL, car.wheels)
    run(500, forward)
    check('silence stops the rover', car.wheels == (0, 0), car.wheels)
    car.c.host_stm32(False)
    run(700)
    reports()
    run(1000)
    got = reports()
    check('and hears when the STM32 is silent', len(got) >= 9 and all(r[1] == 0 for r in got), got[-1:])
    car.c.host_stm32(True)
    run(500)

    page, other = car.c.host_http(b'/').decode(), car.c.host_http(b'/generate_204').decode()
    check('serves the page', page.startswith('HTTP/1.1 200') and page.rstrip().endswith('</html>'))
    check('every other address leads to it', other.startswith('HTTP/1.1 302') and 'Location: http://192.168.4.1/\r\n' in other)
    check('the page needs nothing from outside', 'http' not in page.partition('\r\n\r\n')[2].replace('http://www.w3.org', ''))
    print(f'{len(failed)} failed')
    return not failed


def survives(number):
    old, new = BUGS[number]
    text = (ESP32 / 'bridge' / 'bridge.ino').read_text()
    if text.count(old) != 1:
        return f'not applicable any more: {old!r}'
    with tempfile.TemporaryDirectory() as folder:
        sketch = Path(folder)
        for name in ('page.h', 'radio.h', 'config.example.h'):
            (sketch / name).write_text((ESP32 / 'bridge' / name).read_text())
        (sketch / 'bridge.ino').write_text(text.replace(old, new))
        try:
            library = build(sketch, sketch / 'out', quiet=True)
        except subprocess.CalledProcessError as e:
            return f'does not compile: {old!r} {e.stderr[-300:]}'
        run = subprocess.run([sys.executable, __file__, '--library', library], capture_output=True, timeout=60)
        return f'NOT NOTICED: {old!r} -> {new!r}' if run.returncode == 0 else None


def main():
    if '--mutate' in sys.argv:
        first, last = (list(map(int, sys.argv[2:])) + [0, len(BUGS)][len(sys.argv) - 2:])[:2]
        chosen = range(len(BUGS))[first:last]
        with ThreadPoolExecutor(3) as pool:
            problems = [p for p in pool.map(survives, chosen) if p]
        print('\n'.join(problems))
        print(f'{len(chosen) - len(problems)} of {len(chosen)} bugs noticed')
        return not problems
    if '--library' in sys.argv:
        return rules(Path(sys.argv[-1]))
    library = build()
    try:
        return rules(library)
    finally:
        library.unlink()


if __name__ == '__main__':
    sys.exit(not main())
