"""Do the tests notice a broken rule? Puts one bug at a time into the logic and runs them.

    python3 test/mutate.py [first] [last]"""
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
    # the sensors and the main loop
    ('sensing.h', '#define TOF_FRESH_MS    120', '#define TOF_FRESH_MS    50000'),
    ('sensing.h', '#define GYRO_QUIET_MS   50', '#define GYRO_QUIET_MS   50000'),
    ('sensing.h', '#define TOF_QUIET_MS    250', '#define TOF_QUIET_MS    100'),
    ('sensing.h', '#define TOF_ERRORS      3', '#define TOF_ERRORS      1'),
    ('sensing.h', '#define TRANSFER_MS     25', '#define TRANSFER_MS     5'),
    ('sensing.c', 'state == TRANSFER_BUSY && now - job->started < TRANSFER_MS', 'state == TRANSFER_BUSY'),
    ('sensing.c', '    i2c_reset(bus);\n    return TRANSFER_FAILED;', '    return TRANSFER_FAILED;'),
    ('sensing.c', 'result == TRANSFER_DONE && (data[0] & 1)', 'result == TRANSFER_DONE'),
    ('sensing.c', '(int16_t)(uint16_t)(data[13] << 8 | data[14])', '(data[13] << 8 | data[14])'),
    ('sensing.c', '* 266463 /', '* 133231 /'),
    ('sensing.c', '1000000 * (int32_t)g->count', '4000000'),
    ('sensing.c', '    g->reported = now;\n    g->sum = 0;', '    g->reported = now;'),
    ('sensing.c', '|| (g->step == GYRO_CHECK && memcmp(data, gyro_setup, sizeof gyro_setup))', ''),
    ('sensing.c', '    tof_power(index, false);\n', ''),
    ('sensing.c', 'if (s->tof[i].step == TOF_BOOT || s->tof[i].step == TOF_RENAME) return false;', '{ }'),
    ('sensing.c', '    t->range = RANGE_UNKNOWN;\n', ''),
    ('sensing.c', '{ 0x4B, 1, 0x14 }', '{ 0x4B, 1, 0x0A }'),
    ('sensing.c', 't->clock * 50U * 1075U / 1000U', 't->clock * 100U * 1075U / 1000U'),
    ('sensing.c', '(data[0] << 8 | data[1]) & 0x3FF', 'data[1]'),
    ('sensing.c', 'case 8:                 *range = 0;', 'case 8:                 *range = RANGE_CLEAR;'),
    ('sensing.c', 'default:                return false;', 'default:                *range = RANGE_CLEAR; return true;'),
    ('sensing.c', 'case 4: case 5: case 7: *range = RANGE_CLEAR;', 'case 4: case 5: case 7: *range = (int16_t)mm;'),
    ('sensing.c', 'if (range[i] == RANGE_UNKNOWN) return false;', 'if (range[i] == RANGE_UNKNOWN) continue;'),
    ('sensing.c', 'for (unsigned i = 1; i <= 3; i++)', 'for (unsigned i = 0; i <= 3; i++)'),
    ('sensing.c', 'if (range[i] < nearest) nearest = range[i];', 'nearest = range[i];'),
    ('sensing.c', 'return (int32_t)(now - when) >= 0;', 'return now >= when;'),
    ('sensing.c', '        if (!(data[0] & 1)) { t->wait_until = now + 4; return; }\n', ''),
    ('rover.c', '    sensors.front_known = sensing_front(&r->sensing, now, &sensors.front_mm);\n', ''),
    ('rover.c', '    board_watchdog_feed();\n', ''),
    ('rover.c', ', .drop = floor_drop(&r->floor)', ''),
    ('rover.c', '    } else if (sensors.drop != r->drop) {               /* news that should not wait */\n        send_floor(r);\n', ''),
    ('drive.c', '        if (left > 0 || right > 0) left = right = 0;', ''),
    ('drive.c', '        if (left > 0 || right > 0) left = right = 0;', '        left = right = 0;'),
    ('drive.c', '        if (left > 0 || right > 0) left = right = 0;', '        if (left > 0 && right > 0) left = right = 0;'),
    ('drive.c', '        if (d->out.left > 0 || d->out.right > 0) stop = true;\n', ''),
    ('drive.c', 'd->locked || d->autonomous || d->remote.mode != MODE_MANUAL', 'd->autonomous || d->remote.mode != MODE_MANUAL'),
    ('drive.c', 'sensors->drop && minds_drops(d)', 'sensors->drop'),
    ('floor.h', '#define FLOOR_GONE_AFTER 2', '#define FLOOR_GONE_AFTER 1'),
    ('floor.h', '#define FLOOR_GONE_AFTER 2', '#define FLOOR_GONE_AFTER 8'),
    ('floor.h', '#define FLOOR_ARM_AFTER  40', '#define FLOOR_ARM_AFTER  2'),
    ('floor.c', '    eyes_charge(true);\n    f->waiting = false;', '    f->waiting = false;'),
    ('floor.c', 'if (f->armed[i] && f->gone[i]) return true;', 'if (f->gone[i]) return true;'),
    ('floor.c', '        eyes_charge(false);\n', ''),
    ('floor.c', '        f->fallen = 0;\n', ''),
    ('floor.c', '    f->fallen |= news;\n', '    f->fallen = news;\n'),
    ('floor.c', '& ~f->fallen', ''),
    ('floor.c', 'f->fallen >> i & 1 ? f->took[i] : EYES_DARK', 'f->took[i]'),
    ('floor.c', '    memset(f->sum, 0, sizeof f->sum);\n', ''),
    ('floor.c', '!f->rounds || !f->armed[1]', '!f->rounds'),
    ('rover.c', '        send_eyes(r);\n', ''),
    ('rover.c', '.battery_mv = board_battery_mv()', '.battery_mv = 0'),
    ('rover.c', '        send_ranges(r, PORT_PI, now);\n', '        send_ranges(r, PORT_RADIO, now);\n'),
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
        drive, whole = [folder / 'link.c', folder / 'drive.c'], [folder / 'sensing.c', folder / 'floor.c', folder / 'rover.c', ROOT / 'test/bench.c']
        rules = name in ('link.h', 'link.c', 'drive.h', 'drive.c')
        sources, arguments = (drive + [ROOT / 'test/test.c'], ['4', '100000']) if rules else (drive + whole + [ROOT / 'test/test_rover.c'], [])
        build = subprocess.run(['gcc', '-std=c11', '-O1', '-DFIRST_ONLY=1', *['-fsanitize=address'] * rules, f'-I{folder}', f'-I{ROOT / "test"}', *sources,
                                '-o', folder / 'test'], capture_output=True, text=True)
        if build.returncode:
            return f'does not compile: {name}: {old!r}: ' + build.stderr[:300]
        try:
            run = subprocess.run([folder / 'test', *arguments], capture_output=True, timeout=60)
        except subprocess.TimeoutExpired:
            return None
        return f'NOT NOTICED: {name}: {old!r} -> {new!r}' if run.returncode == 0 else None


if __name__ == '__main__':
    with ThreadPoolExecutor(3) as pool:
        first, last = (list(map(int, sys.argv[1:])) + [0, len(BUGS)][len(sys.argv) - 1:])[:2]
        chosen = range(len(BUGS))[first:last]
        problems = [p for p in pool.map(survives, chosen) if p]
    print('\n'.join(problems))
    print(f'{len(chosen) - len(problems)} of {len(chosen)} bugs noticed')
    sys.exit(bool(problems))
