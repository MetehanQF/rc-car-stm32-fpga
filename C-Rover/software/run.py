"""Starts the simulator: python3 run.py, then open the address it prints."""
import os

os.environ.setdefault('OPENBLAS_NUM_THREADS', '1')
import argparse

from web.server import serve

if __name__ == '__main__':
    p = argparse.ArgumentParser(description='Rover simulator')
    p.add_argument('--host', default='127.0.0.1', help='address to listen on (default: this computer only)')
    p.add_argument('--port', type=int, default=8090)
    p.add_argument('--room', type=int, default=7, help='room number; the same number is always the same room')
    a = p.parse_args()
    server = serve(a.host, a.port, a.room)
    print(f'Rover simülatörü: http://{a.host}:{a.port}   (kapatmak için Ctrl+C)', flush=True)
    try:
        server.serve_forever()
    except KeyboardInterrupt:
        pass
