"""Stands in for rpicam-vid: python3 -m sim.watch <socket> writes the virtual camera's pictures to standard output."""
import os
import socket
import sys

s = socket.socket(socket.AF_UNIX)
s.connect(sys.argv[1])
while data := s.recv(65536):
    os.write(1, data)
