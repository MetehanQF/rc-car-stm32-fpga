"""The STM32's real program in the simulated car, with model sensors and somebody holding the controller.

Compiled from the firmware's own source: STM32_FIRMWARE, or firmware/stm32 beside this folder."""
import ctypes
import functools
import os
import subprocess
import tempfile
from pathlib import Path

import numpy as np

from rover.params import FITTED
from rover.stm32 import crc16

FIRMWARE = Path(os.environ.get('STM32_FIRMWARE', Path(__file__).resolve().parents[2] / 'firmware/stm32'))
RADIO, PI = 0, 1
GYRO = 5                                # for break_sensor(); 0..4 are the distance sensors


@functools.cache
def library():
    if not (FIRMWARE / 'test/bench.c').exists():
        raise FileNotFoundError(f'{FIRMWARE} holds no STM32 firmware; set STM32_FIRMWARE')
    with tempfile.TemporaryDirectory() as folder:
        out = Path(folder) / 'board.so'
        subprocess.run(['gcc', '-std=c11', '-O2', '-Wall', '-Wextra', '-Werror', '-shared', '-fPIC', f'-I{FIRMWARE}/logic',
                        f'-I{FIRMWARE}/test', Path(__file__).with_name('stm32.c'), FIRMWARE / 'test/bench.c',
                        *sorted((FIRMWARE / 'logic').glob('*.c')), '-o', out], check=True)
        c = ctypes.CDLL(str(out))
    board, number, yes = ctypes.c_void_p, ctypes.c_int, ctypes.c_bool
    c.board_new.restype = c.board_sent.restype = board
    for name, *arguments in (('free',), ('sent',), ('state',), ('left',), ('right',), ('run', ctypes.c_uint), ('press', yes),
                             ('type', number, ctypes.c_char_p, ctypes.c_uint), ('battery', number),
                             ('turn_rate', ctypes.c_double), ('distance', number, number), ('break', number, yes), ('floor', number, number), ('eye', number, number)):
        getattr(c, 'board_' + name).argtypes = [board, *arguments]
    return c


class Board:
    """Also the port that rover.stm32.Stm32 talks to: write() is heard in the next run(), read() gives what it sent."""
    def __init__(self):
        self.c = library()
        self.b = self.c.board_new()
        self.sequence = 0
        self.incoming = self.outgoing = b''
        # the controller in somebody's hands; None is switched off
        self.controller = dict(throttle=0, steering=0, speed=2, auto=False, stop=False)
        self.emergency = False
        self.battery = 11.8
        self.broken = set()                             # sensors that do not answer
        self.pi_to_board = self.board_to_pi = True      # the two wires
        self.floor = (-1, -1, -1)                       # right, middle, left: 1 floor, 0 none, -1 no sensor
        self.eyes = None                                # what the line sensor's eight eyes take, us, right to left

    def __del__(self):
        self.c.board_free(self.b)

    def write(self, data):
        if self.pi_to_board:
            self.incoming += data

    def read(self):
        data, self.outgoing = self.outgoing, b''
        return data

    def sense(self, turn_rate, ranges):
        """What there is to measure from now on: rad/s, and metres for each fitted sensor."""
        self.c.board_turn_rate(self.b, turn_rate)
        for sensor, r in zip(FITTED, ranges):
            self.c.board_distance(self.b, sensor, round(r * 1000) if np.isfinite(r) else -1)

    def run(self, ms):
        if self.controller is not None:
            k = self.controller
            switches = k['speed'] | (2 << 3 | 1 << 6 if k['auto'] else 0) | k['stop'] << 7
            body = b'K,%d,0,%d,%d,0,%d,0' % (self.sequence, k['throttle'], k['steering'], switches)
            self.sequence = (self.sequence + 1) % 65536
            line = b'%s*%04X\n' % (body, crc16(body))
            self.c.board_type(self.b, RADIO, line, len(line))
        data, self.incoming = self.incoming, b''
        self.c.board_type(self.b, PI, data, len(data))
        self.c.board_press(self.b, self.emergency)
        self.c.board_battery(self.b, round(self.battery * 1000))
        for sensor in range(6):
            self.c.board_break(self.b, sensor, sensor in self.broken)
        for place, there in enumerate(self.floor):
            self.c.board_floor(self.b, place, there)
        for eye, us in enumerate(self.eyes if self.eyes is not None else ()):
            self.c.board_eye(self.b, eye, round(min(us, 60000)))
        count = self.c.board_run(self.b, ms)
        if self.board_to_pi:
            self.outgoing += ctypes.string_at(self.c.board_sent(self.b), count)

    def restart(self):
        self.c.board_free(self.b)
        self.b = self.c.board_new()

    @property
    def state(self):
        return self.c.board_state(self.b)

    @property
    def wheels(self):
        return self.c.board_left(self.b) / 1000, self.c.board_right(self.b) / 1000
