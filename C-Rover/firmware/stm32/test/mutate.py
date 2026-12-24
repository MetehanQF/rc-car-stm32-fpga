"""Do the tests notice a broken rule? Puts one bug at a time into the logic and runs them.

    python3 test/mutate.py"""
import subprocess
import sys
import tempfile
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
BUGS = [  # file, what is there, what the bug makes of it
    ('link.h', '#define LINK_LOST_MS 300', '#define LINK_LOST_MS 320'),
    ('link.c', 'complete = line->listening && !line->bad', 'complete = !line->bad'),
    ('link.c', 'complete = line->listening && !line->bad', 'complete = line->listening'),
    ('link.c', 'line->length >= LINE_MAX_LEN', 'line->length > LINE_MAX_LEN + 40'),
    ('link.c', "return *p == '\\0' && given == expected;", "return *p == '\\0';"),
    ('link.c', "return *p == '\\0' && given == expected;", 'return given == expected;'),
    ('link.c', 'if (digits == 0) return false;', ''),
    ('link.c', 'speed > 2 || mode > MODE_AUTO', 'mode > MODE_AUTO'),
    ('link.c', '.stop = v[5] & 0x80', '.stop = false'),
    ('link.c', 'ahead != 0 && ahead < 0x8000', 'ahead < 0x8000'),
    ('link.c', 'ahead != 0 && ahead < 0x8000', 'sequence > source->sequence'),
    ('link.c', '!(source->primed && advanced)', '!source->primed'),
    ('link.c', '    if (!source->alive && !(source->primed && advanced)) {', '    if (false) {'),
    ('link.c', '        source->primed = false;\n', ''),
    ('drive.h', '#define STICK_TAKEOVER  200', '#define STICK_TAKEOVER  300'),
    ('drive.h', '#define REST_MS         500', '#define REST_MS         400'),
    ('drive.h', '#define STOP_RAMP_MS    150', '#define STOP_RAMP_MS    200'),
    ('drive.h', '#define PHONE_AFTER_MS  1000', '#define PHONE_AFTER_MS  900'),
    ('drive.h', '#define ESTOP_STEPS     3', '#define ESTOP_STEPS     1'),
    ('drive.c', '(d->started || r->mode == MODE_MANUAL)', 'true'),
    ('drive.c', 'if (resting && !d->resting) d->resting_since', 'if (resting && d->resting_since == 0) d->resting_since'),
    ('drive.c', 'r->auto_switch && !d->remote.auto_switch', 'r->auto_switch'),
    ('drive.c', '    if (any_axis_beyond(r, STICK_TAKEOVER)) d->autonomous = false;\n', ''),
    ('drive.c', '        if (remote.stop) {\n', '        if (false) {\n'),
    ('drive.c', '            d->resting = false;\n', ''),
    ('drive.c', '    } else {\n        d->locked = true;\n', '    } else {\n'),
    ('drive.c', '        d->phone_locked = true;                             /*', '        /*'),
    ('drive.c', '        d->locked = d->phone_locked = true;\n        d->resting = d->phone_resting = false;', '        d->resting = d->phone_resting = false;'),
    ('drive.c', '        d->locked = d->phone_locked = true;\n        d->resting = d->phone_resting = false;', '        d->locked = d->phone_locked = true;'),
    ('drive.c', 'd->remote_quiet && !d->stop_latched &&', 'd->remote_quiet &&'),
    ('drive.c', '|| !d->pi_source.alive)\n        d->autonomous = false;', ')\n        d->autonomous = false;'),
    ('drive.c', 'if (d->locked || d->remote.mode', 'if (d->remote.mode'),
    ('drive.c', 'd->remote.mode != MODE_AUTO || ', ''),
    ('drive.c', '!d->remote.auto_switch || ', ''),
    ('drive.c', 'if (fastest > limit) {', 'if (false) {'),
    ('drive.c', '*right = clamp(throttle - steering', '*right = clamp(throttle + steering'),
    ('drive.c', '!s->front_known || s->front_mm', 's->front_mm'),
    ('drive.c', 'blocked && forward > 0', 'blocked'),
    ('drive.c', 'if ((speed > 0 && wanted < 0) || (speed < 0 && wanted > 0)) wanted = 0;', ''),
    ('drive.c', 'd->out.left = emergency ? 0 : ramp', 'd->out.left = ramp'),
    ('drive.c', 'if (ms > 20) ms = 20;', ''),
]


def survives(number):
    name, old, new = BUGS[number]
    with tempfile.TemporaryDirectory() as folder:
        folder = Path(folder)
        for f in (ROOT / 'logic').iterdir():
            (folder / f.name).write_text(f.read_text())
        text = (folder / name).read_text()
        if text.count(old) != 1:
            return f'not applicable any more: {old!r}'
        (folder / name).write_text(text.replace(old, new))
        build = subprocess.run(['gcc', '-std=c11', '-O1', '-fsanitize=address', f'-I{folder}', folder / 'link.c', folder / 'drive.c',
                                ROOT / 'test/test.c', '-o', folder / 'test'], capture_output=True, text=True)
        if build.returncode:
            return 'does not compile: ' + build.stderr[:200]
        try:
            run = subprocess.run([folder / 'test', '1', '100000'], capture_output=True, timeout=60)
        except subprocess.TimeoutExpired:
            return None
        return f'NOT NOTICED: {name}: {old!r} -> {new!r}' if run.returncode == 0 else None


if __name__ == '__main__':
    with ThreadPoolExecutor(3) as pool:
        problems = [p for p in pool.map(survives, range(len(BUGS))) if p]
    print('\n'.join(problems))
    print(f'{len(BUGS) - len(problems)} of {len(BUGS)} bugs noticed')
    sys.exit(bool(problems))
