"""The real STM32 driving logic in the simulated car, with somebody holding the controller.

Compiled from the firmware's own source: STM32_LOGIC, or ~/rc-car-stm32-fpga."""
import ctypes
import functools
import os
import subprocess
import tempfile
from pathlib import Path

from rover.stm32 import crc16

LOGIC = Path(os.environ.get('STM32_LOGIC', Path.home() / 'rc-car-stm32-fpga/C-Rover/firmware/stm32/logic'))


@functools.cache
def library():
    with tempfile.TemporaryDirectory() as folder:
        out = Path(folder) / 'board.so'
        subprocess.run(['gcc', '-std=c11', '-O2', '-Wall', '-Wextra', '-Werror', '-shared', '-fPIC', f'-I{LOGIC}',
                        Path(__file__).with_name('stm32.c'), LOGIC / 'link.c', LOGIC / 'drive.c', '-o', out], check=True)
        c = ctypes.CDLL(str(out))
    c.board_new.restype = c.board_sent.restype = ctypes.c_void_p
    for f in (c.board_free, c.board_sent, c.board_sent_length, c.board_state, c.board_left, c.board_right):
        f.argtypes = [ctypes.c_void_p]
    c.board_controller.argtypes = [ctypes.c_void_p, ctypes.c_char_p]
    c.board_run.argtypes = [ctypes.c_void_p, ctypes.c_char_p, ctypes.c_uint, ctypes.c_uint, ctypes.c_bool]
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
        self.pi_to_board = self.board_to_pi = True      # the two wires

    def __del__(self):
        self.c.board_free(self.b)

    def write(self, data):
        if self.pi_to_board:
            self.incoming += data

    def read(self):
        data, self.outgoing = self.outgoing, b''
        return data

    def run(self, ms):
        if self.controller is not None:
            k = self.controller
            switches = k['speed'] | (2 << 3 | 1 << 6 if k['auto'] else 0) | k['stop'] << 7
            body = b'K,%d,0,%d,%d,0,%d,0' % (self.sequence, k['throttle'], k['steering'], switches)
            self.sequence = (self.sequence + 1) % 65536
            self.c.board_controller(self.b, b'%s*%04X\n' % (body, crc16(body)))
        data, self.incoming = self.incoming, b''
        self.c.board_run(self.b, data, len(data), ms, self.emergency)
        if self.board_to_pi:
            self.outgoing += ctypes.string_at(self.c.board_sent(self.b), self.c.board_sent_length(self.b))

    def restart(self):
        self.c.board_free(self.b)
        self.b = self.c.board_new()

    @property
    def state(self):
        return self.c.board_state(self.b)

    @property
    def wheels(self):
        return self.c.board_left(self.b) / 1000, self.c.board_right(self.b) / 1000
