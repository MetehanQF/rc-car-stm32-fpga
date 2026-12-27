"""Finds where a scan fits on the map: point-to-line ICP against the map's surface points, held to the
predicted pose by a prior so that a featureless direction (a long corridor) stays with the prediction."""
import numpy as np
from scipy.spatial import cKDTree

from .geometry import transform, wrap


class Surface:
    def __init__(self, pts):
        self.pts = pts
        self.tree = cKDTree(pts)
        k = min(6, len(pts))
        d, i = self.tree.query(pts, k=k, distance_upper_bound=0.16)
        ok = np.isfinite(d)
        nb = pts[np.where(ok, i, 0)]
        w = ok.astype(float)[..., None]
        mean = (nb * w).sum(1) / w.sum(1)
        q = (nb - mean[:, None]) * w
        xx, yy, xy = (q[..., 0] ** 2).sum(1), (q[..., 1] ** 2).sum(1), (q[..., 0] * q[..., 1]).sum(1)
        along = 0.5 * np.arctan2(2 * xy, xx - yy)                 # of the line through each point's neighbours
        self.tangent = np.stack([np.cos(along), np.sin(along)], -1)
        self.normal = np.stack([-self.tangent[:, 1], self.tangent[:, 0]], -1)      # across the wall
        middle, off = (xx + yy) / 2, np.hypot((xx - yy) / 2, xy)
        self.is_line = (ok.sum(1) >= 3) & (middle - off < 0.15 * (middle + off))


THIN = 0.28           # metres across: a leg, of a person or of a table


def firm(pts):
    """Which points of a scan, in the order they were measured, belong to something wider than a leg. Somebody who walks ahead of
    the car in a corridor is the only thing there that tells how far it has come, and says: not at all."""
    n = len(pts)
    if n < 60:
        return np.ones(n, bool)
    r = np.hypot(*pts.T)
    step = np.hypot(*(np.roll(pts, -1, 0) - pts).T)                # to the next one
    cut = np.nonzero(step > np.maximum(0.15, 0.05 * r))[0]
    if len(cut) < 2:
        return np.ones(n, bool)
    of = np.zeros(n, int)
    of[(cut + 1) % n] = 1
    of = np.cumsum(of)
    of[of == of[-1]] = of[0] if (cut[-1] + 1) % n else of[-1]      # the scan is a circle
    low, high = np.full((of.max() + 1, 2), np.inf), np.full((of.max() + 1, 2), -np.inf)
    np.minimum.at(low, of, pts)
    np.maximum.at(high, of, pts)
    wide = np.hypot(*(high - low).T)[of] > THIN
    return wide if wide.sum() > 0.4 * n else np.ones(n, bool)


SIGMA = 0.06          # per-beam weight; far above the range noise because neighbouring beams share errors


def match(surface, pts, guess, prior_sigma):
    """pts: scan in the robot frame. Returns (pose, share of beams that landed on a mapped surface)."""
    guess = np.asarray(guess, float)
    pose = guess.copy()
    prior = np.diag(1 / np.square(prior_sigma))
    for cap in (0.35, 0.30, 0.25, 0.20, 0.15, 0.12, 0.10, 0.10):
        world = transform(pose, pts)
        d, i = surface.tree.query(world, distance_upper_bound=cap)
        ok = np.isfinite(d)
        if ok.sum() < 15:
            break
        p, i = world[ok], i[ok]
        diff = p - surface.pts[i]
        lever = np.stack([-(p[:, 1] - pose[1]), p[:, 0] - pose[0]], -1)       # d(point)/d(heading)
        n, t = surface.normal[i], surface.tangent[i]
        corner = ~surface.is_line[i]
        res = np.concatenate([(n * diff).sum(1), (t * diff).sum(1)[corner]])
        jac = np.concatenate([np.column_stack([n, (n * lever).sum(1)]),
                              np.column_stack([t, (t * lever).sum(1)])[corner]])
        w = np.minimum(1, 0.03 / np.maximum(np.abs(res), 1e-9)) / SIGMA ** 2  # Huber
        err = pose - guess
        err[2] = wrap(err[2])
        h = (jac * w[:, None]).T @ jac + prior
        step = np.linalg.solve(h, (jac * w[:, None]).T @ res + prior @ err)
        pose = pose - step
        if cap <= 0.12 and np.abs(step).max() < 1e-4:
            break
    pose[2] = wrap(pose[2])
    d, _ = surface.tree.query(transform(pose, pts), distance_upper_bound=0.10)
    return pose, float(np.isfinite(d).mean()), d
