"""The camera, as a stream of JPEG pictures from a program such as rpicam-vid. It runs only while somebody is
watching, and is started again when it dies."""
import subprocess
import threading
import time

# The camera is mounted upside down (C-Rover/docs/yapilacaklar.md), hence the rotation.
RPICAM = ['rpicam-vid', '-t', '0', '-n', '--codec', 'mjpeg', '--quality', '60', '--width', '960', '--height', '540',
          '--framerate', '15', '--rotation', '180', '--flush', '-o', '-']
NOBODY_WATCHES = 5.0        # seconds without a request until it is switched off
RETRY = 3.0
LARGEST = 4_000_000


class Camera:
    def __init__(self, command=RPICAM):
        self.command = command
        self.state = 'off'                      # off, starting, on, missing
        self._news = threading.Condition()
        self._number, self._picture = 0, None
        self._wanted = -1e9
        self._thread = self._process = None

    @property
    def number(self):
        return self._number

    def picture(self, after=0, wait=5.0):
        """(number, JPEG) of a picture newer than number `after`, or None when there is none in time."""
        with self._news:
            self._wanted = time.monotonic()
            if self._thread is None:
                self._thread = threading.Thread(target=self._run, daemon=True)
                self._thread.start()
            self._news.wait_for(lambda: self._picture and self._number != after, wait)
            self._wanted = time.monotonic()
            return (self._number, self._picture) if self._picture and self._number != after else None

    def close(self):
        if self._process and self._process.poll() is None:
            self._process.kill()
            self._process.wait()

    def _idle(self):
        return time.monotonic() - self._wanted > NOBODY_WATCHES

    def _run(self):
        while True:
            if self.state != 'missing':
                self.state = 'starting'
            try:
                with subprocess.Popen(self.command, stdout=subprocess.PIPE, stderr=subprocess.DEVNULL, stdin=subprocess.DEVNULL) as process:
                    self._process = process
                    try:
                        self._pictures(process.stdout)
                    finally:
                        process.kill()
            except OSError:
                pass
            with self._news:
                self._picture = None
                if self._idle():
                    self.state, self._thread = 'off', None
                    return
                self.state = 'missing'
            time.sleep(RETRY)

    def _pictures(self, stream):
        data = b''
        while not self._idle():
            more = stream.read1(65536)
            if not more:
                return
            data += more
            while (end := data.find(b'\xff\xd9')) >= 0:
                begin = data.find(b'\xff\xd8')
                if 0 <= begin < end:
                    with self._news:
                        self._number, self._picture = self._number + 1, data[begin:end + 2]
                        self.state = 'on'
                        self._news.notify_all()
                data = data[end + 2:]
            if len(data) > LARGEST:
                return
