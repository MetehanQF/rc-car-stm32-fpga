'use strict';
const $ = id => document.getElementById(id);
const canvas = $('view'), ctx = canvas.getContext('2d');
const css = getComputedStyle(document.documentElement);
const colour = Object.fromEntries(['bg', 'floor', 'grid', 'wall', 'side', 'low', 'accent', 'muted', 'border', 'ok', 'wait', 'bad', 'sans'].map(k => [k, css.getPropertyValue('--' + k).trim()]));
const number = (n, digits) => n.toLocaleString('tr-TR', { minimumFractionDigits: digits, maximumFractionDigits: digits });

// what has to happen before the car can drive itself (rover/car.py)
const HINDRANCES = {
  stm32_missing: ['STM32 bağlı değil', 'Pi, STM32’nin seri portunu açamıyor. Kabloya bak.', 'bad'],
  stm32_silent: ['STM32 susuyor', 'Kartın beslemesine ve seri kabloya bak.', 'bad'],
  emergency: ['Acil stop basılı', 'Araçtaki kırmızı düğmeyi çevirip aç.', 'bad'],
  stopped: ['Kumandada STOP basılı', 'STOP’u bırak, çubukları yarım saniye ortada tut.', 'bad'],
  lidar: ['LiDAR çalışmıyor', 'Araç LiDAR olmadan kendi sürmez. USB kablosuna bak.', 'bad'],
  gyro: ['Jiroskop susuyor', 'Araç jiroskop olmadan kendi sürmez. GY-87’nin kablosuna bak.', 'bad'],
  ranges: ['Mesafe sensörü çalışmıyor', 'Biri bile eksikse araç kendi sürmez. Hangisi olduğu aracın çiziminde yazıyor.', 'bad'],
  calibrating: ['Hazırlanıyor', 'Jiroskop sıfırlanıyor. Aracı kıpırdatma.', 'wait'],
  release_sticks: ['Kumanda bekleniyor', 'Kumandayı aç ve çubukları yarım saniye ortada tut.', 'wait'],
  switch: ['Kumanda sürüyor', 'Aracın kendi sürmesi için kumandada MOD’u OTONOM yap, OTONOM anahtarını kapatıp aç.', 'wait'],
  phone: ['Telefon sürüyor', 'Araç ancak kumanda açıkken kendi sürer.', 'wait'],
  no_link: ['Kumanda bağlı değil', 'Araç ancak kumanda açıkken kendi sürer.', 'wait'],
};
const STATES = {
  calibrating: HINDRANCES.calibrating,
  idle: ['Hazır', 'Haritadan bir hedef seç.', 'ok'],
  driving: ['Hedefe gidiyor', 'Yeni bir şey gördükçe yolunu yeniden hesaplar.', 'ok'],
  arrived: ['Hedefe ulaştı', 'Yeni bir hedef seçebilirsin.', 'ok'],
  unreachable: ['Yol yok', 'Araç hedefe giden, sığabileceği bir yol bulamadı.', 'bad'],
  stuck: ['Sıkıştı', 'Uzun süre ilerleyemediği için durdu. Başka bir hedef dene.', 'bad'],
  lost: ['Yerini kaybetti', 'LiDAR’ın gördüğü haritaya uymuyor. Haritayı silip yeniden başlat.', 'bad'],
};
const PARTS = { stm32: 'STM32', lidar: 'LiDAR', gyro: 'Jiroskop', ranges: 'Mesafe sensörleri' };
const CAMERA = { off: ['kapalı', ''], starting: ['açılıyor', 'wait'], on: ['çalışıyor', 'ok'], missing: ['görüntü yok', 'bad'], none: ['takılı değil', ''] };
const PROBLEMS = { calibrating: 'Araç hazırlanıyor, birkaç saniye sonra dene.', lost: 'Araç yerini kaybetti. Önce haritayı sil.', 'outside the map': 'Orası haritanın dışında.' };
const BATTERY_LOW = 10.2, BATTERY_FULL = 12.6, BATTERY_EMPTY = 9.6;          // three cells

let s = null, shape = null, map = null, chosen = null, heard = 0, noteTimer = 0;

async function send(command) {
  try {
    const r = await fetch('/command', { method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify(command) });
    if (r.ok) return true;
    if (r.status === 401) return location.reload();
    note(PROBLEMS[(await r.json()).error] || 'Araç bu komutu kabul etmedi.');
  } catch { note('Komut araca ulaşmadı.'); }
  return false;
}

function note(text, ms = 4000) {
  clearTimeout(noteTimer);
  $('hint').textContent = text;
  $('hint').hidden = !text || chosen !== null;
  if (text) noteTimer = setTimeout(() => { $('hint').hidden = true; }, ms);
}

/* ---- the map: the car's own frame in metres, x (where it looked at the start) up, y to the left ----
   On the screen it is turned by `tilt`, so that the room's walls stand straight. */
const still = matchMedia('(prefers-reduced-motion: reduce)');
let tilt = 0, sharpness = 0, bounds = null, areas = null, pose = null, eye = null, trail = [], stale = true, asked = 0;
let solid = null, wheels = [0, 0];                          // solid: whether the room is shown in 3D; null where that cannot be
const layer = document.createElement('canvas'), body = new Image();
body.src = '/files/top.webp';                               // the car's drawing from above, nose up
body.onload = () => wake();

const turn = ([x, y], a) => [x * Math.cos(a) - y * Math.sin(a), x * Math.sin(a) + y * Math.cos(a)];
const ease = (from, to, share) => from + (to - from) * share;
const shorter = a => Math.atan2(Math.sin(a), Math.cos(a));

/* The shape of `mask` with its stairs smoothed away, as convex polygons and the edges around them (two points and
   which way the side faces at each), in metres.
   It never loses a cell: one standing alone gets a dot. */
function outline(mask, w, h, level, dots) {
  const W = w + 2, H = h + 2, at = (c, r) => mask[r * w + c] && c >= 0 && c < w && r >= 0 && r < h ? 1 : 0;
  const f = new Float32Array(W * H), flat = [], edges = [];
  const X = c => map.x + c * map.res, Y = r => map.y + r * map.res;
  const box = (c0, r0, c1, r1) => flat.push([X(c0), Y(r0), X(c1), Y(r0), X(c1), Y(r1), X(c0), Y(r1)]);
  for (let r = -1; r <= h; r++) for (let c = -1; c <= w; c++) {
    f[(r + 1) * W + c + 1] = (4 * at(c, r) + 2 * (at(c - 1, r) + at(c + 1, r) + at(c, r - 1) + at(c, r + 1))
      + at(c - 1, r - 1) + at(c + 1, r - 1) + at(c - 1, r + 1) + at(c + 1, r + 1)) / 16;
  }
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
    if (at(c, r) && f[(r + 1) * W + c + 1] < 0.4) { 
      const p = [];
      for (let k = 0; k < 10; k++) p.push(X(c + 0.5 + 0.55 * Math.cos(k * Math.PI / 5)), Y(r + 0.5 + 0.55 * Math.sin(k * Math.PI / 5)));
      flat.push(p);
      for (let k = 0; k < 20; k += 2) edges.push([k, k + 1, k + 2, k + 3].map(i => p[i % 20]).concat([k / 2, k / 2 + 1].flatMap(i => [Math.cos(i * Math.PI / 5), Math.sin(i * Math.PI / 5)])));
    }
  }
  const path = new Path2D();
  for (const p of flat) { path.moveTo(p[0], p[1]); for (let i = 2; i < p.length; i += 2) path.lineTo(p[i], p[i + 1]); path.closePath(); }
  return { path, flat, edges };
}

/* How far to turn the map so that most of its walls run straight up or across. */
function straighten(walls) {
  if (walls.length < 60 || chosen) return;
  const score = a => {
    let sum = 0;
    for (const axis of [0, 1]) {
      const bins = new Map();
      for (const p of walls) { const k = Math.round(turn(p, -a)[axis] / map.res); bins.set(k, (bins.get(k) || 0) + 1); }
      for (const n of bins.values()) sum += n * n;
    }
    return sum;
  };
  const few = walls.length > 1500 ? walls.filter((_, i) => i % 2) : walls;
  walls = few;
  let best = tilt, top = score(tilt) * (sharpness ? 1.25 : 1);         // once straight, it does not wander
  for (let d = -45; d < 45; d++) { const a = d * Math.PI / 180, n = score(a); if (n > top) { top = n; best = a; } }
  if (best !== tilt || !sharpness) { sharpness = 1; if (best !== tilt) eye = null; tilt = best; }
}

async function readMap(m) {
  if (!m) { map = areas = bounds = null; tilt = sharpness = 0; trail = []; stale = true; if (solid !== null) Scene.setRoom(null); wake(); return; }
  const bytes = Uint8Array.from(atob(m.cells), c => c.charCodeAt(0));
  const cells = new Uint8Array(await new Response(new Blob([bytes]).stream().pipeThrough(new DecompressionStream('deflate'))).arrayBuffer());
  map = m;
  const middle = i => [m.x + (i % m.w + 0.5) * m.res, m.y + (Math.floor(i / m.w) + 0.5) * m.res];
  const walls = [];
  cells.forEach((c, i) => { if (c === 2) walls.push(middle(i)); });
  straighten(walls);
  let u0 = Infinity, u1 = -Infinity, v0 = Infinity, v1 = -Infinity;
  cells.forEach((c, i) => {
    if (!c) return;
    const [u, v] = turn(middle(i), -tilt);
    u0 = Math.min(u0, u); u1 = Math.max(u1, u); v0 = Math.min(v0, v); v1 = Math.max(v1, v);
  });
  bounds = [u0, u1, v0, v1];
  areas = { floor: outline(cells, m.w, m.h, 0.5), wall: outline(cells.map(c => c === 2), m.w, m.h, 0.3, true), low: outline(cells.map(c => c === 3), m.w, m.h, 0.3, true) };
  stale = true;
  if (solid !== null) Scene.setRoom(areas, colour);
  wake();
}

/* Where the whole map and everything on it fits: k pixels a metre, `left` and `top` where the origin falls. */
function view() {
  const w = canvas.clientWidth, h = canvas.clientHeight, pad = Math.min(48, w * 0.07);
  const points = [s.pose, s.goal, chosen].filter(Boolean).map(p => turn(p, -tilt));
  let u0 = Math.min(...points.map(p => p[0])) - 0.6, u1 = Math.max(...points.map(p => p[0])) + 0.6;
  let v0 = Math.min(...points.map(p => p[1])) - 0.6, v1 = Math.max(...points.map(p => p[1])) + 0.6;
  if (bounds) { u0 = Math.min(u0, bounds[0]); u1 = Math.max(u1, bounds[1]); v0 = Math.min(v0, bounds[2]); v1 = Math.max(v1, bounds[3]); }
  const k = Math.min((w - 2 * pad) / (v1 - v0), (h - 2 * pad) / (u1 - u0), 190);
  return { k, left: w / 2 + k * (v0 + v1) / 2, top: h / 2 + k * (u0 + u1) / 2 };
}

function pairs(flat, each) { for (let i = 0; i < flat.length; i += 2) each(flat[i] / 100, flat[i + 1] / 100, i); }

/* Makes `c` as sharp as the screen and returns its size. */
function sized(c, w, h) {
  const ratio = devicePixelRatio || 1;
  if (c.width !== Math.round(w * ratio) || c.height !== Math.round(h * ratio)) { c.width = Math.round(w * ratio); c.height = Math.round(h * ratio); stale = true; }
  return ratio;
}

/* From here on `c` takes metres of the car's frame; `down` shifts everything that many pixels. */
function metres(c, ratio, down = 0) {
  c.setTransform(ratio, 0, 0, ratio, 0, 0);
  c.transform(0, -eye.k, -eye.k, 0, eye.left, eye.top + down);
  c.rotate(-tilt);
}

/* The room itself changes once a second at most, so it is kept as a picture. */
function drawRoom(w, h) {
  const ratio = sized(layer, w, h), c = layer.getContext('2d');
  if (!stale) return;
  stale = false;
  c.setTransform(ratio, 0, 0, ratio, 0, 0);
  c.clearRect(0, 0, w, h);
  if (!areas) return;
  metres(c, ratio);
  c.fillStyle = colour.floor;
  c.fill(areas.floor.path);
  c.save();
  c.clip(areas.floor.path);
  c.setTransform(ratio, 0, 0, ratio, 0, 0);
  c.strokeStyle = colour.grid; c.lineWidth = 1;
  c.beginPath();
  for (let x = eye.left % eye.k; x < w; x += eye.k) { c.moveTo(x, 0); c.lineTo(x, h); }
  for (let y = eye.top % eye.k; y < h; y += eye.k) { c.moveTo(0, y); c.lineTo(w, y); }
  c.stroke();
  c.restore();
  const thick = Math.max(2, Math.min(6, eye.k * 0.05));                 // walls stand up a little, lit from above
  for (const [area, face, side] of [[areas.low, colour.low, '#a07d1c'], [areas.wall, colour.wall, colour.side]]) {
    c.fillStyle = side;
    for (let d = thick; d > 0; d -= 1) { metres(c, ratio, d); c.fill(area.path); }
    metres(c, ratio);
    c.fillStyle = face;
    c.fill(area.path);
  }
}

function draw() {
  const w = canvas.clientWidth, h = canvas.clientHeight, ratio = sized(canvas, w, h);
  ctx.setTransform(ratio, 0, 0, ratio, 0, 0);
  ctx.clearRect(0, 0, w, h);
  if (!s || !shape || !eye) return;
  drawRoom(w, h);
  ctx.drawImage(layer, 0, 0, w, h);
  metres(ctx, ratio);
  const px = 1 / eye.k;
  ctx.lineJoin = ctx.lineCap = 'round';
  if (trail.length > 1) {                                   // where it has been since this page was opened
    ctx.strokeStyle = colour.wall; ctx.globalAlpha = 0.35; ctx.lineWidth = 2 * px; ctx.setLineDash([0.1 * px, 6 * px]);
    ctx.beginPath(); trail.forEach(p => ctx.lineTo(...p)); ctx.stroke();
    ctx.setLineDash([]); ctx.globalAlpha = 1;
  }
  ctx.fillStyle = colour.ok;
  pairs(s.scan, (x, y) => { ctx.beginPath(); ctx.arc(x, y, 1.6 * px, 0, 7); ctx.fill(); });
  const way = route();
  if (way.length) {
    const line = new Path2D();
    way.forEach(p => line.lineTo(...p));
    ctx.strokeStyle = 'rgb(0 0 0 / .35)'; ctx.lineWidth = 8 * px; ctx.stroke(line);
    ctx.strokeStyle = colour.accent; ctx.lineWidth = 4 * px; ctx.stroke(line);
  }
  if (s.goal && s.autonomy === 'driving') target(s.goal, px, true);
  if (chosen) target(chosen, px, false);
  ctx.save();
  ctx.translate(pose[0], pose[1]); ctx.rotate(pose[2]);
  sight(ctx, 0.3);
  carBody(ctx, 2 * px);
  ctx.restore();
  scale(ratio);
}

/* The planned way with its corners rounded. */
function route() {
  const p = [];
  pairs(s.path, (x, y) => p.push([x, y]));
  if (p.length < 2) return [];
  for (let round = 0; round < 2; round++) {
    for (let i = p.length - 2; i > 0; i--) {
      const at = share => [0, 1].map(k => ease(p[i][k], p[i + share][k], 0.25));
      p.splice(i, 1, at(-1), at(1));
    }
  }
  return p;
}

/* The same, looked into from behind the car. */
function drawSolid() {
  const c = Math.cos(pose[2]), n = Math.sin(pose[2]);
  Scene.draw({
    pose, tilt, wheels, colour, trail, scan: s.scan, path: route(), chosen, goal: s.autonomy === 'driving' ? s.goal : null,
    sights: shape.sensors.flatMap((sensor, i) => {
      const r = s.ranges[i];
      return !sensor.fitted || r === null ? [] : [{ at: [pose[0] + c * sensor.x - n * sensor.y, pose[1] + n * sensor.x + c * sensor.y],
        look: pose[2] + sensor.look * Math.PI / 180, far: r < 0 ? REACH : Math.min(r, REACH), colour: { close: colour.bad, near: colour.wait }[tone(r)] || colour.ok }];
    }),
  });
}

function target([x, y], px, going) {
  const r = Math.max(0.13, 11 * px);
  ctx.fillStyle = ctx.strokeStyle = colour.accent;
  ctx.globalAlpha = 0.22; ctx.beginPath(); ctx.arc(x, y, r * 1.7, 0, 7); ctx.fill(); ctx.globalAlpha = 1;
  ctx.lineWidth = 3 * px; ctx.setLineDash(going ? [] : [6 * px, 6 * px]);
  ctx.beginPath(); ctx.arc(x, y, r, 0, 7); ctx.stroke(); ctx.setLineDash([]);
  ctx.beginPath(); ctx.arc(x, y, r * 0.35, 0, 7); ctx.fill();
}

function scale(ratio) {
  ctx.setTransform(ratio, 0, 0, ratio, 0, 0);
  ctx.strokeStyle = ctx.fillStyle = colour.muted; ctx.lineWidth = 2; ctx.lineCap = 'butt';
  ctx.beginPath(); ctx.moveTo(17, 18); ctx.lineTo(17, 26); ctx.lineTo(17 + eye.k, 26); ctx.lineTo(17 + eye.k, 18); ctx.stroke();
  ctx.font = '600 13px ' + colour.sans;
  ctx.fillText('1 m', 23, 19);
}

function tone(r) { return r === null ? 'dead' : r < 0 ? 'none' : r < 0.2 ? 'close' : r < 0.4 ? 'near' : ''; }

const REACH = 0.6;                                          // metres of each sensor's sight that are drawn
/* In the car's own frame: what each front sensor sees. */
function sight(c, strength, whole) {
  shape.sensors.forEach((sensor, i) => {
    const r = s.ranges[i], look = sensor.look * Math.PI / 180;
    const slice = far => { c.beginPath(); c.moveTo(sensor.x, sensor.y); c.arc(sensor.x, sensor.y, far, look - 0.17, look + 0.17); c.fill(); };
    if (whole) { c.fillStyle = colour.border; c.globalAlpha = 0.45; slice(REACH); }
    if (sensor.fitted && r !== null) {
      c.fillStyle = { close: colour.bad, near: colour.wait }[tone(r)] || colour.ok; c.globalAlpha = strength;
      slice(r < 0 ? REACH : Math.min(r, REACH));
    }
    c.globalAlpha = 1;
  });
}

function carBody(c, shadow) {
  const L = shape.length, W = shape.width;
  c.fillStyle = 'rgb(0 0 0 / .35)';
  c.beginPath(); c.roundRect(-L / 2 - shadow, -W / 2 - shadow, L + 2 * shadow, W + 2 * shadow, 0.05); c.fill();
  if (!body.complete || !body.naturalWidth) return;
  c.save();
  c.transform(0, -1, -1, 0, 0, 0);
  c.imageSmoothingQuality = 'high';
  c.drawImage(body, -W / 2, -L / 2, W, L);
  c.restore();
}

/* The same car, large, in the panel; the distances are written at the end of each sensor's sight. */
function drawFront() {
  const c = $('front'), w = c.clientWidth, h = c.clientHeight, ratio = sized(c, w, h), g = c.getContext('2d');
  if (!shape || !w) return;
  const k = 196, x = w / 2, y = h - 0.5 * shape.length * k - 8;
  g.setTransform(ratio, 0, 0, ratio, 0, 0);
  g.clearRect(0, 0, w, h);
  g.transform(0, -k, -k, 0, x, y);
  sight(g, 0.75, true);
  carBody(g, 0.01);
  [...$('ranges').children].forEach((e, i) => {
    const sensor = shape.sensors[4 - i], a = sensor.look * Math.PI / 180, far = REACH * 0.78;
    e.style.left = x - k * (sensor.y + far * Math.sin(a)) + 'px';
    e.style.top = y - k * (sensor.x + far * Math.cos(a)) + 'px';
  });
}

/* Reports come five times a second; in between the car glides on, and stops asking for frames once it is there. */
let last = 0;
function wake() { if (!asked) { last = performance.now(); asked = requestAnimationFrame(frame); } }
function frame(now) {
  asked = 0;
  if (!s || !shape) return;
  const share = still.matches ? 1 : 1 - Math.exp(-Math.max(now - last, 8) / 90), goal = view();
  const last0 = last;
  last = now;
  let moving = false;
  if (!pose || Math.hypot(s.pose[0] - pose[0], s.pose[1] - pose[1]) > 0.5) { pose = [...s.pose]; trail = []; moving = true; }
  else {
    const d = shorter(s.pose[2] - pose[2]);
    moving = Math.hypot(s.pose[0] - pose[0], s.pose[1] - pose[1]) > 5e-4 || Math.abs(d) > 1e-3;
    const was = pose;
    pose = [ease(pose[0], s.pose[0], share), ease(pose[1], s.pose[1], share), pose[2] + d * share];
    const on = (pose[0] - was[0]) * Math.cos(pose[2]) + (pose[1] - was[1]) * Math.sin(pose[2]), round = d * share * shape.track / 2;
    wheels = [wheels[0] + (on - round) / Scene.AXLE, wheels[1] + (on + round) / Scene.AXLE];
  }
  const end = trail.at(-1);
  if (!end || Math.hypot(pose[0] - end[0], pose[1] - end[1]) > 0.05) { trail.push([pose[0], pose[1]]); if (trail.length > 4000) trail.shift(); }
  if (solid) {
    moving = Scene.follow(pose, still.matches ? 1 : 1 - Math.exp(-Math.min(now - last0, 100) / 700)) || moving;
    drawSolid();
    if (moving) asked = requestAnimationFrame(frame);
    return;
  }
  if (!eye) { eye = goal; stale = true; }
  else if (Math.abs(goal.k - eye.k) + Math.abs(goal.left - eye.left) + Math.abs(goal.top - eye.top) > 0.5) {
    eye = { k: ease(eye.k, goal.k, share), left: ease(eye.left, goal.left, share), top: ease(eye.top, goal.top, share) };
    moving = stale = true;
  }
  draw();
  if (moving) { asked = requestAnimationFrame(frame); }
}

/* ---- everything beside it ---- */
function set(id, text, className) {
  const e = $(id);
  if (e.textContent !== text) e.textContent = text;
  if (className !== undefined && e.className !== className) e.className = className;
}

function show() {
  let [title, detail, kind] = HINDRANCES[s.hindrance] || STATES[s.autonomy];
  if (s.hindrance && s.autonomy === 'driving') detail += ' Hedef duruyor; araç sırası gelince gider.';
  if (s.dropped) detail += ' Son hedef, araca beş dakika sürme izni verilmediği için iptal edildi.';
  set('title', title); set('detail', detail); $('status').className = 'status ' + kind;
  $('power').hidden = !s.battery;
  if (s.battery) {
    set('battery', `${number(s.battery, 1)} V`);
    $('power').className = 'power' + (s.battery < BATTERY_LOW ? ' low' : '');
    $('charge').style.width = Math.max(8, Math.min(100, 100 * (s.battery - BATTERY_EMPTY) / (BATTERY_FULL - BATTERY_EMPTY))) + '%';
  }
  set('speed', number(Math.abs(s.speed), 2));
  $('fast').style.width = Math.min(100, 100 * Math.abs(s.speed) / shape.fastest) + '%';
  set('limit', s.working.stm32 ? number(s.limit, 2) + ' m/s' : '–');
  set('left', s.left === null ? '–' : number(s.left, 1));
  set('quality', '%' + Math.round(s.quality * 100), s.quality < 0.5 ? 'bad' : '');
  $('sure').style.width = Math.round(s.quality * 100) + '%';

  const ranges = s.ranges.map((r, i) => {
    const e = document.createElement('span');
    const fitted = !shape || shape.sensors[i].fitted;
    e.className = (fitted ? tone(r) : 'none') + (fitted && r !== null && (r < 0 || r > 0.54) ? ' over' : '');
    e.textContent = !fitted ? 'yok' : r === null ? 'bozuk' : r < 0 ? 'boş' : number(r, 2);
    return e;
  }).reverse();
  $('ranges').replaceChildren(...ranges);
  drawFront();

  const parts = Object.entries(PARTS).map(([k, name]) => [name, s.working[k] ? ['çalışıyor', 'ok'] : ['cevap yok', 'bad']]);
  parts.push(['Kamera', CAMERA[s.camera]]);
  $('parts').replaceChildren(...parts.map(([name, [text, className]]) => {
    const row = document.createElement('div'), dt = document.createElement('dt'), dd = document.createElement('dd');
    dt.textContent = name; dd.textContent = text; row.className = className;
    row.append(dt, dd);
    return row;
  }));
}

function log(events) {
  for (const [, when, what, value] of events) {
    const text = what === 'autonomy' ? STATES[value][0] : value ? HINDRANCES[value][0] : 'Araç kendi sürebilir';
    const row = document.createElement('li'), time = document.createElement('time'), span = document.createElement('span');
    time.textContent = new Date(when * 1000).toLocaleTimeString('tr-TR'); span.textContent = text;
    row.append(time, span);
    $('events').prepend(row);
  }
  while ($('events').children.length > 40) $('events').lastChild.remove();
}

/* ---- connection ---- */
let source = null;
function connect() {
  if (source) source.close();
  source = new EventSource('/events');
  heard = Date.now();
  let first = true;
  source.onmessage = e => {
    if (first) { $('events').replaceChildren(); first = false; }
    s = JSON.parse(e.data);
    heard = Date.now();
    $('offline').hidden = true;
    if (s.shape) { shape = s.shape; set('name', s.name); }
    if ('map' in s) readMap(s.map);
    log(s.events);
    show();
    wake();
  };
}
setInterval(async () => {
  if (Date.now() - heard < 2500) return;
  $('offline').hidden = false;
  set('title', 'Bağlantı yok'); set('detail', 'Araç kendi başına sürüyor olabilir. Durdurmak için kumandayı ya da acil stopu kullan.');
  $('status').className = 'status bad';
  if (Date.now() - heard < 5000 && source.readyState !== 2) return;
  connect();
  try { if ((await fetch('/session')).status === 401) location.reload(); } catch { /* still away */ }
}, 1000);

/* ---- camera: one picture is asked for when the last one has arrived, so a slow line shows fewer, never old ones ---- */
let watching = localStorage.getItem('camera') !== 'off';
async function film() {
  let last = 0, address = null;
  for (;;) {
    if (!watching || document.hidden || !s || s.camera === 'none') { await new Promise(r => setTimeout(r, 300)); continue; }
    try {
      const r = await fetch('/camera?' + last);
      if (r.status === 200) {
        last = +r.headers.get('X-Number');
        const next = URL.createObjectURL(await r.blob());
        $('picture').src = next;
        await $('picture').decode();
        if (address) URL.revokeObjectURL(address);
        address = next;
        $('picture').hidden = false; $('noPicture').hidden = true;
        if (!watching) camera();
        continue;
      }
      last = 0;
    } catch { /* tried again */ }
    $('picture').hidden = true; $('noPicture').hidden = false;
    await new Promise(r => setTimeout(r, 700));
  }
}
function camera() {
  $('watch').textContent = watching ? 'Kamerayı kapat' : 'Kamerayı aç';
  if (!watching) { $('picture').hidden = true; $('noPicture').hidden = false; }
  $('noPicture').textContent = !watching ? 'Kamera kapalı' : s && s.camera === 'none' ? 'Kamera takılı değil' : s && s.camera === 'missing' ? 'Kameradan görüntü gelmiyor' : 'Kamera açılıyor';
}
setInterval(camera, 500);
$('watch').addEventListener('click', () => { watching = !watching; localStorage.setItem('camera', watching ? 'on' : 'off'); camera(); });

/* ---- commands ---- */
function choose(point) {
  chosen = point;
  $('confirm').hidden = !point;
  $('hint').hidden = true;
  wake();
}
canvas.addEventListener('click', e => {
  if (!eye) return;
  const r = canvas.getBoundingClientRect();
  choose(turn([(eye.top - (e.clientY - r.top)) / eye.k, (eye.left - (e.clientX - r.left)) / eye.k], tilt));
});

/* ---- looking around in 3D: drag to turn, pinch or wheel to come nearer, touch to choose ---- */
const world = $('world'), fingers = new Map();
let travelled = 0, spread = 0;
function look3d(on) {
  solid = on;
  localStorage.setItem('view', on ? '3d' : 'flat');
  world.hidden = !on; canvas.hidden = on;
  $('solid').setAttribute('aria-pressed', on); $('flat').setAttribute('aria-pressed', !on);
  eye = null;
  if (s) wake();
}
if (Scene.start(world, () => wake(), localStorage.getItem('view') === '3d')) {
  look3d(localStorage.getItem('view') !== 'flat');
  $('views').hidden = false;
  $('solid').addEventListener('click', () => { Scene.reset(); look3d(true); });
  $('flat').addEventListener('click', () => look3d(false));
  world.addEventListener('webglcontextlost', () => { look3d(false); $('views').hidden = true; solid = null; });
}
const apart = () => { const [a, b] = [...fingers.values()]; return Math.hypot(a[0] - b[0], a[1] - b[1]); };
world.addEventListener('pointerdown', e => {
  if (e.button) return;
  world.setPointerCapture(e.pointerId);
  if (!fingers.size) travelled = 0;
  fingers.set(e.pointerId, [e.clientX, e.clientY]);
  if (fingers.size === 2) { spread = apart(); travelled = 99; }
});
world.addEventListener('pointermove', e => {
  const was = fingers.get(e.pointerId);
  if (!was) return;
  fingers.set(e.pointerId, [e.clientX, e.clientY]);
  if (fingers.size === 2) { const now = apart(); Scene.zoom(spread / Math.max(now, 1)); spread = now; }
  else {
    travelled += Math.hypot(e.clientX - was[0], e.clientY - was[1]);
    if (travelled < 6) return;
    Scene.turn((was[0] - e.clientX) * 0.007, (e.clientY - was[1]) * 0.005);
  }
  wake();
});
for (const kind of ['pointerup', 'pointercancel']) world.addEventListener(kind, e => {
  if (!fingers.delete(e.pointerId) || kind === 'pointercancel' || travelled >= 6 || !s) return;
  const r = world.getBoundingClientRect(), point = Scene.pick(e.clientX - r.left, e.clientY - r.top);
  if (point) choose(point.map((v, i) => Math.max(s.pose[i] - 15, Math.min(s.pose[i] + 15, v))));
});
world.addEventListener('wheel', e => { e.preventDefault(); Scene.zoom(Math.exp(e.deltaY * 0.0012)); wake(); }, { passive: false });

$('never').addEventListener('click', () => choose(null));
$('go').addEventListener('click', async () => {
  const [x, y] = chosen;
  choose(null);
  await send({ do: 'goal', x, y });
});
$('stop').addEventListener('click', async () => { choose(null); if (await send({ do: 'stop' })) note('Hedef iptal edildi.'); });
$('forget').addEventListener('click', async () => {
  if (confirm('Harita silinsin mi? Araç şu an durduğu yerden yeni bir haritaya başlar.')) await send({ do: 'forget' });
});
fetch('/session').then(r => r.json()).then(a => { $('logout').hidden = !a.password; });
$('logout').addEventListener('click', async () => {
  try { await fetch('/logout', { method: 'POST', headers: { 'Content-Type': 'application/json' }, body: '{}' }); } finally { location.reload(); }
});
addEventListener('resize', () => { eye = null; if (s) { drawFront(); wake(); } });
noteTimer = setTimeout(() => { $('hint').hidden = true; }, 8000);
connect();
film();
