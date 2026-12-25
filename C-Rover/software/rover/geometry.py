"""Poses are arrays (x, y, heading)."""
import numpy as np


def wrap(a):
    return (a + np.pi) % (2 * np.pi) - np.pi


def compose(a, b):
    c, s = np.cos(a[2]), np.sin(a[2])
    return np.array([a[0] + c * b[0] - s * b[1], a[1] + s * b[0] + c * b[1], wrap(a[2] + b[2])])


def inverse(a):
    c, s = np.cos(a[2]), np.sin(a[2])
    return np.array([-c * a[0] - s * a[1], s * a[0] - c * a[1], -a[2]])


def transform(pose, pts):
    c, s = np.cos(pose[2]), np.sin(pose[2])
    return np.stack([pose[0] + c * pts[..., 0] - s * pts[..., 1],
                     pose[1] + s * pts[..., 0] + c * pts[..., 1]], axis=-1)
