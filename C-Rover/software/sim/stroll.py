"""Ways through a made-up flat, for whoever walks there: somebody carrying the LiDAR (walk.py), or people beside the car."""
import numpy as np

from rover import planner
from rover.geometry import wrap
from rover.grid import GridMap
from rover.interface import LidarScan

from .sensors import BEAMS, LIDAR_DROPOUT, LIDAR_MAX, LIDAR_MIN, LIDAR_NOISE, SCAN_TIME
from .world import random_house


def true_map(world):
    """The room itself as a map without a mistake, its corner as the origin."""
    clear = world.clearance_map()
    grid = GridMap(0, 0, *clear.shape)
    grid.log[:] = np.where(clear < 0.03, 2.0, -2.0)
    return grid


def way(grid, a, b):
    """Points from a to b, 5 cm apart, or None."""
    plan, problem = planner.plan(grid, np.array([*a, 0.0]), np.asarray(b, float))
    return None if problem else plan.path


def carried_poses(world, start, places, rng, speed=0.6, dt=0.02):
    """Somebody walks to all places and back to the start: the LiDAR's pose every `dt`, swaying as in a hand."""
    grid, at, pose = true_map(world), np.asarray(start[:2], float), np.array(start, float)
    poses = [pose.copy()] * int(1.5 / dt)
    sway, turning = np.zeros(3), 0.0
    for goal in [*places, start[:2]]:
        path = way(grid, at, goal)
        if path is None:
            continue
        done, far = 0, np.concatenate([[0], np.cumsum(np.hypot(*np.diff(path, axis=0).T))])
        walked = 0.0
        while walked < far[-1]:
            ahead = path[min(np.searchsorted(far, walked + 0.5), len(path) - 1)]
            here = path[min(np.searchsorted(far, walked), len(path) - 1)]
            aim = wrap(np.arctan2(*(ahead - here)[::-1]) - pose[2]) if np.hypot(*(ahead - here)) > 0.05 else 0.0
            turning += (np.clip(2.5 * aim, -1.6, 1.6) - turning) * dt / 0.15               # up to 90 degrees a second
            walked += speed * dt * max(0.15, np.cos(np.clip(aim, -1.4, 1.4)))
            sway += -sway * dt / 0.6 + np.array([0.02, 0.02, 0.03]) * np.sqrt(2 * dt / 0.6) * rng.standard_normal(3)
            pose = np.array([*(pose[:2] + (here - pose[:2]) * min(1, dt / 0.12)), pose[2] + turning * dt])
            poses.append(pose + sway)
        at = path[-1]
    return np.array(poses)


def scans(seed, person=True):
    """The scans of such a walk through flat number `seed`, one after the other."""
    world, start, places = random_house(seed)
    for scan, _ in walked(world, start, places, np.random.default_rng([seed, 7]), person):
        yield scan


def walked(world, start, places, rng, person=True, speed=0.6):
    """(scan, true pose at its end). With `person`, the one who carries it stands in its view, half a metre behind."""
    dt = 0.02
    poses = carried_poses(world, start, places, rng, speed, dt)
    every = round(SCAN_TIME / dt)
    angles = -np.arange(BEAMS) * 2 * np.pi / BEAMS
    offsets = (np.arange(BEAMS) + 1 - BEAMS) / BEAMS * SCAN_TIME
    for end in range(every, len(poses), every):
        part = poses[end - every:end + 1]
        at = np.linspace(-SCAN_TIME, 0, every + 1)
        x, y, th = (np.interp(offsets, at, k) for k in (part[:, 0], part[:, 1], np.unwrap(part[:, 2])))
        r = world.cast(np.stack([x, y], -1), th + angles + rng.normal(0, 0.003, BEAMS)) + rng.normal(0, LIDAR_NOISE, BEAMS)
        if person:
            legs = np.abs(wrap(angles - np.pi)) < 0.5
            r = np.where(legs, np.minimum(r, 0.5 + 0.15 * np.sin(end * dt * 6 + angles * 9)), r)
        r[(r < LIDAR_MIN) | (r > LIDAR_MAX) | (rng.random(BEAMS) < LIDAR_DROPOUT)] = np.nan
        yield LidarScan(end * dt, angles, r, offsets), part[-1].copy()
