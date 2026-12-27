"""Route planning: cheapest way to the goal over the part of the map seen so far.

Unknown cells may be crossed at a higher price, so the rover heads into unexplored space when that is the
only or clearly the shorter way, and replans as walls appear."""
import numpy as np
from scipy.ndimage import distance_transform_edt
from scipy.sparse import csr_matrix
from scipy.sparse.csgraph import dijkstra

from .grid import RES, GridMap

LETHAL = 0.185              # half the vehicle's width plus a little: the centre may not come closer
GOAL_CLEAR = 0.27           # the rover must be able to turn on the goal
TOLL = 20                   # price of ground the owner has forbidden, on the way out of it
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
    known, size = grid.known, grid.log.shape
    rr, cc = grid.at(np.array([pose[:2], goal]))
    rows, cols = np.nonzero(known.any(1))[0], np.nonzero(known.any(0))[0]
    pad = 10
    r0 = max(min(rows[0], rr.min()) - pad, 0)
    r1 = min(max(rows[-1], rr.max()) + pad + 1, size[0])
    c0 = max(min(cols[0], cc.min()) - pad, 0)
    c1 = min(max(cols[-1], cc.max()) + pad + 1, size[1])
    window = np.s_[r0:r1, c0:c1]
    rr, cc = rr + grid.r0, cc + grid.c0                             # from here on, cell numbers
    r0, c0 = r0 + grid.r0, c0 + grid.c0
    occ, closed = grid.obstacles[window], grid.forbidden[window]
    off = np.nonzero(closed)
    # carried or driven there by hand, it may leave a forbidden area, by the shortest way
    leaving = len(off[0]) > 0 and np.hypot(off[0] - (rr[0] - r0), off[1] - (cc[0] - c0)).min() * RES < LETHAL
    if len(off[0]) and not leaving:
        occ = occ | closed
    dist = distance_transform_edt(~occ) * RES if occ.any() else np.full(occ.shape, 9.0)
    rows, cols = np.indices(occ.shape)

    here = np.hypot(rows - (rr[0] - r0), cols - (cc[0] - c0)) * RES
    passable = dist >= LETHAL
    squeezed = ~passable & (here < 0.30) & (dist >= 0.08)          # let the rover leave a tight spot
    passable |= squeezed
    passable[rr[0] - r0, cc[0] - c0] = True

    off = np.hypot(rows - (rr[1] - r0), cols - (cc[1] - c0)) * RES
    off[(dist < GOAL_CLEAR) | closed] = np.inf
    g = int(off.argmin())
    if off.flat[g] > GOAL_SHIFT:
        return Plan(r0, c0, dist, None, None, None), 'goal blocked'
    gr, gc = divmod(g, occ.shape[1])
    target = np.asarray(goal, float) if off.flat[g] <= RES else GridMap.centre(gr + r0, gc + c0)

    price = 1 + 6 * np.exp(-(dist - LETHAL) / 0.07)
    price[~known[window]] *= 2
    price[squeezed] = 25
    if leaving:
        price[closed] *= TOLL
    h, w = occ.shape
    # The graph over the passable cells, written down as scipy keeps it: for a whole house, building it out of lists of
    # edges took longer than the search. Each cell's eight neighbours, those that are passable.
    spot = np.flatnonzero(np.pad(passable, 1).ravel())               # with a rim, nobody has a neighbour outside
    number = np.full((h + 2) * (w + 2), -1, np.int32)
    number[spot] = np.arange(len(spot))
    cost = np.pad(price, 1).ravel()
    row = w + 2
    ways = np.array([-row - 1, -row, -row + 1, -1, 1, row - 1, row, row + 1])
    beside = spot[:, None] + ways
    to = number[beside]
    there = to >= 0
    length = np.array([2 ** .5, 1, 2 ** .5, 1, 1, 2 ** .5, 1, 2 ** .5]) * RES * 0.5
    data = ((cost[spot][:, None] + cost[beside]) * length)[there]
    graph = csr_matrix((data, to[there], np.concatenate([[0], np.cumsum(there.sum(1))])), (len(spot), len(spot)))
    place = lambda r, c: number[(r + 1) * row + c + 1]
    aim, node = place(gr, gc), place(rr[0] - r0, cc[0] - c0)
    costs, pred = dijkstra(graph, indices=aim, return_predecessors=True)
    togo = np.full((h + 2) * (w + 2), np.inf)
    togo[spot] = costs
    if not np.isfinite(costs[node]):
        return Plan(r0, c0, dist, None, None, target), 'no route'
    path = []
    while node >= 0:
        path.append(node)
        node = pred[node]
    pr, pc = np.divmod(spot[path], row)
    path = GridMap.centre(pr - 1 + r0, pc - 1 + c0)
    path[-1] = target
    return Plan(r0, c0, dist, togo.reshape(h + 2, w + 2)[1:-1, 1:-1], path, target), None
