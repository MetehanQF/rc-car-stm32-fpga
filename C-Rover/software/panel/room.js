'use strict';
/* Makes the room's shape out of the map, apart from the page (a worker): on a phone this takes a tenth of a second, and
   the picture would stand still for as long. Asked with { map, heights, hold }, it answers with what is to be drawn. */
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

/* The shape of `mask` with its stairs smoothed away, as convex polygons and the edges around them (two points and
   which way the side faces at each), in metres.
   It never loses a cell: one standing alone gets a dot. */
function outline(map, mask, level, dots) {
  const { w, h } = map;
  const W = w + 2, H = h + 2, at = (c, r) => mask[r * w + c] && c >= 0 && c < w && r >= 0 && r < h ? 1 : 0;
  const f = new Float32Array(W * H), flat = [], edges = [];
  const X = c => map.x + c * map.res, Y = r => map.y + r * map.res;
  const box = (c0, r0, c1, r1) => flat.push([X(c0), Y(r0), X(c1), Y(r0), X(c1), Y(r1), X(c0), Y(r1)]);
  for (let r = -1; r <= h; r++) for (let c = -1; c <= w; c++) f[(r + 1) * W + c + 1] = at(c, r);
  for (let i = 0; i < 2; i++) smooth(f, W, H);
  const outward = (x, y) => {                               // which way the shape's side faces there
    const c = Math.min(Math.floor(x), W - 2), r = Math.min(Math.floor(y), H - 2), i = x - c, j = y - r;
    const slope = (c, r) => [(f[r * W + Math.max(c - 1, 0)] - f[r * W + Math.min(c + 1, W - 1)]), (f[Math.max(r - 1, 0) * W + c] - f[Math.min(r + 1, H - 1) * W + c])];
    const [a, b, d, e] = [slope(c, r), slope(c + 1, r), slope(c, r + 1), slope(c + 1, r + 1)];
    return [0, 1].map(k => (a[k] * (1 - i) + b[k] * i) * (1 - j) + (d[k] * (1 - i) + e[k] * i) * j);
  };
  const corners = [[0, 0], [1, 0], [1, 1], [0, 1]];
  for (let r = 0; r < H - 1; r++) {
    for (let c = 0, run = 0; c < W; c++) {                  // whole squares in a row are drawn as one, a little over the next so that no seam shows
      const v = c < W - 1 ? corners.map(([i, j]) => f[(r + j) * W + c + i]) : [0, 0, 0, 0];
      const inside = v.map(x => x >= level), n = inside.filter(Boolean).length;
      if (n === 4) { run++; continue; }
      if (run) { box(c - run - 0.55, r - 0.55, c - 0.45, r + 0.55); run = 0; }
      if (!n) continue;
      const p = [], ways = [], leaves = [];
      const point = (x, y) => { p.push(X(c + x - 0.5), Y(r + y - 0.5)); ways.push(...outward(c + x, r + y)); };
      for (let k = 0; k < 4; k++) {
        const [ax, ay] = corners[k], [bx, by] = corners[(k + 1) % 4], a = v[k], b = v[(k + 1) % 4];
        if (inside[k]) point(ax, ay);
        if (inside[k] !== inside[(k + 1) % 4]) { const s = (level - a) / (b - a); if (inside[k]) leaves.push(p.length); point(ax + s * (bx - ax), ay + s * (by - ay)); }
      }
      flat.push(p);
      for (const i of leaves) edges.push([p, ways].flatMap(a => [a[i], a[i + 1], a[(i + 2) % p.length], a[(i + 3) % p.length]]));
    }
  }
  if (dots) for (let r = 0; r < h; r++) for (let c = 0; c < w; c++) {
    if (at(c, r) && f[(r + 1) * W + c + 1] < level + 0.02) {
      const p = [];
      for (let k = 0; k < 10; k++) p.push(X(c + 0.5 + 0.55 * Math.cos(k * Math.PI / 5)), Y(r + 0.5 + 0.55 * Math.sin(k * Math.PI / 5)));
      flat.push(p);
      for (let k = 0; k < 20; k += 2) edges.push([k, k + 1, k + 2, k + 3].map(i => p[i % 20]).concat([k / 2, k / 2 + 1].flatMap(i => [Math.cos(i * Math.PI / 5), Math.sin(i * Math.PI / 5)])));
    }
  }
  return { flat, edges };
}

/* How far to turn the map so that most of its walls run straight up or across. */
function straighten(walls, res) {
  if (walls.length < 60) return;
  const score = a => {
    let sum = 0;
    for (const axis of [0, 1]) {
      const bins = new Map();
      for (const p of walls) { const k = Math.round(turn(p, -a)[axis] / res); bins.set(k, (bins.get(k) || 0) + 1); }
      for (const n of bins.values()) sum += n * n;
    }
    return sum;
  };
  const few = walls.length > 1500 ? walls.filter((_, i) => i % 2) : walls;
  walls = few;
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

onmessage = async ({ data: { map, heights, hold } }) => {
  if (!map) { tilt = sharpness = 0; return postMessage(null); }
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
  const areas = {}, moved = [];
  for (const [name, mask, level, dots] of [['floor', cells, 0.38, false], ['wall', cells.map(c => c === 2), 0.27, true], ['low', cells.map(c => c === 3), 0.27, true]]) {
    const shape = outline(map, mask, level, dots);
    areas[name] = { corners: new Float32Array(shape.flat.flat()), counts: Uint16Array.from(shape.flat, p => p.length / 2), solid: triangles(shape, heights[name]), tall: heights[name] };
    moved.push(areas[name].corners.buffer, areas[name].counts.buffer, areas[name].solid.buffer);
  }
  const around = closeness(cells, map);
  postMessage({ tilt, bounds: [u0, u1, v0, v1], areas, around }, [...moved, around.data.buffer]);
};
