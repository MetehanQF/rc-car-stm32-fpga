"""A serial port that never waits. On the car that is Linux's own; elsewhere (walk.py on Windows) pyserial's."""
import os

try:
    import termios
    import tty
except ImportError:
    termios = None


class LinuxPort:
    """Raw bytes; read() returns at once with what is there. Raises OSError when the device is unplugged."""
    def __init__(self, path, baud=115200):
        self.fd = os.open(path, os.O_RDWR | os.O_NOCTTY | os.O_NONBLOCK)
        tty.setraw(self.fd)
        settings = termios.tcgetattr(self.fd)
        settings[4] = settings[5] = getattr(termios, f'B{baud}')
        termios.tcsetattr(self.fd, termios.TCSAFLUSH, settings)

    def read(self):
        try:
            data = os.read(self.fd, 65536)
        except BlockingIOError:
            return b''
        if not data and self._gone():
            raise OSError('the serial device is gone')
        return data

    def _gone(self):
        try:
            termios.tcgetattr(self.fd)
            return False
        except termios.error:
            return True

    def write(self, data):
        try:
            os.write(self.fd, data)
        except BlockingIOError:                 # a lost line is made up for by the next one
            pass

    def close(self):
        os.close(self.fd)


class OtherPort:
    """The same with pyserial, whose errors are OSErrors too."""
    def __init__(self, path, baud=115200):
        import serial
        self.port = serial.Serial(path, baud, timeout=0, write_timeout=1)

    def read(self):
        return self.port.read(65536)

    def write(self, data):
        self.port.write(data)

    def close(self):
        self.port.close()


SerialPort = LinuxPort if termios else OtherPort
