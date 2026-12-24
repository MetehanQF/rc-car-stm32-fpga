'use strict';
const $ = id => document.getElementById(id);
const canvas = $('view'), ctx = canvas.getContext('2d');
const css = getComputedStyle(document.documentElement);
const colour = Object.fromEntries(['wall', 'low', 'path', 'accent', 'text', 'surface', 'bad'].map(k => [k, css.getPropertyValue('--' + k).trim()]));

const STATES = {
  calibrating: ['Hazırlanıyor', 'Jiroskop kalibre ediliyor, rover hareketsiz.'],
  idle: ['Bekliyor', 'Hedef bekleniyor.'],
  driving: ['Hedefe gidiyor', 'Yeni bir şey gördükçe yolunu baştan hesaplıyor.'],
  arrived: ['Hedefe ulaştı', 'Yeni bir hedef verebilirsin.', 'ok'],
  unreachable: ['Yol yok', 'Rover hedefe giden, sığabileceği bir yol bulamadı.', 'bad'],
  stuck: ['Sıkıştı', 'Uzun süre ilerleyemediği için durdu. Başka bir hedef dene.', 'bad'],
  lost: ['Konumunu kaybetti', 'LiDAR verisi haritayla eşleşmiyor, güvenlik için durdu.', 'bad'],
};
const HINTS = {
  goal: "Rover'ın gitmesini istediğin yere tıkla.",
  tall: "Kutuyu koymak istediğin yere tıkla. LiDAR bunu görür.",
  low: "Alçak kutuyu koymak istediğin yere tıkla. LiDAR bunu göremez.",
};
const ERRORS = { 'outside the room': 'Orası odanın dışında.', 'too close to the rover': "Rover'a çok yakın. Biraz uzağa koy." };

let s = null, room = null, map = null, mapImage = null, tool = 'goal', used = false, hintTimer = 0;

async function send(command) {
  try {
    const r = await fetch('/command', { method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify(command) });
    if (r.ok) return true;
    const { error } = await r.json();
    hint(ERRORS[error] || 'Komut uygulanamadı.', 3000);
  } catch { hint('Simülatöre ulaşılamadı.', 3000); }
  return false;
}

function hint(text, ms) {
  clearTimeout(hintTimer);
  $('hint').textContent = text;
  $('hint').hidden = !text;
  if (ms) hintTimer = setTimeout(() => { $('hint').hidden = true; }, ms);
}

// room coordinates (metres, y up) to canvas pixels
function view() {
  const w = canvas.clientWidth, h = canvas.clientHeight, pad = 28;
  const k = Math.min((w - 2 * pad) / room.width, (h - 2 * pad) / room.height);
  return { k, x: (w - k * room.width) / 2, y: (h + k * room.height) / 2 };
}

function readMap(m) {
  const raw = atob(m.cells), img = new ImageData(m.w, m.h);
  const paint = [[0, 0, 0, 0], [38, 34, 54, 255], [196, 181, 253, 255], [251, 191, 36, 255]];
  for (let i = 0; i < raw.length; i++) img.data.set(paint[raw.charCodeAt(i)], i * 4);
  const c = document.createElement('canvas');
  c.width = m.w; c.height = m.h;
  c.getContext('2d').putImageData(img, 0, 0);
  mapImage = c; map = m;
}

function draw() {
  const ratio = window.devicePixelRatio || 1, w = canvas.clientWidth, h = canvas.clientHeight;
  if (canvas.width !== Math.round(w * ratio) || canvas.height !== Math.round(h * ratio)) {
    canvas.width = Math.round(w * ratio); canvas.height = Math.round(h * ratio);
  }
  ctx.setTransform(ratio, 0, 0, ratio, 0, 0);
  ctx.clearRect(0, 0, w, h);
  if (!s || !room) return;
  const v = view(), px = 1 / v.k;
  ctx.translate(v.x, v.y);
  ctx.scale(v.k, -v.k);

  if (mapImage) {                       // the map lives in the rover's own frame, which starts at its start pose
    ctx.save();
    ctx.translate(room.start[0], room.start[1]);
    ctx.rotate(room.start[2]);
    ctx.imageSmoothingEnabled = false;
    ctx.drawImage(mapImage, map.x, map.y, map.w * map.res, map.h * map.res);
    ctx.restore();
  }
  if ($('showRoom').checked) {
    ctx.lineWidth = 1.2 * px;
    ctx.save();                         // furniture may stick out through the walls; show only the room
    ctx.beginPath(); ctx.rect(-px, -px, room.width + 2 * px, room.height + 2 * px); ctx.clip();
    for (const shape of room.shapes) {
      ctx.beginPath();
      shape.points.forEach((p, i) => i ? ctx.lineTo(...p) : ctx.moveTo(...p));
      ctx.closePath();
      ctx.strokeStyle = shape.low ? '#a07c1c' : '#6f6888';
      ctx.stroke();
    }
    ctx.restore();
  }
  if ($('showScan').checked) {
    ctx.fillStyle = colour.text;
    const d = 2 * px;
    for (const [x, y] of s.scan) ctx.fillRect(x - d / 2, y - d / 2, d, d);
  }
  if (s.path.length > 1) {
    ctx.beginPath();
    s.path.forEach((p, i) => i ? ctx.lineTo(...p) : ctx.moveTo(...p));
    ctx.strokeStyle = colour.path; ctx.lineWidth = 3 * px; ctx.lineJoin = 'round';
    ctx.stroke();
  }
  if (s.goal) {
    ctx.strokeStyle = colour.path; ctx.lineWidth = 2.5 * px;
    ctx.beginPath(); ctx.arc(s.goal[0], s.goal[1], 0.12, 0, 7); ctx.stroke();
    ctx.fillStyle = colour.path;
    ctx.beginPath(); ctx.arc(s.goal[0], s.goal[1], 0.035, 0, 7); ctx.fill();
  }
  rover(s.pose, px);
}

function rover([x, y, th], px) {
  ctx.save();
  ctx.translate(x, y); ctx.rotate(th);
  ctx.fillStyle = '#4c4663';
  for (const wx of [-0.11, 0.11]) for (const wy of [-0.13, 0.13]) ctx.fillRect(wx - 0.05, wy - 0.024, 0.1, 0.048);
  ctx.fillStyle = colour.accent;
  ctx.beginPath();
  ctx.moveTo(0.174, -0.07); ctx.lineTo(0.174, 0.07); ctx.lineTo(0.13, 0.1); ctx.lineTo(-0.174, 0.1);
  ctx.lineTo(-0.174, -0.1); ctx.lineTo(0.13, -0.1); ctx.closePath(); ctx.fill();
  ctx.fillStyle = colour.surface;
  ctx.beginPath(); ctx.arc(-0.045, 0, 0.04, 0, 7); ctx.fill();
  ctx.beginPath(); ctx.moveTo(0.14, 0); ctx.lineTo(0.06, 0.045); ctx.lineTo(0.06, -0.045); ctx.closePath(); ctx.fill();
  ctx.restore();
  ctx.strokeStyle = s.collisions ? colour.bad : 'rgba(167,139,250,.55)';
  ctx.lineWidth = 1.5 * px;
  ctx.save(); ctx.translate(x, y); ctx.rotate(th); ctx.strokeRect(-0.174, -0.158, 0.348, 0.316); ctx.restore();
}

const number = (n, digits) => n.toLocaleString('tr-TR', { minimumFractionDigits: digits, maximumFractionDigits: digits });
function panel() {
  const [title, detail, tone] = STATES[s.state];
  if ($('state').textContent !== title) {
    $('state').textContent = title;
    $('state').className = 'state ' + (tone || '');
    $('detail').textContent = detail;
  }
  $('left').textContent = s.left === null ? '–' : number(s.left, 1) + ' m';
  $('speed').textContent = number(Math.abs(s.speed), 2) + ' m/s';
  $('driven').textContent = number(s.driven, 1) + ' m';
  $('error').textContent = number(s.error, 1) + ' cm';
  $('quality').textContent = '%' + Math.round(s.quality * 100);
  $('collisions').textContent = s.collisions;
  $('collisions').className = s.collisions ? 'bad' : '';
  $('tof').textContent = [...s.tof].reverse().map(r => r === null ? 'boş' : number(r, 2)).join(' · ');
  $('foot').textContent = `Oda ${s.seed}. Gerçek zamanın ${number(s.rate, 1)} katı hızla çalışıyor.`;
}

const events = new EventSource('/events');
events.onmessage = e => {
  s = JSON.parse(e.data);
  if (s.room) { if (!room || room.start.join() !== s.room.start.join()) mapImage = null; room = s.room; }
  if (s.map) readMap(s.map);
  $('offline').hidden = true;
  panel();
  requestAnimationFrame(draw);
};
events.onerror = () => { $('offline').hidden = false; };

canvas.addEventListener('click', async e => {
  if (!room) return;
  const v = view(), box = canvas.getBoundingClientRect();
  const x = (e.clientX - box.left - v.x) / v.k, y = (v.y - (e.clientY - box.top)) / v.k;
  const ok = await send(tool === 'goal' ? { do: 'goal', x, y } : { do: 'box', size: tool, x, y });
  if (ok && !used) { used = true; hint(''); }
});
function choose(group, button) {
  for (const b of group.children) b.setAttribute('aria-pressed', b === button);
}
$('tools').addEventListener('click', e => {
  if (!e.target.dataset.tool) return;
  tool = e.target.dataset.tool;
  choose($('tools'), e.target);
  hint(HINTS[tool], 4000);
});
$('speeds').addEventListener('click', async e => {
  if (e.target.dataset.speed && await send({ do: 'speed', value: +e.target.dataset.speed })) choose($('speeds'), e.target);
});
$('stop').addEventListener('click', () => send({ do: 'stop' }));
$('room').addEventListener('click', async () => {
  if (await send({ do: 'room', seed: Math.floor(Math.random() * 10000) })) { used = false; hint(HINTS[tool]); }
});
for (const id of ['showRoom', 'showScan']) $(id).addEventListener('change', draw);
addEventListener('resize', draw);
