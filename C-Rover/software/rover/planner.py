"""Route planning: cheapest way to the goal over the part of the map seen so far.

Unknown cells may be crossed at a higher price, so the rover heads into unexplored space when that is the
only or clearly the shorter way, and replans as walls appear."""
import numpy as np
from scipy.ndimage import distance_transform_edt
from scipy.sparse import csr_matrix
from scipy.sparse.csgraph import dijkstra

from .grid import RES, SIZE, GridMap

LETHAL = 0.185              # half the vehicle's width plus a little: the centre may not come closer
GOAL_CLEAR = 0.27           # the rover must be able to turn on the goal
GOAL_SHIFT = 0.60           # how far a goal inside an obstacle may be moved


class Plan:
    """Cost-to-go around the rover, the route, and the obstacle distances both were computed from."""

    def __init__(self, r0, c0, dist, togo, path, goal):
        self.r0, self.c0, self.dist, self.togo, self.path, self.goal = r0, c0, dist, togo, path, goal

    def look(self, table, pts):
        r, c = GridMap.cells(pts)
        return table[np.clip(r - self.r0, 0, table.shape[0] - 1), np.clip(c - self.c0, 0, table.shape[1] - 1)]


def plan(grid, pose, goal):
    """Returns (Plan, None) or (None or Plan without a path, reason)."""
    known = grid.known
    rr, cc = GridMap.cells(np.array([pose[:2], goal]))
    rows, cols = np.nonzero(known.any(1))[0], np.nonzero(known.any(0))[0]
    pad = 10
    r0 = max(min(rows[0], rr.min()) - pad, 0)
    r1 = min(max(rows[-1], rr.max()) + pad + 1, SIZE)
    c0 = max(min(cols[0], cc.min()) - pad, 0)
    c1 = min(max(cols[-1], cc.max()) + pad + 1, SIZE)
    window = np.s_[r0:r1, c0:c1]
    occ = grid.obstacles[window]
    dist = distance_transform_edt(~occ) * RES if occ.any() else np.full(occ.shape, 9.0)
    rows, cols = np.indices(occ.shape)

    here = np.hypot(rows - (rr[0] - r0), cols - (cc[0] - c0)) * RES
    passable = dist >= LETHAL
    squeezed = ~passable & (here < 0.30) & (dist >= 0.08)          # let the rover leave a tight spot
    passable |= squeezed
    passable[rr[0] - r0, cc[0] - c0] = True

    off = np.hypot(rows - (rr[1] - r0), cols - (cc[1] - c0)) * RES
    off[dist < GOAL_CLEAR] = np.inf
    g = int(off.argmin())
    if off.flat[g] > GOAL_SHIFT:
        return Plan(r0, c0, dist, None, None, None), 'goal blocked'
    gr, gc = divmod(g, occ.shape[1])
    target = np.asarray(goal, float) if off.flat[g] <= RES else GridMap.centre(gr + r0, gc + c0)

    price = 1 + 6 * np.exp(-(dist - LETHAL) / 0.07)
    price[~known[window]] *= 2
    price[squeezed] = 25
    h, w = occ.shape
    index = np.arange(h * w).reshape(h, w)
    src, dst, cost = [], [], []
    for a, b, length in ((np.s_[:, :-1], np.s_[:, 1:], 1), (np.s_[:-1, :], np.s_[1:, :], 1),
                         (np.s_[:-1, :-1], np.s_[1:, 1:], 2 ** .5), (np.s_[:-1, 1:], np.s_[1:, :-1], 2 ** .5)):
        ok = passable[a] & passable[b]
        src.append(index[a][ok])
        dst.append(index[b][ok])
        cost.append((price[a][ok] + price[b][ok]) * 0.5 * length * RES)
    graph = csr_matrix((np.concatenate(cost), (np.concatenate(src), np.concatenate(dst))), (h * w, h * w))
    togo, pred = dijkstra(graph, directed=False, indices=g, return_predecessors=True)
    node = index[rr[0] - r0, cc[0] - c0]
    if not np.isfinite(togo[node]):
        return Plan(r0, c0, dist, None, None, target), 'no route'
    path = []
    while node >= 0:
        path.append(node)
        node = pred[node]
    pr, pc = np.divmod(np.array(path), w)
    path = GridMap.centre(pr + r0, pc + c0)
    path[-1] = target
    return Plan(r0, c0, dist, togo.reshape(h, w), path, target), None
