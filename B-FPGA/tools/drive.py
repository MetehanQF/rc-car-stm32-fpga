"""Drive the FPGA from the PC keyboard, standing in for the joystick ESP32.

Sends the same "x,y\\n" lines (0..4095, 2048 = centre) at 10 Hz over a serial
port: either the vehicle ESP32 running firmware/esp32/usb_bridge, or a 3.3 V USB-TTL
adapter wired straight to the FPGA RX pin.

    pip install pyserial
    python tools/drive.py COM5

Keys:  w/s throttle up/down   a/d steer left/right   c centre steering
       space STOP             q quit (motors stop by watchdog within 300 ms)
"""
import argparse
import msvcrt
import sys
import time

import serial

STEP = 0.1          # one key press = 10 % of stick travel
PERIOD = 0.1        # 10 Hz, same as the joystick ESP32


def to_raw(v):
    return max(0, min(4095, round(2048 + v * 2047)))


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("port", help="e.g. COM5")
    ap.add_argument("--baud", type=int, default=115200)
    args = ap.parse_args()

    ser = serial.Serial(args.port, args.baud, timeout=0)
    time.sleep(2.0)                  # opening the port resets an ESP32 DevKit
    ser.reset_input_buffer()

    throttle = steer = 0.0
    print(__doc__.split("Keys:")[1])
    try:
        while True:
            while msvcrt.kbhit():
                k = msvcrt.getwch().lower()
                if k == "w":
                    throttle = min(1.0, throttle + STEP)
                elif k == "s":
                    throttle = max(-1.0, throttle - STEP)
                elif k == "d":
                    steer = min(1.0, steer + STEP)
                elif k == "a":
                    steer = max(-1.0, steer - STEP)
                elif k == "c":
                    steer = 0.0
                elif k == " ":
                    throttle = steer = 0.0
                elif k == "q":
                    return
            x, y = to_raw(steer), to_raw(throttle)
            ser.write(f"{x},{y}\n".encode())
            # anything the bridge echoes back from the FPGA side
            echo = ser.read(ser.in_waiting or 0)
            sys.stdout.write(f"\rthrottle {throttle:+.1f}  steer {steer:+.1f}  "
                             f"-> {x:4d},{y:4d}   ")
            if echo:
                sys.stdout.write(echo.decode(errors="replace").strip()[-30:])
            sys.stdout.flush()
            time.sleep(PERIOD)
    finally:
        ser.write(b"2048,2048\n")
        ser.close()
        print("\nstopped")


if __name__ == "__main__":
    main()
