'use strict';
/* Makes the room's shape out of the map, apart from the page (a worker): on a phone this takes a tenth of a second, and
   the picture would stand still for as long. Asked with { job, map, heights, hold, places, deep }, it answers with what is to be drawn. */
let tilt = 0, sharpness = 0;
const turn = ([x, y], a) => [x * Math.cos(a) - y * Math.sin(a), x * Math.sin(a) + y * Math.cos(a)];

/* Each value becomes the average of itself and its neighbours, the nearer the more. */
function smooth(f, w, h) {
  for (const [step, count, lines, jump] of [[1, w, h, w], [w, h, w, 1]]) {
    for (let l = 0; l < lines; l++) {
      let before = 0;
      for (let i = 0, k = l * jump; i < count; i++, k += step) {
        const here = f[k];
        f[k] = (before + 2 * here + (i < count - 1 ? f[k + step] : 0)) / 4;
        before = here;
      }
    }
  }
}

/* The shape of `mask`, one number for each cell, with its stairs smoothed away, as convex polygons and the edges around them (two points,
   which way the side faces at each, and a number for each that the next edge shares), in metres.
   It never loses a cell: one standing alone gets a dot. */
function outline(map, mask, level, dots) {
  let c0 = map.w, c1 = -1, r0 = map.h, r1 = -1;             // only as much of the map as it fills
  for (let r = 0, k = 0; r < map.h; r++) for (let c = 0; c < map.w; c++, k++) if (mask[k]) { if (c < c0) c0 = c; if (c > c1) c1 = c; if (r < r0) r0 = r; r1 = r; }
  if (c1 < 0) return { flat: [], edges: [] };
  c0 -= 3; r0 -= 3; c1 += 3; r1 += 3;                       // smoothing spreads it that far
  const w = c1 - c0 + 1, h = r1 - r0 + 1, W = w + 2, H = h + 2, f = new Float32Array(W * H), flat = [], edges = [];
  const X = c => map.x + (c + c0) * map.res, Y = r => map.y + (r + r0) * map.res, at = (c, r) => { const x = c + c0, y = r + r0; return x >= 0 && x < map.w && y >= 0 && y < map.h && mask[y * map.w + x]; };
  const box = (c0, r0, c1, r1) => flat.push([X(c0), Y(r0), X(c1), Y(r0), X(c1), Y(r1), X(c0), Y(r1)]);
  for (let r = 0; r < h; r++) for (let c = 0; c < w; c++) if (at(c, r)) f[(r + 1) * W + c + 1] = 1;
  for (let i = 0; i < 3; i++) smooth(f, W, H);
  const outward = (x, y) => {                               // which way the shape's side faces there
    const c = Math.min(Math.floor(x), W - 2), r = Math.min(Math.floor(y), H - 2), i = x - c, j = y - r;
    const slope = (c, r) => [(f[r * W + Math.max(c - 1, 0)] - f[r * W + Math.min(c + 1, W - 1)]), (f[Math.max(r - 1, 0) * W + c] - f[Math.min(r + 1, H - 1) * W + c])];
    const [a, b, d, e] = [slope(c, r), slope(c + 1, r), slope(c, r + 1), slope(c + 1, r + 1)];
    return [0, 1].map(k => (a[k] * (1 - i) + b[k] * i) * (1 - j) + (d[k] * (1 - i) + e[k] * i) * j);
  };
  const corners = [[0, 0], [1, 0], [1, 1], [0, 1]];
  for (let r = 0; r < H - 1; r++) {
    for (let c = 0, run = 0; c < W; c++) {                  // whole squares in a row are drawn as one, a little over the next so that no seam shows
      const k = r * W + c, last = c === W - 1;
      const n = last ? 0 : (f[k] >= level) + (f[k + 1] >= level) + (f[k + W] >= level) + (f[k + W + 1] >= level);
      if (n === 4) { run++; continue; }
      if (run) { box(c - run - 0.55, r - 0.55, c - 0.45, r + 0.55); run = 0; }
      if (!n) continue;
      const v = [f[k], f[k + 1], f[k + W + 1], f[k + W]], inside = v.map(x => x >= level);
      const p = [], ways = [], leaves = [], names = [], sides = [2 * k, 2 * k + 3, 2 * (k + W), 2 * k + 1];      // a number for each line between two cells
      const point = (x, y) => { p.push(X(c + x - 0.5), Y(r + y - 0.5)); ways.push(...outward(c + x, r + y)); };
      for (let k = 0; k < 4; k++) {
        const [ax, ay] = corners[k], [bx, by] = corners[(k + 1) % 4], a = v[k], b = v[(k + 1) % 4];
        if (inside[k]) { point(ax, ay); names.push(-1); }
        if (inside[k] !== inside[(k + 1) % 4]) { const s = (level - a) / (b - a); if (inside[k]) leaves.push(p.length); point(ax + s * (bx - ax), ay + s * (by - ay)); names.push(sides[k]); }
      }
      flat.push(p);
      for (const i of leaves) edges.push([p, ways].flatMap(a => [a[i], a[i + 1], a[(i + 2) % p.length], a[(i + 3) % p.length]]).concat(names[i / 2], names[(i / 2 + 1) % names.length]));
    }
  }
  if (dots) for (let r = 0; r < h; r++) for (let c = 0; c < w; c++) {
    if (f[(r + 1) * W + c + 1] < level + 0.02 && at(c, r)) {
      const p = [];
      for (let k = 0; k < 10; k++) p.push(X(c + 0.5 + 0.8 * Math.cos(k * Math.PI / 5)), Y(r + 0.5 + 0.8 * Math.sin(k * Math.PI / 5)));
      flat.push(p);
      for (let k = 0; k < 20; k += 2) edges.push([k, k + 1, k + 2, k + 3].map(i => p[i % 20]).concat([k / 2, k / 2 + 1].flatMap(i => [Math.cos(i * Math.PI / 5), Math.sin(i * Math.PI / 5)]), -2 - (r * w + c) * 10 - k / 2, -2 - (r * w + c) * 10 - (k / 2 + 1) % 10));
    }
  }
  return { flat, edges };
}

/* How far to turn the map so that most of its walls run straight up or across. */
function straighten(walls, res) {
  if (walls.length < 60) return;
  const few = walls.length > 1200 ? walls.filter((_, i) => i % Math.ceil(walls.length / 1200) === 0) : walls, bins = new Uint16Array(8192);
  const score = a => {                                      // walls that run straight fill few rows or columns, and those well
    const c = Math.cos(a), s = Math.sin(a);
    let sum = 0;
    for (const [x, y] of [[c, s], [-s, c]]) {
      bins.fill(0);
      for (const p of few) sum += 2 * bins[4096 + Math.round((p[0] * x + p[1] * y) / res) & 8191]++ + 1;
    }
    return sum;
  };
  let best = tilt, top = score(tilt) * (sharpness ? 1.25 : 1);         // once straight, it does not wander
  for (let d = -45; d < 45; d++) { const a = d * Math.PI / 180, n = score(a); if (n > top) { top = n; best = a; } }
  if (best !== tilt || !sharpness) { sharpness = 1; tilt = best; }
}

/* How much wall is around each spot of the floor, for the shade in the corners. */
function closeness(cells, m) {
  const pad = 8, w = m.w + 2 * pad, h = m.h + 2 * pad, f = new Float32Array(w * h);
  cells.forEach((c, i) => { if (c > 1) f[(Math.floor(i / m.w) + pad) * w + i % m.w + pad] = 1; });
  for (let i = 0; i < 9; i++) smooth(f, w, h);
  return { data: Uint8Array.from(f, v => Math.min(255, 255 * v * 1.6)), w, h, x: m.x - pad * m.res, y: m.y - pad * m.res, res: m.res };
}

/* Triangles, six numbers a corner: place and the way it faces. */
function triangles({ flat, edges }, tall) {
  const v = [];
  for (const p of flat) for (let i = 2; i < p.length / 2 - 0.5; i++) for (const k of [0, i - 1, i]) v.push(p[2 * k], p[2 * k + 1], tall, 0, 0, 1);
  if (tall) for (const [x0, y0, x1, y1, ax, ay, bx, by] of edges) {
    const a = [x0, y0, 0, ax, ay, 0], b = [x1, y1, 0, bx, by, 0], c = [x1, y1, tall, bx, by, 0], d = [x0, y0, tall, ax, ay, 0];
    v.push(...a, ...b, ...c, ...a, ...c, ...d);
  }
  return new Float32Array(v);
}

const FINE = 0.035;                                         // finer than the map's cells by more than their diagonal: none is missed

/* The map again, in cells that run along the walls instead of along the way the car happened to look at the start. */
function straightened(cells, map, [u0, u1, v0, v1]) {
  const w = Math.ceil((u1 - u0) / FINE) + 4, h = Math.ceil((v1 - v0) / FINE) + 4, x = u0 - 2 * FINE, y = v0 - 2 * FINE;
  const out = new Uint8Array(w * h), c = Math.cos(tilt), s = Math.sin(tilt);
  for (let r = 0; r < h; r++) for (let q = 0; q < w; q++) {
    const u = x + (q + 0.5) * FINE, v = y + (r + 0.5) * FINE;
    const col = Math.floor((u * c - v * s - map.x) / map.res), row = Math.floor((u * s + v * c - map.y) / map.res);
    if (col >= 0 && col < map.w && row >= 0 && row < map.h) out[r * w + q] = cells[row * map.w + col];
  }
  return { cells: out, w, h, x, y, res: FINE };
}

/* Walls without the laser's trembling: a cell belongs to one when most of its neighbours along the wall do. Whatever is
   left over stays as it was, unless it lies right beside. */
function calmed(map) {
  const { w, h } = map, wall = map.cells.map(c => +(c === 2)), long = new Uint8Array(w * h), SPAN = 6;
  for (const [step, count, lines, jump] of [[1, w, h, w], [w, h, w, 1]]) for (let l = 0; l < lines; l++) {
    let sum = 0;
    for (let i = 0; i < Math.min(SPAN, count); i++) sum += wall[l * jump + i * step];
    for (let i = 0; i < count; i++) {
      if (i + SPAN < count) sum += wall[l * jump + (i + SPAN) * step];
      if (i - SPAN - 1 >= 0) sum -= wall[l * jump + (i - SPAN - 1) * step];
      if (sum > SPAN) long[l * jump + i * step] = 1;
    }
  }
  const all = long.slice();
  wall.forEach((on, k) => {
    if (!on || long[k]) return;
    const r = Math.floor(k / w), c = k % w;
    for (let j = Math.max(r - 2, 0); j <= Math.min(r + 2, h - 1); j++) for (let i = Math.max(c - 2, 0); i <= Math.min(c + 2, w - 1); i++) if (long[j * w + i]) return;
    all[k] = 1;
  });
  return { all, long };
}

/* The floor that belongs to each named place: from there as far as a doorway, which is narrower than a room. */
function rooms(map, long, places) {
  if (!places.length) return [];
  const { w, h } = map, n = w * h, away = new Uint16Array(n).fill(9999), DOOR = Math.round(0.46 / FINE) * 3, near = [];
  long.forEach((on, k) => { if (on) away[k] = 0; });
  for (let r = 0, k = 0; r < h; r++) for (let c = 0; c < w; c++, k++) {                   // distances, there and back
    let d = away[k];
    if (c) d = Math.min(d, away[k - 1] + 3);
    if (r) { d = Math.min(d, away[k - w] + 3); if (c) d = Math.min(d, away[k - w - 1] + 4); if (c < w - 1) d = Math.min(d, away[k - w + 1] + 4); }
    away[k] = d;
  }
  for (let r = h - 1, k = n - 1; r >= 0; r--) for (let c = w - 1; c >= 0; c--, k--) {
    let d = away[k];
    if (c < w - 1) d = Math.min(d, away[k + 1] + 3);
    if (r < h - 1) { d = Math.min(d, away[k + w] + 3); if (c < w - 1) d = Math.min(d, away[k + w + 1] + 4); if (c) d = Math.min(d, away[k + w - 1] + 4); }
    away[k] = d;
  }
  const core = k => map.cells[k] === 1 && away[k] > DOOR, owner = new Uint8Array(n), beside = [1, -1, w, -w], held = new Set();
  const flood = (from, own) => {
    const list = [from];
    owner[from] = own;
    while (list.length) {
      const k = list.pop();
      for (const b of beside) if (!owner[k + b] && k + b >= 0 && k + b < n && core(k + b)) { owner[k + b] = own; list.push(k + b); }
    }
  };
  places.slice(0, 200).forEach(({ x, y }, i) => {
    const [u, v] = turn([x, y], -tilt), c = Math.floor((u - map.x) / FINE), r = Math.floor((v - map.y) / FINE), REACH = Math.round(0.8 / FINE);
    let best = Infinity, at = -1;
    for (let j = Math.max(r - REACH, 0); j <= Math.min(r + REACH, h - 1); j++) for (let q = Math.max(c - REACH, 0); q <= Math.min(c + REACH, w - 1); q++) {
      const d = (j - r) ** 2 + (q - c) ** 2;
      if (d < best && core(j * w + q)) { best = d; at = j * w + q; }
    }
    if (at >= 0 && !owner[at]) { flood(at, i + 1); held.add(i); }
  });
  for (let k = 0; k < n; k++) if (!owner[k] && core(k)) flood(k, 255);                   // rooms without a name keep theirs
  let edge = [];
  for (let k = 0; k < n; k++) if (owner[k]) edge.push(k);
  for (let step = 0; step < 0.75 / FINE; step++) {
    const next = [];
    for (const k of edge) for (const b of beside) if (k + b >= 0 && k + b < n && !owner[k + b] && map.cells[k + b] && !long[k + b]) { owner[k + b] = owner[k]; next.push(k + b); }
    edge = next;
  }
  return [...held].map(i => ({ id: places[i].id, mask: owner.map(o => o === i + 1 ? 1 : 0) }));
}

/* The edges joined into closed lines, without the points that lie on a straight one: for the map from above, which is filled as
   a whole. A wall of a hundred cells becomes a handful of points. */
function lines(edges) {
  const from = new Map(edges.map(e => [e[8], e])), corners = [], counts = [];
  for (const first of edges) {
    if (!from.has(first[8])) continue;
    const loop = [];
    for (let e = first; e; e = from.get(e[9])) { from.delete(e[8]); loop.push([e[0], e[1]]); }
    if (loop.length < 3) continue;
    const kept = [loop[0]];
    for (let a = 0, b = 2; b <= loop.length; b++) {
      const p = loop[a], q = loop[b % loop.length], dx = q[0] - p[0], dy = q[1] - p[1], l = Math.hypot(dx, dy) || 1e-9;
      let straight = b - a < 60;
      for (let i = a + 1; straight && i < b; i++) straight = Math.abs((loop[i][0] - p[0]) * dy - (loop[i][1] - p[1]) * dx) / l < 0.004;
      if (!straight) { a = b - 1; kept.push(loop[a]); }
    }
    if (kept.length < 3) continue;
    corners.push(...kept.flat()); counts.push(kept.length);
  }
  return { corners: new Float32Array(corners), counts: Uint16Array.from(counts) };
}

/* Back from the straight frame into the car's own. */
function turnBack({ flat, edges }) {
  const c = Math.cos(tilt), s = Math.sin(tilt), spin = (p, end) => { for (let i = 0; i < end; i += 2) [p[i], p[i + 1]] = [p[i] * c - p[i + 1] * s, p[i] * s + p[i + 1] * c]; };
  flat.forEach(p => spin(p, p.length));
  edges.forEach(e => spin(e, 8));
}

onmessage = async ({ data: { job, map, heights, hold, places, deep } }) => {
  if (!map) { tilt = sharpness = 0; return postMessage({ job }); }
  const bytes = Uint8Array.from(atob(map.cells), c => c.charCodeAt(0));
  const cells = new Uint8Array(await new Response(new Blob([bytes]).stream().pipeThrough(new DecompressionStream('deflate'))).arrayBuffer());
  const middle = i => [map.x + (i % map.w + 0.5) * map.res, map.y + (Math.floor(i / map.w) + 0.5) * map.res];
  const walls = [];
  cells.forEach((c, i) => { if (c === 2) walls.push(middle(i)); });
  if (!hold) straighten(walls, map.res);
  let u0 = Infinity, u1 = -Infinity, v0 = Infinity, v1 = -Infinity;
  cells.forEach((c, i) => {
    if (!c) return;
    const [u, v] = turn(middle(i), -tilt);
    u0 = Math.min(u0, u); u1 = Math.max(u1, u); v0 = Math.min(v0, v); v1 = Math.max(v1, v);
  });
  const bounds = [u0, u1, v0, v1], fine = straightened(cells, map, bounds), { all, long } = calmed(fine), moved = [];
  const shaped = (mask, level, dots, tall) => {
    const shape = outline(fine, mask, level, dots);
    turnBack(shape);
    const area = { ...lines(shape.edges), tall };
    moved.push(area.corners.buffer, area.counts.buffer);
    if (deep) { area.solid = triangles(shape, tall); moved.push(area.solid.buffer); }
    return area;
  };
  const areas = { floor: shaped(fine.cells, 0.45, false, heights.floor), wall: shaped(all, 0.27, true, heights.wall), low: shaped(fine.cells.map(c => +(c === 3)), 0.27, true, heights.low), drop: shaped(fine.cells.map(c => +(c === 4)), 0.4, true, heights.drop) };
  const tints = rooms(fine, long, places || []).map(({ id, mask }) => ({ id, ...shaped(mask, 0.5, false, 0) }));
  const around = deep && closeness(cells, map);
  if (deep) moved.push(around.data.buffer);
  postMessage({ job, tilt, bounds, areas, tints, around }, moved);
};
