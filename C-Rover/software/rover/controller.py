"""Local steering: tries a fan of short arcs, drops those that would hit something, takes the best."""
import functools

import numpy as np

from .geometry import wrap
from .params import HALF_L, HALF_W, SCRUB, TRACK, V_MAX

HORIZON, STEPS = 1.2, 8
W_MAX = 1.0                         # turning faster smears the scan and scrubs the tyres
MARGIN = 0.015
BLIND = 2.5                         # price of driving over floor no front sensor has checked
TOUCH = 0.035                       # an outline point this close to an obstacle cell's centre is a hit


def _outline():
    x, y = HALF_L + MARGIN, HALF_W + MARGIN
    a, b = np.linspace(-x, x, 8), np.linspace(-y, y, 8)
    return np.concatenate([np.stack([a, np.full(8, y)], -1), np.stack([a, np.full(8, -y)], -1),
                           np.stack([np.full(8, x), b], -1), np.stack([np.full(8, -x), b], -1)])


OUTLINE = _outline()


@functools.lru_cache(8)
def _fan(limit):
    top = min(0.34, V_MAX - 0.01) * limit
    v, w = np.meshgrid([v for v in (0, 0.07, 0.14, 0.21, 0.28) if v < top] + [top], np.linspace(-W_MAX, W_MAX, 17), indexing='ij')
    v, w = v.ravel(), w.ravel()
    ok = v + np.abs(w) * TRACK * SCRUB / 2 <= V_MAX * 1.02 * limit
    ok &= (v > 0) | (np.abs(w) >= 0.3)                  # slower turns on the spot stall the motors
    return v[ok], w[ok]


TAU = np.linspace(HORIZON / STEPS, HORIZON, STEPS)


def rollout(pose, v, w):
    """Poses along each arc, shape (arcs, steps, 3)."""
    th = pose[2] + w[:, None] * TAU
    mid = pose[2] + w[:, None] * TAU / 2
    chord = v[:, None] * TAU * np.sinc(w[:, None] * TAU / 2 / np.pi)
    return np.stack([pose[0] + chord * np.cos(mid), pose[1] + chord * np.sin(mid), th], -1)


def outline(poses):
    c, s = np.cos(poses[..., 2])[..., None], np.sin(poses[..., 2])[..., None]
    x = poses[..., 0][..., None] + c * OUTLINE[:, 0] - s * OUTLINE[:, 1]
    y = poses[..., 1][..., None] + s * OUTLINE[:, 0] + c * OUTLINE[:, 1]
    return np.stack([x, y], -1)


def clearance(plan, poses):
    """Distance from the outline to the nearest obstacle cell, per pose."""
    return plan.look(plan.dist, outline(poses)).min(-1)


def steer(plan, checked, pose, last, forward_ok=True, caution=1.0, limit=1.0):
    """Best (v, w) towards the goal, or None when every arc is blocked. `checked` tells for points of the floor whether a
    front sensor has looked there.

    caution (0..1) weighs the price of unchecked floor; it fades when the rover is getting nowhere.
    limit (0..1) is the fastest a wheel may turn."""
    v, w = _fan(limit)
    left = np.hypot(*(plan.goal - pose[:2]))
    ok = v <= max(0.07, 0.7 * left)
    if not forward_ok:
        ok &= v == 0
    arcs = rollout(pose, v, w)
    swept = outline(arcs)
    clear = plan.look(plan.dist, swept).min(-1)
    # The three front sensors do not see what is beside the front corners. An arc that swings a corner over
    # floor they never looked at may hit something low, so turning on the spot first is preferred.
    blind = 1 - checked(swept).mean((1, 2))
    now = clearance(plan, pose[None])[0]
    # when the map says we already touch something, any move that does not make it worse is allowed
    ok &= clear.min(1) > min(TOUCH, now - 0.005)
    if not ok.any():
        return None
    end = arcs[:, -1]
    ahead = plan.path[np.searchsorted(plan.along, min(0.45, plan.along[-1]))]
    aim = np.arctan2(ahead[1] - end[:, 1], ahead[0] - end[:, 0])
    near = np.hypot(ahead[0] - end[:, 0], ahead[1] - end[:, 1]) < 0.08
    turn = np.where(near, 0, np.abs(wrap(aim - end[:, 2])))
    togo = plan.look(plan.togo, end[:, :2])
    togo = np.where(np.isfinite(togo), togo, plan.togo_here + 1.0)
    if left < 0.5:                                      # the last stretch is finer than a grid cell
        togo = np.hypot(end[:, 0] - plan.goal[0], end[:, 1] - plan.goal[1])
    score = togo + 0.22 * turn + 0.5 * np.clip(0.10 - clear.min(1), 0, None) / 0.10 \
        + BLIND * caution * blind * (v > 0) + 0.05 * np.abs(w - last[1]) + 0.1 * np.abs(v - last[0])
    score[~ok] = np.inf
    best = int(score.argmin())
    return float(v[best]), float(w[best])


def reverse_ok(plan, pose, v, checked=None):
    """Room to back up for a moment? With `checked`, only over floor that was driven on or looked at: there is no
    sensor for low obstacles at the back."""
    arc = rollout(pose, np.array([v]), np.zeros(1))
    if checked is not None and checked(outline(arc)).mean() < 0.97:
        return False
    return clearance(plan, arc).min() > min(TOUCH, clearance(plan, pose[None])[0] - 0.005)
