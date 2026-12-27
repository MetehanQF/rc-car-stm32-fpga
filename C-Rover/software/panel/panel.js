'use strict';
const $ = id => document.getElementById(id);
const canvas = $('view'), ctx = canvas.getContext('2d');
const css = getComputedStyle(document.documentElement);
const colour = Object.fromEntries(['bg', 'haze', 'floor', 'grid', 'wall', 'side', 'low', 'drop', 'accent', 'muted', 'border', 'ok', 'wait', 'bad', 'sans'].map(k => [k, css.getPropertyValue('--' + k).trim()]));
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
  following: ['Takip ediyor', '', 'ok'],
  line: ['Çizgiyi izliyor', 'Çizgi bitince ya da DUR’a basınca durur.', 'ok'],
  lane: ['Şeritte gidiyor', 'Şerit bitince ya da DUR’a basınca durur.', 'ok'],
  blocked: ['Bekliyor', 'Önünde bir şey var. Kalkınca devam eder.', 'wait'],
  blind: ['Bekliyor', 'Çizgi sensöründen ya da kameradan bilgi gelmiyor.', 'wait'],
  off_track: ['Çizgi bitti', 'Çizginin devamını bulamadığı için durdu.', 'wait'],
  arrived: ['Hedefe ulaştı', 'Yeni bir hedef seçebilirsin.', 'ok'],
  unreachable: ['Yol yok', 'Araç hedefe giden, sığabileceği bir yol bulamadı.', 'bad'],
  stuck: ['Sıkıştı', 'Uzun süre ilerleyemediği için durdu. Başka bir hedef dene.', 'bad'],
  waiting: ['Yol kapalı', 'Önünde biri ya da bir şey var. Yol yarım dakika içinde açılırsa devam eder.', 'wait'],
  lost: ['Yerini arıyor', 'LiDAR’ın gördüğü haritaya uymuyor. Biraz bekle ya da kumandayla gezdir.', 'wait'],
  searching: ['Yerini arıyor', 'Evin kayıtlı haritasında nerede olduğuna bakıyor. Bulamazsa kumandayla biraz gezdir.', 'wait'],
};
const PROBLEMS = {
  calibrating: 'Araç hazırlanıyor, birkaç saniye sonra dene.', lost: 'Araç yerini arıyor. Bulunca yeniden dene.', 'outside the map': 'Orası haritanın dışında.',
  forbidden: 'Orası yasak bölgenin içinde.', 'name taken': 'Bu adda bir yer zaten var.', 'bad name': 'Ad 1–30 karakter olmalı.', 'bad area': 'Bölgenin her kenarı en az 10 cm olmalı.',
  'bad time': 'Saati ve en az bir günü seç.', 'not a house': 'Bu dosya bir ev yedeği değil ya da bozuk.', 'empty map': 'Henüz yedeklenecek bir harita yok.',
  'too many': 'Daha fazlası eklenemiyor.', driving: 'Araç dururken dene.', 'no line sensor': 'Çizgi sensörü bağlı değil ya da henüz zemini görmedi.', 'no line': 'Sensörün altında çizgi yok. Aracı, ön tamponu çizginin üstüne gelecek biçimde koy.',
  'no camera': 'Kamera olmadan şerit izlenemez.', 'bad width': 'Şerit 38 ile 90 cm arasında olmalı.', 'bad number': 'Ölçülerden biri olamayacak kadar büyük ya da küçük.', 'no such place': 'Bu yer artık yok.',
};
const OTHERS = {
  tour: { done: 'Tur bitti', missed: 'Tur bitti, bazı yerlere ulaşılamadı' }, photo: { taken: 'Fotoğraf çekildi', failed: 'Fotoğraf çekilemedi' },
  plan: { begun: 'Planlı tur başladı', missed: 'Planlı tur atlandı', low: 'Batarya azaldı, eve dönüyor' },
  battery: { ok: 'Batarya yeterli', low: 'Batarya azaldı', empty: 'Batarya bitmek üzere' },
};
const PLACES = { searching: 'Kayıtlı harita açıldı', found: 'Haritada yerini buldu' };
const TINTS = ['#41506a', '#54493a', '#3b5347', '#54435a', '#5a4342', '#35535a', '#4d5238', '#4a4668'];       // floors of named rooms

let s = null, shape = null, chosen = null, heard = 0, noteTimer = 0;
let home = { places: [], zones: [], base: [0, 0] }, replay = null, fencing = null;       // replay: a recorded drive on the map instead of now; more.js

const busy = s => s.autonomy === 'driving' || s.autonomy === 'following';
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
let tilt = 0, quarter = 0, tints = [], bounds = null, areas = null, pose = null, eye = null, trail = [], stale = true, asked = 0;
let solid = null, wheels = [0, 0];                          // solid: whether the room is shown in 3D; null where that cannot be
const layer = document.createElement('canvas'), body = new Image();
body.src = '/files/top.webp';                               // the car's drawing from above, nose up
body.onload = () => { if (s && shape) drawFront(s); wake(); };

const turn = ([x, y], a) => [x * Math.cos(a) - y * Math.sin(a), x * Math.sin(a) + y * Math.cos(a)];
const ease = (from, to, share) => from + (to - from) * share;
const shorter = a => Math.atan2(Math.sin(a), Math.cos(a));

/* The room's shape is worked out beside the page (room.js), once a second at most. */
const mason = new Worker('/room.js');
let shownMap = null, job = 0, building = false, resting = 0, dirty = false, began = 0;
function readMap(m) {
  if (!m) return noMap();
  shownMap = m;
  if (building || resting) dirty = true; else build();      // one at a time; the newest is next
}
function again() {                                          // the same map, to be looked at in another way
  if (!shownMap) return;
  if (building) { dirty = true; return; }
  clearTimeout(resting); resting = 0;
  build();
}
function build() {
  building = true; dirty = false; began = performance.now();
  mason.postMessage({ job: ++job, map: shownMap, heights: { floor: 0, wall: Scene.TALL, low: Scene.LOW, drop: 0 }, deep: !!solid,
    hold: chosen !== null || fencing !== null, places: (replay ? replay.home : home).places });
}
function noMap() {
  clearTimeout(resting);
  resting = 0; shownMap = null; dirty = false; building = true;
  mason.postMessage({ job: ++job, map: null });
}
mason.onmessage = ({ data }) => {
  if (data.job !== job) return;                             // meant for a map that is gone
  building = false;
  if (!data.areas) { data = null; if (shownMap) build(); }
  else resting = setTimeout(() => { resting = 0; if (dirty && shownMap) build(); }, Math.min(5000, 3 * (performance.now() - began)));      // a slow phone gets a rest
  if (!data) { areas = bounds = null; tints = []; tilt = quarter = 0; trail = []; } else {
    const was = tilt;
    quarter = lying(data.bounds);
    tilt = data.tilt + quarter * Math.PI / 2;
    if (tilt !== was) eye = null;
    const [u0, u1, v0, v1] = data.bounds;
    bounds = quarter ? [v0, v1, -u1, -u0] : data.bounds;
    ({ areas, tints } = data);
    const known = (replay ? replay.home : home).places;
    tints.forEach(t => { t.tint = TINTS[Math.max(0, known.findIndex(p => p.id === t.id)) % TINTS.length]; });
    for (const a of [...Object.values(areas), ...tints]) Object.defineProperty(a, 'path', { configurable: true, get() { return path(a); } });
  }
  stale = true;
  if (solid !== null && (!data || data.around)) Scene.setRoom(areas, colour, data && data.around, tints);
  wake();
};
/* A long flat fills an upright phone only when it is turned; once turned, it does not turn back for a little. */
function lying([u0, u1, v0, v1]) {
  if (chosen || fencing || cam.mode !== 'all') return quarter;
  const w = canvas.clientWidth || 1, h = canvas.clientHeight || 1, up = u1 - u0, across = v1 - v0;
  const stands = Math.min(w / across, h / up), lies = Math.min(w / up, h / across);
  return lies > stands * (quarter ? 0.87 : 1.15) ? 1 : 0;
}
/* The same shape for the flat map; made only when that is looked at. */
function path(a) {
  const made = new Path2D(), p = a.corners;
  let k = 0;
  for (const n of a.counts) {
    made.moveTo(p[k], p[k + 1]);
    for (let i = 1; i < n; i++) made.lineTo(p[k + 2 * i], p[k + 2 * i + 1]);
    made.closePath();
    k += 2 * n;
  }
  Object.defineProperty(a, 'path', { value: made });
  return made;
}

/* How the map from above is looked at: all of it, the car in the middle, or wherever a finger moved it. `u` and `v` are the
   middle of the picture in the turned frame, `k` pixels a metre. */
const cam = { mode: 'all', k: 60, u: 0, v: 0 };
/* Where everything falls: k pixels a metre, `left` and `top` where the origin is. */
function view() {
  const w = canvas.clientWidth, h = canvas.clientHeight;
  if (cam.mode !== 'all') {
    if (cam.mode === 'car') [cam.u, cam.v] = turn(pose || s.pose, -tilt);
    return { k: cam.k, left: w / 2 + cam.k * cam.v, top: h / 2 + cam.k * cam.u };
  }
  const pad = Math.min(48, w * 0.07), points = [(seen || s).pose, seen && seen.goal, chosen].filter(Boolean).map(p => turn(p, -tilt));
  let u0 = Math.min(...points.map(p => p[0])) - 0.6, u1 = Math.max(...points.map(p => p[0])) + 0.6;
  let v0 = Math.min(...points.map(p => p[1])) - 0.6, v1 = Math.max(...points.map(p => p[1])) + 0.6;
  if (bounds) { u0 = Math.min(u0, bounds[0]); u1 = Math.max(u1, bounds[1]); v0 = Math.min(v0, bounds[2]); v1 = Math.max(v1, bounds[3]); }
  const beside = w > 600 ? 50 : 0;                          // the buttons at the right edge
  const k = Math.min((w - 2 * pad - beside) / (v1 - v0), (h - 2 * pad) / (u1 - u0), 190);
  return { k, left: (w - beside) / 2 + k * (v0 + v1) / 2, top: h / 2 + k * (u0 + u1) / 2 };
}
/* From `all` or the car to wherever it is now, so that a finger can go on from there. */
function letGo(mode = 'free') {
  const w = canvas.clientWidth, h = canvas.clientHeight, now = eye || view();
  Object.assign(cam, { mode, k: now.k, u: (now.top - h / 2) / now.k, v: (now.left - w / 2) / now.k });
}
/* Nearer or farther, with the point (x, y) of the picture staying where it is. */
function magnify(by, x = canvas.clientWidth / 2, y = canvas.clientHeight / 2) {
  if (cam.mode === 'all') letGo();
  const w = canvas.clientWidth, h = canvas.clientHeight, k = Math.max(12, Math.min(400, cam.k * by));
  if (cam.mode === 'free') {
    cam.u += (h / 2 - y) * (1 / cam.k - 1 / k);
    cam.v += (w / 2 - x) * (1 / cam.k - 1 / k);
  }
  cam.k = k;
}
function lookFrom(mode) {
  if (mode === 'car') { letGo('car'); cam.k = Math.max(cam.k, 95); } else cam.mode = mode;
  $('follow').setAttribute('aria-pressed', cam.mode === 'car');
  wake();
}

function pairs(flat, each) { for (let i = 0; i < flat.length; i += 2) each(flat[i] / 100, flat[i + 1] / 100, i); }

/* Makes `c` as sharp as the screen and returns its size. */
function sized(c, w, h) {
  const ratio = devicePixelRatio || 1;
  if (c.width !== Math.round(w * ratio) || c.height !== Math.round(h * ratio)) { c.width = Math.round(w * ratio); c.height = Math.round(h * ratio); stale = true; }
  return ratio;
}

/* From here on `c` takes metres of the car's frame; `down` shifts everything that many pixels. */
function metres(c, ratio, down = 0, from = eye) {
  c.setTransform(ratio, 0, 0, ratio, 0, 0);
  c.transform(0, -from.k, -from.k, 0, from.left, from.top + down);
  c.rotate(-tilt);
}

/* The room itself changes once a second at most, so it is kept as a picture, larger than the screen: while a finger moves the
   map, that picture is moved, and drawn anew only when its edge or a much larger size would show. */
const RIM = 0.25;
let kept = null;                                            // how the picture was looked at
function drawRoom(w, h, ratio) {
  const W = Math.round(w * (1 + 2 * RIM)), H = Math.round(h * (1 + 2 * RIM));
  sized(layer, W, H);
  const size = kept && eye.k / kept.k, x = kept && eye.left - kept.left * size, y = kept && eye.top - kept.top * size;
  const fits = kept && !stale && size > 0.8 && size < 1.25 && x < 1 && y < 1 && x + W * size > w - 1 && y + H * size > h - 1;
  if (!fits || !gliding && Math.abs(size - 1) > 1e-6) paintRoom(W, H, ratio, { k: eye.k, left: eye.left + w * RIM, top: eye.top + h * RIM });
  const now = eye.k / kept.k;
  ctx.drawImage(layer, eye.left - kept.left * now, eye.top - kept.top * now, W * now, H * now);
}
function paintRoom(w, h, ratio, from) {
  const c = layer.getContext('2d');
  kept = from;
  stale = false;
  c.setTransform(ratio, 0, 0, ratio, 0, 0);
  c.clearRect(0, 0, w, h);
  if (!areas) return;
  metres(c, ratio, 0, from);
  c.fillStyle = colour.floor;
  c.fill(areas.floor.path);
  c.save();
  c.clip(areas.floor.path);
  for (const t of tints) { c.fillStyle = t.tint; c.fill(t.path); }
  c.setTransform(ratio, 0, 0, ratio, 0, 0);
  c.strokeStyle = colour.grid; c.lineWidth = 1; c.globalAlpha = 0.7;
  c.beginPath();
  for (let x = from.left % from.k; x < w; x += from.k) { c.moveTo(x, 0); c.lineTo(x, h); }
  for (let y = from.top % from.k; y < h; y += from.k) { c.moveTo(0, y); c.lineTo(w, y); }
  c.stroke();
  c.restore();
  const thick = Math.max(2, Math.min(6, from.k * 0.05));                // walls stand up a little, lit from above
  c.fillStyle = colour.drop;
  metres(c, ratio, 0, from);
  c.fill(areas.drop.path);
  for (const [area, face, side] of [[areas.low, colour.low, '#a07d1c'], [areas.wall, colour.wall, colour.side]]) {
    c.fillStyle = side;
    for (let d = thick; d > 0; d -= 1) { metres(c, ratio, d, from); c.fill(area.path); }
    metres(c, ratio, 0, from);
    c.fillStyle = face;
    c.fill(area.path);
  }
}

function draw() {
  const w = canvas.clientWidth, h = canvas.clientHeight, ratio = sized(canvas, w, h);
  ctx.setTransform(ratio, 0, 0, ratio, 0, 0);
  ctx.clearRect(0, 0, w, h);
  if (!seen || !shape || !eye) return;
  drawRoom(w, h, ratio);
  metres(ctx, ratio);
  const px = 1 / eye.k;
  drawZones(px);
  ctx.lineJoin = ctx.lineCap = 'round';
  if (trail.length > 1) {                                   // where it has been since this page was opened
    ctx.strokeStyle = colour.wall; ctx.globalAlpha = 0.35; ctx.lineWidth = 2 * px; ctx.setLineDash([0.1 * px, 6 * px]);
    ctx.beginPath(); trail.forEach(p => ctx.lineTo(...p)); ctx.stroke();
    ctx.setLineDash([]); ctx.globalAlpha = 1;
  }
  ctx.fillStyle = colour.ok;
  pairs(seen.scan, (x, y) => { ctx.beginPath(); ctx.arc(x, y, 1.6 * px, 0, 7); ctx.fill(); });
  const way = route();
  if (way.length) {
    const line = new Path2D();
    let far = 0;
    const from = driven(way);
    way.forEach((p, i) => { if (i) far += Math.hypot(p[0] - way[i - 1][0], p[1] - way[i - 1][1]); if (far >= from) line.lineTo(...p); });
    ctx.strokeStyle = 'rgb(0 0 0 / .35)'; ctx.lineWidth = 8 * px; ctx.stroke(line);
    ctx.strokeStyle = colour.accent; ctx.lineWidth = 4 * px; ctx.stroke(line);
  }
  if (seen.goal && seen.autonomy === 'driving') target(seen.goal, px, true);
  if (chosen) target(chosen, px, false);
  ctx.save();
  ctx.translate(pose[0], pose[1]); ctx.rotate(pose[2]);
  sight(ctx, 0.3, false, seen);
  carBody(ctx, 2 * px);
  ctx.restore();
  scale(ratio);
  putLabels(p => { const [u, v] = turn(p, -tilt); return [eye.left - eye.k * v, eye.top - eye.k * u]; });
}

function drawZones(px) {
  const all = (replay ? replay.home : home).zones.map(z => z.points);
  for (const p of fencing && fencing.points ? [...all, fencing.points] : all) {
    const area = new Path2D();
    p.forEach(q => area.lineTo(...q));
    area.closePath();
    ctx.save();
    ctx.fillStyle = ctx.strokeStyle = colour.bad;
    ctx.globalAlpha = 0.16; ctx.fill(area);
    ctx.globalAlpha = 0.9; ctx.lineWidth = 2 * px; ctx.setLineDash([7 * px, 5 * px]); ctx.stroke(area);
    ctx.restore();
  }
}

/* Names of places over the map, both kinds of it; one that would cover another becomes a dot. */
let pills = [], pillsOf = null;
function putLabels(where) {
  const h = replay ? replay.home : home;
  if (pillsOf !== h) {
    pillsOf = h;
    pills = [...h.places.map(p => [p.name, p.x, p.y, 'place']), ['Ev', ...h.base, 'base']].map(([name, x, y, kind]) => {
      const e = document.createElement('span');
      e.className = kind; e.textContent = name;
      return { e, x, y, wide: 0, shown: null };
    });
    $('labels').replaceChildren(...pills.map(p => p.e));
    pills.forEach(p => { p.wide = p.e.offsetWidth; });
  }
  const w = $('labels').clientWidth, taken = [];
  for (const p of pills) {
    const under = Math.hypot(p.x - pose[0], p.y - pose[1]) < 0.3;          // the car stands there: it must be seen
    const at = (replay ? replay.home : s.house) && !under && where([p.x, p.y]);
    if (!at || at[0] < -80 || at[0] > w + 80) { if (p.shown !== 'no') { p.e.hidden = true; p.shown = 'no'; } continue; }
    const covers = taken.some(([x, y, wide]) => Math.abs(x - at[0]) < (wide + p.wide) / 2 + 2 && Math.abs(y - at[1]) < 24);
    if (!covers) taken.push([...at, p.wide]);
    const kind = covers ? 'dot' : 'name';
    if (p.shown !== kind) { p.e.hidden = false; p.e.classList.toggle('dot', covers); p.shown = kind; }
    p.e.style.transform = `translate(${at[0].toFixed(1)}px, ${at[1].toFixed(1)}px) translate(-50%, -50%)`;
  }
}

/* The planned way with its corners rounded; worked out once for each report. */
let rounded = [], roundedOf = null;
function route() {
  if (roundedOf !== seen.path) { roundedOf = seen.path; rounded = softened(seen.path); }
  return rounded;
}
function softened(path) {
  let p = [];
  pairs(path, (x, y) => p.push([x, y]));
  if (p.length < 2) return [];
  for (let round = 0; round < 2; round++) {
    p = p.flatMap((q, i) => i === 0 || i === p.length - 1 ? [q] : [-1, 1].map(by => [0, 1].map(k => ease(q[k], p[i + by][k], 0.25))));
  }
  return p;
}
/* How far along the way the car is: what lies behind is no way to go. */
function driven(p) {
  let best = Infinity, at = 0, far = 0;
  p.forEach((q, i) => {
    if (i) far += Math.hypot(q[0] - p[i - 1][0], q[1] - p[i - 1][1]);
    const d = Math.hypot(q[0] - pose[0], q[1] - pose[1]);
    if (d < best) { best = d; at = far; }
  });
  return at + 0.2;
}

/* The same, looked into from behind the car. */
function drawSolid() {
  const c = Math.cos(pose[2]), n = Math.sin(pose[2]);
  Scene.draw({
    time: still.matches ? 0 : performance.now(), sweep: still.matches || !busy(seen) ? 0 : 0.55,
    zones: (replay ? replay.home : home).zones.map(z => z.points), pose, tilt, wheels, colour, trail, scan: seen.scan, path: route(), driven: driven(route()), chosen, goal: seen.autonomy === 'driving' ? seen.goal : null,
    sights: shape.sensors.flatMap((sensor, i) => {
      const r = seen.ranges[i];
      return !sensor.fitted || r === null ? [] : [{ at: [pose[0] + c * sensor.x - n * sensor.y, pose[1] + n * sensor.x + c * sensor.y],
        look: pose[2] + sensor.look * Math.PI / 180, far: r < 0 ? REACH : Math.min(r, REACH), colour: { close: colour.bad, near: colour.wait }[tone(r)] || colour.ok }];
    }),
  });
  putLabels(p => Scene.project([...p, 0.02]));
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
function sight(c, strength, whole, report) {
  shape.sensors.forEach((sensor, i) => {
    const r = report.ranges[i], look = sensor.look * Math.PI / 180;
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
function drawFront(s) {
  const c = $('front'), w = c.clientWidth, h = c.clientHeight, ratio = sized(c, w, h), g = c.getContext('2d');
  if (!shape || !w) return;
  const k = Math.min(196, (h - 14) / 0.94), x = w / 2, y = h - 0.5 * shape.length * k - 8;
  g.setTransform(ratio, 0, 0, ratio, 0, 0);
  g.clearRect(0, 0, w, h);
  g.transform(0, -k, -k, 0, x, y);
  sight(g, 0.75, true, s);
  carBody(g, 0.01);
  [...$('ranges').children].forEach((e, i) => {
    const sensor = shape.sensors[4 - i], a = sensor.look * Math.PI / 180, far = REACH * 0.78;
    e.style.left = x - k * (sensor.y + far * Math.sin(a)) + 'px';
    e.style.top = y - k * (sensor.x + far * Math.cos(a)) + 'px';
  });
}

/* Reports come five times a second, and over the internet not evenly. So the picture is shown a little late, always
   between two reports that are already here, and the car goes along the curve through them at its own pace. */
let last = 0, reports = [], clock = null, late = 0.45, seen = null;     // clock: this page's time less the car's
function arrived(report) {
  const now = performance.now() / 1000, newest = reports.at(-1);
  if (newest && (report.t <= newest.t || report.t - newest.t > 2)) { reports = []; clock = null; }
  if (clock !== null && reports.length > 2 && now - clock - late > reports.at(-1).t) late = Math.min(1.2, late + 0.08);
  else late = Math.max(0.45, late - 0.002);
  clock = clock === null ? now - report.t : Math.min(now - report.t, clock + 0.002);
  reports.push(report);
  if (reports.length > 12) reports.shift();
}

function placeAt(t, reports) {
  let i = reports.length - 1;
  while (i > 0 && reports[i].t > t) i--;
  seen = reports[i];
  const a = reports[i], b = reports[i + 1];
  if (!b || t <= a.t) return [...a.pose];
  const h = b.t - a.t, u = (t - a.t) / h, turned = shorter(b.pose[2] - a.pose[2]);
  if (Math.hypot(b.pose[0] - a.pose[0], b.pose[1] - a.pose[1]) > 0.5) return [...a.pose];
  const slope = (p, q, k) => (k < 2 ? q.pose[k] - p.pose[k] : shorter(q.pose[2] - p.pose[2])) / (q.t - p.t);
  const from = reports[i - 1] || a, to = reports[i + 2] || b;
  return [0, 1, 2].map(k => {
    const start = k < 2 ? a.pose[k] : 0, end = k < 2 ? b.pose[k] : turned, m0 = slope(from === a ? a : from, b, k) * h, m1 = slope(a, to, k) * h;
    const at = start * (1 + 2 * u) * (1 - u) ** 2 + m0 * u * (1 - u) ** 2 + end * u * u * (3 - 2 * u) + m1 * u * u * (u - 1);
    return k < 2 ? at : a.pose[2] + at;
  });
}

let gliding = false, held = false;                          // is the picture on its way, and does a finger hold it?
function wake() { if (!asked) { last = performance.now(); asked = requestAnimationFrame(frame); } }
function frame() {
  asked = 0;
  if (!reports.length || !shape) return;
  const now = performance.now(), passed = now - last, t = now / 1000 - clock - late, was = pose;
  last = now;
  if (replay) { pose = placeAt(replay.move(passed), replay.near()); showDash(seen); }
  else if (still.matches) { seen = reports.at(-1); pose = [...seen.pose]; } else pose = placeAt(t, reports);
  if (!was || Math.hypot(pose[0] - was[0], pose[1] - was[1]) > 0.4) trail = [];
  else {
    const on = (pose[0] - was[0]) * Math.cos(pose[2]) + (pose[1] - was[1]) * Math.sin(pose[2]), round = shorter(pose[2] - was[2]) * shape.track / 2;
    wheels = [wheels[0] + (on - round) / Scene.AXLE, wheels[1] + (on + round) / Scene.AXLE];
  }
  const end = trail.at(-1);
  if (!end || Math.hypot(pose[0] - end[0], pose[1] - end[1]) > 0.05) { trail.push([pose[0], pose[1]]); if (trail.length > 1500) trail.shift(); }
  const newest = reports.at(-1), first = reports[0];
  let moving = replay ? replay.playing : !still.matches && (busy(s) || t < newest.t && (Math.hypot(newest.pose[0] - first.pose[0], newest.pose[1] - first.pose[1]) > 0.004 || Math.abs(shorter(newest.pose[2] - first.pose[2])) > 0.004));
  if (covered) return;                                       // nobody sees it
  if (solid) {
    moving = Scene.follow(pose, still.matches ? 1 : 1 - Math.exp(-Math.min(passed, 100) / 700)) || moving;
    if (moving) Scene.pace(passed);
    drawSolid();
  } else {
    const goal = view(), share = still.matches || held ? 1 : 1 - Math.exp(-Math.max(passed, 8) / (cam.mode === 'car' ? 120 : 200));
    const off = eye && Math.abs(goal.k - eye.k) + Math.abs(goal.left - eye.left) + Math.abs(goal.top - eye.top);
    gliding = !!eye && off > 0.5 && (share < 1 || held);
    if (!eye || !gliding || share === 1) eye = goal;
    else { eye = { k: ease(eye.k, goal.k, share), left: ease(eye.left, goal.left, share), top: ease(eye.top, goal.top, share) }; moving = true; }
    draw();
  }
  if (moving && !document.hidden) asked = requestAnimationFrame(frame);
}

/* ---- everything beside it ---- */
function set(id, text, className) {
  const e = $(id);
  if (e.textContent !== text) e.textContent = text;
  if (className !== undefined && e.className !== className) e.className = className;
}

const shown = {};
function changed(what, value) {
  const now = JSON.stringify(value), was = shown[what];
  shown[what] = now;
  return was !== now;
}

function show() {
  let [title, detail, kind] = HINDRANCES[s.hindrance] || STATES[s.autonomy === 'idle' && s.place === 'searching' ? 'searching' : s.follow ? s.follow.held || s.follow.kind : s.waiting ? 'waiting' : s.autonomy];
  if (s.hindrance && s.autonomy === 'driving') detail += ' Hedef duruyor; araç sırası gelince gider.';
  if (s.hindrance && s.follow) detail += ' Araç, sırası gelince çizgiyi izlemeye başlar.';
  if (s.dropped) detail += ' Son hedef, araca beş dakika sürme izni verilmediği için iptal edildi.';
  set('title', title); set('detail', detail); $('status').className = 'status ' + kind;
  $('power').hidden = !s.battery;
  if (s.battery) {
    set('battery', '%' + s.charge); set('volts', number(s.battery, 1) + ' V');
    $('power').className = 'power' + (s.low === 'ok' ? '' : ' low');
    $('charge').style.width = Math.max(8, s.charge) + '%';
  }
  if (!replay) showDash(s);
  more();
}

/* The car with its sensors and speed, as it is or as it was in the drive being replayed. */
function showDash(s) {
  set('speed', number(Math.abs(s.speed), 2));
  $('fast').style.width = Math.min(100, 100 * Math.abs(s.speed) / shape.fastest) + '%';
  set('limit', s.working.stm32 ? number(s.limit, 2) + ' m/s' : '–');
  set('left', s.left === null ? '–' : number(s.left, 1));
  set('quality', '%' + Math.round(s.quality * 100), s.quality < 0.5 ? 'bad' : '');
  $('sure').style.width = Math.round(s.quality * 100) + '%';

  const ranges = s.ranges.map((r, i) => {
    const e = document.createElement('span');
    const fitted = !shape || shape.sensors[i].fitted;
    e.className = (fitted ? tone(r) : 'none') + (fitted && r !== null && r > 0.54 ? ' over' : '');
    e.textContent = !fitted ? 'yok' : r === null ? 'bozuk' : r < 0 || r > REACH ? '' : number(r, 2);
    return e;
  }).reverse();
  if (changed('ranges', s.ranges)) { $('ranges').replaceChildren(...ranges); drawFront(s); }
}

function log(events) {
  for (const [, when, what, value] of events) {
    const text = what in OTHERS ? OTHERS[what][value] : what === 'place' ? PLACES[value] : what === 'autonomy' ? STATES[value][0] : value ? HINDRANCES[value][0] : 'Araç kendi sürebilir';
    const row = document.createElement('li'), time = document.createElement('time'), span = document.createElement('span');
    time.textContent = new Date(when * 1000).toLocaleTimeString('tr-TR'); span.textContent = text;
    row.append(time, span);
    $('events').prepend(row);
  }
  while ($('events').children.length > 60) $('events').lastChild.remove();
}

/* ---- connection ---- */
let source = null, frameOf = 0, liveMap = null;
function connect() {
  if (source) source.close();
  source = new EventSource('/events');
  heard = Date.now();
  let first = true;
  source.onmessage = e => {
    if (first) { $('events').replaceChildren(); first = false; }
    s = JSON.parse(e.data);
    arrived(s);
    heard = Date.now();
    $('offline').hidden = true;
    if (s.shape) { shape = s.shape; set('name', s.name); }
    if (s.home) home = s.home;
    if (s.frame !== frameOf) { frameOf = s.frame; reports = [s]; choose(null); if (!replay) { noMap(); trail = []; pose = eye = null; } }
    if ('map' in s) liveMap = s.map;
    if (!replay && ('map' in s || s.home && liveMap)) readMap(liveMap);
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
        drawAhead();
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
  $('shoot').disabled = !s || s.camera === 'none';
  $('noPicture').textContent = !watching ? 'Kamera kapalı' : s && s.camera === 'none' ? 'Kamera takılı değil' : s && s.camera === 'missing' ? 'Kameradan görüntü gelmiyor' : 'Kamera açılıyor';
}
setInterval(camera, 500);
$('watch').addEventListener('click', () => { watching = !watching; localStorage.setItem('camera', watching ? 'on' : 'off'); camera(); });

/* ---- commands ---- */
function choose(point, name = null) {
  if (point && (replay || fencing)) return;
  chosen = point;
  $('confirm').hidden = !point; $('naming').hidden = true;
  $('where').hidden = !name; $('where').textContent = name || '';
  $('go').textContent = name ? 'Git' : 'Buraya git';
  $('nameIt').hidden = !!name || !s || !s.house;
  $('hint').hidden = true;
  if (point) $('summary').hidden = true;
  wake();
}
/* A touch on the map means the named place there, if there is one. */
function touched(point, near) {
  const all = !s.house ? [] : [...home.places.map(p => [[p.x, p.y], p.name]), [home.base, 'Ev']];
  let best = near, hit = null;
  for (const [at, name] of all) { const d = Math.hypot(at[0] - point[0], at[1] - point[1]); if (d < best) { best = d; hit = [at, name]; } }
  if (hit) choose(...hit); else choose(point);
}
const onMap = (x, y) => turn([(eye.top - y) / eye.k, (eye.left - x) / eye.k], tilt);

/* ---- looking around in 3D: drag to turn, pinch or wheel to come nearer, touch to choose ---- */
const world = $('world'), fingers = new Map();
let travelled = 0, spread = 0;
function look3d(on) {
  solid = on;
  localStorage.setItem('view', on ? '3d' : 'flat');
  world.hidden = !on; canvas.hidden = on; $('follow').hidden = on;
  $('solid').setAttribute('aria-pressed', on); $('flat').setAttribute('aria-pressed', !on);
  eye = null;
  if (on && shownMap) again();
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
const between = () => { const all = [...fingers.values()], r = canvas.getBoundingClientRect(); return [0, 1].map(i => all.reduce((n, p) => n + p[i], 0) / all.length - [r.left, r.top][i]); };
for (const [part, deep] of [[canvas, false], [world, true]]) {
  part.addEventListener('pointerdown', e => {
    if (e.button || !deep && !eye) return;
    part.setPointerCapture(e.pointerId);
    if (!fingers.size) travelled = 0;
    fingers.set(e.pointerId, [e.clientX, e.clientY]);
    if (fingers.size === 2) { spread = apart(); travelled = 99; }
    if (!deep && fencing) { const r = part.getBoundingClientRect(); fencing.from = [e.clientX - r.left, e.clientY - r.top]; }
  });
  part.addEventListener('pointermove', e => {
    const was = fingers.get(e.pointerId);
    if (!was) return;
    const before = deep ? null : between();
    fingers.set(e.pointerId, [e.clientX, e.clientY]);
    travelled += Math.hypot(e.clientX - was[0], e.clientY - was[1]);
    if (!deep && fencing) {
      const r = part.getBoundingClientRect(), [x0, y0] = fencing.from, x = e.clientX - r.left, y = e.clientY - r.top;
      if (travelled > 6) drawFence([[x0, y0], [x, y0], [x, y], [x0, y]].map(p => onMap(...p)));
    } else if (deep) {
      if (fingers.size === 2) { const now = apart(); Scene.zoom(spread / Math.max(now, 1)); spread = now; }
      else if (travelled < 6) return;
      else Scene.turn((was[0] - e.clientX) * 0.007, (e.clientY - was[1]) * 0.005);
    } else {
      if (travelled < 6) return;
      const now = between();
      if (cam.mode !== 'free') { letGo(); lookFrom('free'); }
      cam.u += (now[1] - before[1]) / cam.k; cam.v += (now[0] - before[0]) / cam.k;
      if (fingers.size === 2) { const wide = apart(); magnify(wide / Math.max(spread, 1), ...now); spread = wide; }
      held = true;
    }
    wake();
  });
  for (const kind of ['pointerup', 'pointercancel']) part.addEventListener(kind, e => {
    if (!fingers.delete(e.pointerId)) return;
    held = false;
    wake();
    if (kind === 'pointercancel' || travelled >= 6 || !s || fencing) return;
    const r = part.getBoundingClientRect(), x = e.clientX - r.left, y = e.clientY - r.top;
    if (!deep) return touched(onMap(x, y), 20 / eye.k);
    const point = Scene.pick(x, y);
    if (point) touched(point.map((v, i) => Math.max(s.pose[i] - 25, Math.min(s.pose[i] + 25, v))), 0.35);
  });
  part.addEventListener('wheel', e => {
    e.preventDefault();
    if (deep) Scene.zoom(Math.exp(e.deltaY * 0.0012));
    else if (eye) { const r = part.getBoundingClientRect(); magnify(Math.exp(-e.deltaY * 0.0015), e.clientX - r.left, e.clientY - r.top); }
    wake();
  }, { passive: false });
}
$('nearer').addEventListener('click', () => { if (solid) Scene.zoom(1 / 1.4); else if (eye) magnify(1.5); wake(); });
$('farther').addEventListener('click', () => { if (solid) Scene.zoom(1.4); else if (eye) magnify(1 / 1.5); wake(); });
$('follow').addEventListener('click', () => { if (eye || !solid) lookFrom(cam.mode === 'car' ? 'all' : 'car'); });
$('whole').addEventListener('click', () => { if (solid) { Scene.reset(); wake(); } else lookFrom('all'); });

/* ---- the details on a phone: a sheet pulled up from below the map ---- */
const sheet = $('sheet'), upright = matchMedia('(max-width: 820px) and (orientation: portrait)');
let covered = false, pull = null;
function unfold(open) {
  sheet.classList.toggle('open', open);
  sheet.style.removeProperty('--pull');
  $('grip').setAttribute('aria-expanded', open);
  if (!open) sheet.scrollTop = 0;
  covered = open && upright.matches && !document.querySelector('.panel.swapped');
  if (!open && upright.matches) turnTo('drive');
  if (!covered) wake();
}
for (const part of [$('grip'), document.querySelector('.dash')]) {
  part.addEventListener('pointerdown', e => {
    if (!upright.matches || e.button || pull || part !== $('grip') && sheet.classList.contains('open')) return;
    part.setPointerCapture(e.pointerId);
    pull = { id: e.pointerId, from: e.clientY, at: e.clientY, before: e.timeStamp, speed: 0, open: sheet.classList.contains('open') };
    covered = false;
    wake();
  });
  part.addEventListener('pointermove', e => {
    if (!pull || pull.id !== e.pointerId) return;
    pull.speed = 0.6 * pull.speed + 0.4 * (e.clientY - pull.at) / Math.max(e.timeStamp - pull.before, 1);
    pull.at = e.clientY; pull.before = e.timeStamp;
    const room = sheet.clientHeight - parseFloat(getComputedStyle(sheet.closest('.panel')).getPropertyValue('--peek')), by = e.clientY - pull.from;
    if (Math.abs(by) > 5) sheet.classList.add('pulled');
    sheet.style.setProperty('--pull', Math.max(pull.open ? 0 : -room, Math.min(pull.open ? room : 0, by)) + 'px');
  });
  for (const kind of ['pointerup', 'pointercancel']) part.addEventListener(kind, e => {
    if (!pull || pull.id !== e.pointerId) return;
    const by = pull.at - pull.from, was = pull.open, touched = Math.abs(by) < 6 && kind === 'pointerup', fast = Math.abs(pull.speed) > 0.35;
    pull = null;
    sheet.classList.remove('pulled');
    unfold(touched ? !was : fast ? by < 0 : Math.abs(by) > 90 ? by < 0 : was);
  });
}
$('grip').addEventListener('keydown', e => { if (e.key === 'Enter' || e.key === ' ') { e.preventDefault(); unfold(!sheet.classList.contains('open')); } });
upright.addEventListener('change', () => unfold(false));

$('never').addEventListener('click', () => choose(null));
$('go').addEventListener('click', async () => {
  const [x, y] = chosen;
  choose(null);
  await send({ do: 'goal', x, y });
});
$('stop').addEventListener('click', async () => { const following = s && s.follow; choose(null); if (await send({ do: 'stop' })) note(following ? 'Araç durduruldu.' : 'Hedef iptal edildi.'); });
$('forget').addEventListener('click', async () => {
  if (confirm('Evin kayıtlı haritası silinsin mi? Araç şu an durduğu yerden yeni bir haritaya başlar.')) await send({ do: 'forget' });
});
fetch('/session').then(r => r.json()).then(a => { $('logout').hidden = !a.password; });
$('logout').addEventListener('click', async () => {
  try { await fetch('/logout', { method: 'POST', headers: { 'Content-Type': 'application/json' }, body: '{}' }); } finally { location.reload(); }
});
document.addEventListener('visibilitychange', () => { if (!document.hidden) wake(); });
addEventListener('resize', () => { eye = null; if (s) { drawFront(replay ? seen : s); drawAhead(); wake(); } });
