'use strict';
const $ = id => document.getElementById(id);
const canvas = $('view'), ctx = canvas.getContext('2d');
const css = getComputedStyle(document.documentElement);
const colour = Object.fromEntries(['floor', 'wall', 'low', 'path', 'accent', 'text', 'surface', 'ok', 'wait', 'bad'].map(k => [k, css.getPropertyValue('--' + k).trim()]));
const number = (n, digits) => n.toLocaleString('tr-TR', { minimumFractionDigits: digits, maximumFractionDigits: digits });

// what has to happen before the car can drive itself (rover/car.py)
const HINDRANCES = {
  stm32_missing: ['STM32 bağlı değil', 'Pi, STM32’nin seri portunu açamıyor. Kabloya bak.', 'bad'],
  stm32_silent: ['STM32 susuyor', 'Kartın beslemesine ve seri kabloya bak.', 'bad'],
  emergency: ['Acil stop basılı', 'Araçtaki kırmızı düğmeyi çevirip aç.', 'bad'],
  stopped: ['Kumandada STOP basılı', 'STOP’u bırak, çubukları yarım saniye ortada tut.', 'bad'],
  lidar: ['LiDAR çalışmıyor', 'Araç LiDAR olmadan kendi sürmez. USB kablosuna bak.', 'bad'],
  gyro: ['Jiroskop susuyor', 'Araç jiroskop olmadan kendi sürmez. GY-87’nin kablosuna bak.', 'bad'],
  ranges: ['Mesafe sensörü çalışmıyor', 'Biri bile eksikse araç kendi sürmez. Aşağıda hangisi olduğu yazıyor.', 'bad'],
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
const BATTERY_LOW = 10.2;

let s = null, shape = null, map = null, mapImage = null, chosen = null, heard = 0, noteTimer = 0;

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

/* ---- the map: the car's own frame in metres, x (where it looked at the start) up, y to the left ---- */
function view() {
  const w = canvas.clientWidth, h = canvas.clientHeight, pad = 32;
  const points = [s.pose, s.goal, chosen].filter(Boolean);
  let x0 = Math.min(...points.map(p => p[0])) - 1, x1 = Math.max(...points.map(p => p[0])) + 1;
  let y0 = Math.min(...points.map(p => p[1])) - 1, y1 = Math.max(...points.map(p => p[1])) + 1;
  if (map) { x0 = Math.min(x0, map.x); x1 = Math.max(x1, map.x + map.w * map.res); y0 = Math.min(y0, map.y); y1 = Math.max(y1, map.y + map.h * map.res); }
  const k = Math.min((w - 2 * pad) / (y1 - y0), (h - 2 * pad) / (x1 - x0), 160);
  return { k, left: w / 2 + k * (y0 + y1) / 2, top: h / 2 + k * (x0 + x1) / 2 };
}

async function readMap(m) {
  if (!m) { map = mapImage = null; return; }
  const bytes = Uint8Array.from(atob(m.cells), c => c.charCodeAt(0));
  const cells = new Uint8Array(await new Response(new Blob([bytes]).stream().pipeThrough(new DecompressionStream('deflate'))).arrayBuffer());
  const paint = [[0, 0, 0, 0], ...['floor', 'wall', 'low'].map(k => [1, 3, 5].map(i => parseInt(colour[k].slice(i, i + 2), 16)).concat(255))];
  const image = new ImageData(m.w, m.h);
  cells.forEach((c, i) => image.data.set(paint[c], i * 4));
  const c = document.createElement('canvas');
  c.width = m.w; c.height = m.h;
  c.getContext('2d').putImageData(image, 0, 0);
  mapImage = c; map = m;
  draw();
}

function pairs(flat, each) { for (let i = 0; i < flat.length; i += 2) each(flat[i] / 100, flat[i + 1] / 100, i); }

function draw() {
  const ratio = window.devicePixelRatio || 1, w = canvas.clientWidth, h = canvas.clientHeight;
  if (canvas.width !== Math.round(w * ratio) || canvas.height !== Math.round(h * ratio)) {
    canvas.width = Math.round(w * ratio); canvas.height = Math.round(h * ratio);
  }
  ctx.setTransform(ratio, 0, 0, ratio, 0, 0);
  ctx.clearRect(0, 0, w, h);
  if (!s || !shape) return;
  const v = view(), px = 1 / v.k;
  ctx.transform(0, -v.k, -v.k, 0, v.left, v.top);
  if (mapImage) {
    ctx.imageSmoothingEnabled = false;
    ctx.drawImage(mapImage, map.x, map.y, map.w * map.res, map.h * map.res);
  }
  ctx.fillStyle = colour.text;
  pairs(s.scan, (x, y) => ctx.fillRect(x - px, y - px, 2 * px, 2 * px));
  if (s.path.length) {
    ctx.beginPath();
    pairs(s.path, (x, y, i) => i ? ctx.lineTo(x, y) : ctx.moveTo(x, y));
    ctx.strokeStyle = colour.path; ctx.lineWidth = 3 * px; ctx.lineJoin = 'round';
    ctx.stroke();
  }
  if (s.goal && s.autonomy === 'driving') target(s.goal, colour.path, px);
  if (chosen) target(chosen, colour.accent, px);
  car(px);
}

function target([x, y], paint, px) {
  ctx.strokeStyle = ctx.fillStyle = paint; ctx.lineWidth = 2.5 * px;
  ctx.beginPath(); ctx.arc(x, y, Math.max(0.12, 9 * px), 0, 7); ctx.stroke();
  ctx.beginPath(); ctx.arc(x, y, Math.max(0.035, 3 * px), 0, 7); ctx.fill();
}

function tone(r) { return r === null ? 'dead' : r < 0 ? 'none' : r < 0.2 ? 'close' : r < 0.4 ? 'near' : ''; }

function car(px) {
  const [x, y, heading] = s.pose, l = shape.length / 2, b = shape.width / 2;
  ctx.save();
  ctx.translate(x, y); ctx.rotate(heading);
  shape.sensors.forEach((sensor, i) => {                    // what each one sees, up to its reach on the map
    const r = s.ranges[i];
    if (!sensor.fitted || r === null) return;
    const far = r < 0 ? 0.6 : Math.min(r, 0.6), look = sensor.look * Math.PI / 180;
    ctx.fillStyle = { close: colour.bad, near: colour.wait }[tone(r)] || colour.path;
    ctx.globalAlpha = 0.22;
    ctx.beginPath(); ctx.moveTo(sensor.x, sensor.y); ctx.arc(sensor.x, sensor.y, far, look - 0.2, look + 0.2); ctx.fill();
    ctx.globalAlpha = 1;
  });
  ctx.fillStyle = '#4c4663';
  for (const wx of [-0.11, 0.11]) for (const wy of [-0.13, 0.13]) ctx.fillRect(wx - 0.05, wy - 0.024, 0.1, 0.048);
  ctx.fillStyle = colour.accent;
  ctx.beginPath();
  ctx.moveTo(l, -0.07); ctx.lineTo(l, 0.07); ctx.lineTo(0.13, 0.1); ctx.lineTo(-l, 0.1); ctx.lineTo(-l, -0.1); ctx.lineTo(0.13, -0.1);
  ctx.closePath(); ctx.fill();
  ctx.fillStyle = colour.surface;
  ctx.beginPath(); ctx.moveTo(0.14, 0); ctx.lineTo(0.05, 0.05); ctx.lineTo(0.05, -0.05); ctx.closePath(); ctx.fill();
  ctx.strokeStyle = colour.accent; ctx.globalAlpha = 0.6; ctx.lineWidth = 1.5 * px;
  ctx.strokeRect(-l, -b, 2 * l, 2 * b);
  ctx.restore();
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
  set('battery', s.battery ? `Batarya ${number(s.battery, 1)} V` : '', 'battery' + (s.battery && s.battery < BATTERY_LOW ? ' low' : ''));
  set('speed', number(Math.abs(s.speed), 2) + ' m/s');
  set('limit', s.working.stm32 ? number(s.limit, 2) + ' m/s' : '–');
  set('left', s.left === null ? '–' : number(s.left, 1) + ' m');
  set('quality', '%' + Math.round(s.quality * 100), s.quality < 0.5 ? 'bad' : '');

  const ranges = s.ranges.map((r, i) => {
    const e = document.createElement('span');
    const fitted = !shape || shape.sensors[i].fitted;
    e.className = fitted ? tone(r) : 'none';
    e.textContent = !fitted ? 'yok' : r === null ? 'bozuk' : r < 0 ? 'boş' : number(r, 2);
    return e;
  }).reverse();
  $('ranges').replaceChildren(...ranges);

  const parts = Object.entries(PARTS).map(([k, name]) => [name, s.working[k] ? ['çalışıyor', 'ok'] : ['cevap yok', 'bad']]);
  parts.push(['Kamera', CAMERA[s.camera]]);
  $('parts').replaceChildren(...parts.map(([name, [text, className]]) => {
    const row = document.createElement('div'), dt = document.createElement('dt'), dd = document.createElement('dd');
    dt.textContent = name; dd.textContent = text; dd.className = className;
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
    requestAnimationFrame(draw);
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
  draw();
}
canvas.addEventListener('click', e => {
  if (!s) return;
  const v = view(), r = canvas.getBoundingClientRect();
  choose([(v.top - (e.clientY - r.top)) / v.k, (v.left - (e.clientX - r.left)) / v.k]);
});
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
addEventListener('resize', draw);
noteTimer = setTimeout(() => { $('hint').hidden = true; }, 8000);
connect();
film();
