"""The map of a house without the hour of driving: scans from many places, drawn where they were really taken."""
import numpy as np
from scipy.ndimage import label

from rover.geometry import compose, inverse, transform
from rover.grid import GridMap
from rover.params import LIDAR_X


def look(world, pose, rng, beams=500):
    """One scan from standstill, as points in the car's frame."""
    a = np.linspace(-np.pi, np.pi, beams, endpoint=False)
    at = pose[:2] + LIDAR_X * np.array([np.cos(pose[2]), np.sin(pose[2])])
    r = world.cast(np.repeat(at[None], beams, 0), a + pose[2]) + rng.normal(0, 0.012, beams)
    seen = (r < 12) & (rng.random(beams) > 0.02)
    return np.stack([LIDAR_X + r * np.cos(a), r * np.sin(a)], -1)[seen]


def spots(world, start, room=0.40):
    """Places the car can reach from `start` and turn on."""
    clear = world.clearance_map()
    zones, _ = label(clear > 0.30)
    rows, cols = np.nonzero((zones == zones[int(start[1] / 0.05), int(start[0] / 0.05)]) & (clear > room))
    return np.stack([(cols + 0.5) * 0.05, (rows + 0.5) * 0.05], -1)


def survey(world, start, rng, scans=160):
    """The map as the car would have it after driving about, with `start` as its origin."""
    grid, places = GridMap(), spots(world, start)
    for x, y in places[rng.permutation(len(places))[:scans]]:
        pose = np.array([x, y, rng.uniform(-np.pi, np.pi)])
        here, pts = compose(inverse(start), pose), look(world, pose, rng)
        for _ in range(2):
            grid.add_scan(transform(here, np.tile([LIDAR_X, 0], (len(pts), 1))), transform(here, pts))
    return grid
