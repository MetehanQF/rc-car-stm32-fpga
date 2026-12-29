'use strict';
/* What the car's pages share: small helpers, the one selection every view follows (a wire or a part), the box that
   tells about it, the 2D schematic, the notes kept on the car (/notlar, notes.py) and the bar between the pages.
   Loaded after arac-veri.js; the names here are global, so pages do not declare them again. */
const $ = (s, r = document) => r.querySelector(s);
const $$ = (s, r = document) => [...r.querySelectorAll(s)];
const esc = s => String(s ?? '').replace(/[&<>"']/g, c => ({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));
const paint = root => { for (const e of root.querySelectorAll('[data-c]')) e.style.background = `var(${e.dataset.c})`;
  for (const e of root.querySelectorAll('[data-a]')) { e.style.setProperty('--a', `var(${e.dataset.a})`); e.style.setProperty('--b', `var(${e.dataset.b})`); } };
const probe = document.createElement('i'); probe.style.display = 'none'; document.body.appendChild(probe);
const css = v => { probe.style.color = 'var(' + v + ')'; return getComputedStyle(probe).color; };
const sakin = () => matchMedia('(prefers-reduced-motion: reduce)').matches;
const { CLS, CATS, PARTS, W, PINS, HOLES, NEW, MATS, PBY, WBY, nameOf, wtitle, connOf } = ARAC;
const plen = ARAC.plen;
/* the little markdown the repo's documents use: **bold**, *italic*, `code`, [text](link) -> text */
const md = s => esc(s).replace(/`([^`]+)`/g, '<code>$1</code>').replace(/\*\*([^*]+)\*\*/g, '<b>$1</b>')
  .replace(/\*([^*]+)\*/g, '<i>$1</i>').replace(/\[([^\]]+)\]\([^)]*\)/g, '$1');
const tarih = t => new Date(t * 1000).toLocaleDateString('tr-TR', {day: 'numeric', month: 'short', year: 'numeric'});

/* ------------------------------------------------------------------ the bar between the pages */
const SAYFALAR = [['baglanti', 'Bağlantı'], ['montaj', 'Montaj'], ['baski', 'Baskı'], ['malzeme', 'Malzeme'], ['denemeler', 'Denemeler'], ['kumanda', 'Kumanda']];
function serit(aktif) {
  const el = $('#serit');
  if (el) el.innerHTML = `<a class="geri" href="./">← Panel</a>` +
    SAYFALAR.map(([p, t]) => `<a href="${p}"${p === aktif ? ' aria-current="page"' : ''}>${t}</a>`).join('');
}

/* ------------------------------------------------------------------ the lists uret.js makes from the repo */
let VERI = null;
const veriYukle = async () => VERI || (VERI = await (await fetch('arac-veri.json', {cache: 'no-cache'})).json());

/* ------------------------------------------------------------------ notes kept on the car */
const Notlar = {
  hepsi: {},
  async yukle() {
    const r = await fetch('notlar', {cache: 'no-store'});
    if (!r.ok) throw new Error(r.status === 401 ? 'oturum kapanmış, sayfayı yenile' : 'notlar okunamadı (' + r.status + ')');
    this.hepsi = await r.json();
    return this.hepsi;
  },
  al(ad) { const n = this.hepsi[ad]; return n ? n.v : undefined; },
  zaman(ad) { const n = this.hepsi[ad]; return n ? n.t : undefined; },
  async koy(ad, deger) {
    if (deger === '' || deger === false) deger = null;
    const r = await fetch('notlar', {method: 'POST', headers: {'Content-Type': 'application/json'}, body: JSON.stringify({name: ad, value: deger})});
    if (!r.ok) { durum(r.status === 401 ? 'Kaydedilmedi: oturum kapanmış, sayfayı yenile.' : 'Kaydedilmedi (' + r.status + ').', true); throw new Error('not kept'); }
    if (deger === null) delete this.hepsi[ad]; else this.hepsi[ad] = {v: deger, t: Math.floor(Date.now() / 1000)};
    durum('Kaydedildi.');
  }
};
let durumSaat;
function durum(t, kotu) {
  let el = $('#durum');
  if (!el) { el = document.createElement('div'); el.id = 'durum'; el.setAttribute('role', 'status'); document.body.appendChild(el); }
  el.textContent = t; el.classList.toggle('kotu', !!kotu); el.classList.add('acik');
  clearTimeout(durumSaat); durumSaat = setTimeout(() => el.classList.remove('acik'), kotu ? 6000 : 1600);
}

/* ------------------------------------------------------------------ the one selection */
let sel = null;                     // {type:'w'|'p', id}
const listeners = [];
function select(type, id, from) {
  sel = (sel && sel.type === type && sel.id === id) || type === null ? null : {type, id};
  listeners.forEach(f => f(sel, from));
}
const tusla = (el, go) => { el.addEventListener('click', go); el.addEventListener('keydown', e => { if (e.key === 'Enter' || e.key === ' ') { e.preventDefault(); go(); } }); };

function renderInfo(s) {
  const el = $('#info');
  if (!el) return;
  if (!s) { el.innerHTML = '<h3>Seçili</h3><p class="note">3D modelde ya da şemada bir kabloya ya da parçaya tıkla.</p>'; return; }
  if (s.type === 'w') {
    const w = WBY[s.id];
    el.innerHTML = `<h3><span class="k">${w.k}</span> ${esc(wtitle(w))}${w.opt ? '<span class="opt-tag">isteğe bağlı</span>' : ''}</h3>
      <dl><dt>Nereden</dt><dd>${esc(w.ft)}</dd><dt>Nereye</dt><dd>${esc(w.tt)}</dd>
      <dt>Kablo</dt><dd>${esc(w.mat)}</dd><dt>Uçlar</dt><dd>${esc(w.uc)}</dd>
      <dt>Kesim</dt><dd>${w.cutTxt}${w.r.length > 1 ? ` · toplam ${w.total} cm` : ''}${w.p.length > 1 ? ' · çift' : ''}${w.n ? ` · ${w.n} damar` : ''}</dd>
      <dt>Geçiş</dt><dd>${esc(w.gec)}</dd>${w.not ? `<dt>Not</dt><dd>${esc(w.not)}</dd>` : ''}</dl>
      <div class="links">${[w.f, w.t, w.t2].filter(Boolean).map(id => `<button data-p="${id}">${id}</button>`).join('')}</div>`;
  } else {
    const p = PBY[s.id];
    el.innerHTML = `<h3><span class="k">${p.id}</span> ${esc(p.ad)}${p.yeni ? '<span class="new-tag">yeni</span>' : ''}</h3>
      <dl><dt>Yer</dt><dd>${esc(p.yer)}</dd><dt>Tutucu</dt><dd>${esc(p.tut)}</dd><dt>Sabitleme</dt><dd>${esc(p.vida)}</dd>${p.not ? `<dt>Not</dt><dd>${esc(p.not)}</dd>` : ''}
      <dt>Kablolar</dt><dd><div class="links">${connOf(p.id).map(k => `<button data-w="${k}">${k}</button>`).join('') || '—'}</div></dd></dl>`;
  }
  el.querySelectorAll('[data-p]').forEach(b => b.onclick = () => select('p', b.dataset.p, 'info'));
  el.querySelectorAll('[data-w]').forEach(b => b.onclick = () => select('w', b.dataset.w, 'info'));
}
listeners.push(renderInfo);

/* ------------------------------------------------------------------ 2D schematic (#schem, #legend, #schemInfo, #zin/#zout/#zfit) */
function semaCiz() {
  const svg = $('#schem');
  const B = {};
  const blk = (id, x, y, w, h, t, s, o = {}) => B[id] = {id, x, y, w, h, t, s, ...o};
  // top band: power and motors
  blk('BT1', 30, 40, 130, 100, 'BT1 Batarya', '3S2P 18650 + BMS');
  blk('J1', 200, 40, 46, 100, 'J1', 'XT60');
  blk('F1', 280, 60, 90, 40, 'F1 · 10 A', '');
  blk('S1', 404, 60, 100, 40, 'S1 · anahtar', '');
  blk('DP', 540, 40, 170, 100, 'DP dağıtım', '2 × Wago 221-415');
  blk('U1', 40, 220, 130, 80, 'U1 LM2596', '12 V → 5,0 V');
  blk('U2', 1200, 220, 130, 80, 'U2 XL4016', '12 V → 5,1 V');
  blk('U3', 560, 220, 200, 130, 'U3 BTS7960 sol', 'alt gövde, sol');
  blk('U4', 920, 220, 200, 130, 'U4 BTS7960 sağ', 'alt gövde, sağ');
  blk('M1', 400, 246, 110, 32, 'M1 ön sol', '');
  blk('M2', 400, 296, 110, 32, 'M2 arka sol', '');
  blk('M3', 780, 246, 110, 32, 'M3 ön sağ', '');
  blk('M4', 780, 296, 110, 32, 'M4 arka sağ', '');
  blk('LK1', 40, 360, 330, 110, 'LK1 lojik kart', '');
  blk('S2', 60, 520, 150, 56, 'S2 acil stop', '1NC · mantar kapakta');
  // control band
  blk('RB', 540, 600, 580, 70, '', '');
  blk('A2', 290, 630, 190, 90, 'A2 ESP32', 'VIN, GND ← LK1', {left: 1});
  blk('A3', 1250, 600, 320, 140, 'A3 Raspberry Pi 5', 'kabin');
  blk('CAM', 1360, 150, 110, 56, 'Kamera', 'tavan');
  blk('LID', 1480, 150, 100, 56, 'LiDAR C1', 'direk');
  blk('LA', 1480, 300, 100, 50, 'USB adaptör', 'kabin');
  blk('A1', 520, 740, 640, 280, 'A1 STM32F407 Discovery', 'kabin · 5V, GND ← LK1 (K17)');
  blk('IMU', 1250, 800, 170, 64, 'IMU GY-87', 'kabin · 5V, GND ← A1');
  blk('SK1', 540, 1090, 580, 64, 'SK1 sensör kartı', 'alt gövde, ön duvarın içi · 5V, GND ← LK1 (K31)');
  const tofs = [['T1','sol köşe 45°'],['T2','sol 30°'],['T3','orta 0°'],['T4','sağ 30°'],['T5','sağ köşe 45°']];
  tofs.forEach(([id, s], i) => blk(id, 520 + i * 125, 1220, 110, 58, id + ' VL53L1X', s));
  blk('QTR', 1145, 1220, 130, 58, 'QTR-8RC', 'tampon altı · 3,3 V');
  blk('Z1', 1290, 1220, 120, 58, 'Z1 FC-51', 'sol · 3,3 V');
  blk('Z2', 1425, 1220, 120, 58, 'Z2 FC-51', 'sağ · 3,3 V');

  // conductor colour per class
  const col = c => `var(${CLS[c].v})`;
  // orthogonal polyline offset to the left by d
  function off(pts, d) {
    const n = pts.length, seg = [];
    for (let i = 0; i < n - 1; i++) {
      const dx = Math.sign(pts[i+1][0] - pts[i][0]), dy = Math.sign(pts[i+1][1] - pts[i][1]);
      seg.push([dy * d, -dx * d]);                    // left normal (SVG y down): (dy, -dx)
    }
    return pts.map((p, i) => {
      const a = seg[i - 1], b = seg[i];
      if (!a) return [p[0] + b[0], p[1] + b[1]];
      if (!b) return [p[0] + a[0], p[1] + a[1]];
      return [p[0] + (a[0] || b[0]), p[1] + (a[1] || b[1])];
    });
  }
  const d = pts => 'M' + pts.map(p => p.join(' ')).join('L');
  // schematic wires: k, classes, list of polylines, label [x,y]
  const S = [
    ['K01',['g12'],[[[246,80],[280,80]]],[263,72]],
    ['K02',['g12'],[[[370,80],[404,80]]],[387,72]],
    ['K03',['g12'],[[[504,80],[540,80]]],[522,72]],
    ['K04',['gnd'],[[[246,120],[540,120]]],[400,113]],
    ['K07',['g12','gnd'],[[[560,140],[560,172],[105,172],[105,220]]],[330,165]],
    ['K05',['g12','gnd'],[[[600,140],[600,220]]],[620,182]],
    ['K08',['g12','gnd'],[[[710,95],[1265,95],[1265,220]]],[1000,88]],
    ['K06',['g12','gnd'],[[[710,115],[960,115],[960,220]]],[835,108]],
    ['K10',['mot','mot2'],[[[560,300],[536,300],[536,262],[510,262]]],[548,255]],
    ['K11',['mot','mot2'],[[[536,300],[536,312],[510,312]]],[548,330]],
    ['K12',['mot','mot2'],[[[920,300],[906,300],[906,262],[890,262]]],[908,255]],
    ['K13',['mot','mot2'],[[[906,300],[906,312],[890,312]]],[908,330]],
    ['K14',['v5','gnd'],[[[105,300],[105,360]]],[128,332]],
    ['K09',['v5','gnd'],[[[1265,300],[1265,600]]],[1290,450]],
    ['K19',['v5'],[[[110,470],[110,520]]],[86,498]],
    ['K20',['en'],[[[150,520],[150,470]]],[174,498],'K19'],
    ['K37',['v5'],[[[300,470],[300,500],[250,500],[250,940],[520,940]]],[274,620]],
    ['K23',['pwm'],[[[580,350],[580,600]],[[602,350],[602,600]],[[580,670],[580,740]],[[602,670],[602,740]]],[591,560]],
    ['K24',['pwm'],[[[940,350],[940,600]],[[962,350],[962,600]],[[940,670],[940,740]],[[962,670],[962,740]]],[951,560]],
    ['K22',['en'],[[[556,670],[556,740]]],[536,705]],
    ['K26',['uart'],[[[520,780],[500,780],[500,660],[480,660]],[[520,800],[490,800],[490,680],[480,680]]],[506,730]],
    ['K27',['uart'],[[[1160,780],[1200,780],[1200,700],[1250,700]],[[1160,800],[1215,800],[1215,720],[1250,720]]],[1232,690]],
    ['K36',['sen'],[[[1160,830],[1205,830],[1205,822],[1250,822]],[[1160,850],[1220,850],[1220,842],[1250,842]]],[1232,870]],
    ['K30',['dat'],[[[1415,206],[1415,600]]],[1438,420]],
    ['K28',['dat'],[[[1530,206],[1530,300]]],[1555,255]],
    ['K29',['dat'],[[[1530,350],[1530,600]]],[1555,470]],
    ['K32',['sen'],Array.from({length:15}, (_, i) => [[560 + i * 30, 1020],[560 + i * 30, 1090]]),[1020,1058]],
    ['K33',['sen'],tofs.map((_, i) => [[575 + i * 125, 1154],[575 + i * 125, 1220]]),[770,1190]],
    ['K34',['sen'],[[[1120,1140],[1210,1140],[1210,1220]]],[1232,1182]],
    ['K35',['sen'],[[[1120,1125],[1350,1125],[1350,1220]],[[1120,1110],[1485,1110],[1485,1220]]],[1420,1102]]
  ];
  const bundle = {K32:1, K33:1, K34:1, K35:1};
  let h = '';
  // zones
  h += `<rect class="zone" x="14" y="14" width="1326" height="560" rx="8"/><text class="zl" x="26" y="32">ALT GÖVDE · GÜÇ VE MOTORLAR</text>`;
  h += `<rect class="zone" x="1348" y="14" width="242" height="560" rx="8"/><text class="zl" x="1360" y="32">TAVAN · KAMERA, LIDAR</text>`;
  h += `<rect class="zone" x="14" y="588" width="1576" height="470" rx="8"/><text class="zl" x="26" y="606">KABİN VE KAPAK ÜSTÜ · KARTLAR</text>`;
  h += `<rect class="zone" x="14" y="1072" width="1576" height="226" rx="8"/><text class="zl" x="26" y="1090">ÖN TAMPON VE ÖN DUVAR · SENSÖRLER</text>`;
  // wires first (under blocks)
  for (const [k, cls, lines, lab, alias] of S) {
    const w = WBY[k];
    const dash = w && w.opt ? ' stroke-dasharray="7 5"' : '';
    let g = `<g class="w" data-k="${alias || k}" tabindex="0" role="button" aria-label="${k}: ${esc(w ? wtitle(w) : k)}">`;
    for (const ln of lines) {
      g += `<path class="hit" d="${d(ln)}"/>`;
      if (cls.length === 2) {
        g += `<path d="${d(off(ln, 2.6))}" stroke="${col(cls[0])}" stroke-width="2.2" fill="none"${dash}/>`;
        g += `<path d="${d(off(ln, -2.6))}" stroke="${col(cls[1])}" stroke-width="2.2" fill="none"${dash}/>`;
      } else {
        g += `<path d="${d(ln)}" stroke="${col(cls[0])}" stroke-width="${bundle[k] ? 2.6 : 2}" fill="none"${dash}/>`;
      }
    }
    g += `<text class="kl" x="${lab[0]}" y="${lab[1]}" text-anchor="middle">${k}</text></g>`;
    h += g;
  }
  // battery leads (part of the pack)
  h += `<path d="M160 80H200" stroke="${col('g12')}" stroke-width="2.2"/><path d="M160 120H200" stroke="${col('gnd')}" stroke-width="2.2"/>`;
  // junction dots
  for (const [x, y] of [[536,300],[906,300]]) h += `<circle cx="${x}" cy="${y}" r="3.4" fill="${col('mot')}"/>`;
  // blocks
  for (const b of Object.values(B)) {
    const isPart = !!PBY[b.id];
    h += `<g class="b"${isPart ? ` data-p="${b.id}" tabindex="0" role="button" aria-label="${esc(nameOf(b.id))}"` : ''}><rect class="blk${b.id === 'RB' ? '' : ''}" x="${b.x}" y="${b.y}" width="${b.w}" height="${b.h}" rx="4"/>`;
    if (b.t) {
      const small = b.h < 50;
      if (small) h += `<text class="bt" x="${b.x + b.w / 2}" y="${b.y + b.h / 2 + 5}" text-anchor="middle">${esc(b.t)}</text>`;
      else {
        const cx = b.left ? b.x + 12 : b.id === 'IMU' ? b.x + 100 : b.x + b.w / 2, an = b.left ? 'start' : 'middle', ty = ['U3','U4'].includes(b.id) ? b.y + 46 : (b.id === 'A1' ? b.y + 130 : b.id === 'LK1' ? b.y + 22 : b.id === 'SK1' ? b.y + 40 : b.y + b.h / 2 - (b.s ? 3 : -5));
        h += `<text class="bt" x="${cx}" y="${ty}" text-anchor="${an}">${esc(b.t)}</text>`;
        if (b.s) h += `<text class="bs" x="${cx}" y="${ty + 17}" text-anchor="${an}">${esc(b.s)}</text>`;
      }
    }
    h += `</g>`;
  }
  // pin labels
  const pl = (x, y, t, a = 'start', rot = 0) => `<text class="pn" x="${x}" y="${y}" text-anchor="${a}"${rot ? ` transform="rotate(${rot} ${x} ${y})"` : ''}>${esc(t)}</text>`;
  h += pl(180, 74, 'P+', 'middle') + pl(180, 114, 'P−', 'middle');
  h += pl(548, 84, '+12') + pl(548, 124, 'GND');
  for (const [u, x0] of [['U3', 560], ['U4', 920]]) {
    const hdr = ['RPWM','LPWM','R_EN','L_EN','VCC','GND','R_IS','L_IS'];
    hdr.forEach((t, i) => h += pl(x0 + 20 + i * 22 + 3, 343, t, 'start', -90));
    h += pl(x0 + 40, 236, 'B+ B−', 'middle') + pl(x0 + 8, 304, 'M±');
    // stubs to the LK1 note: R_EN+L_EN bridge, VCC, GND; IS pins unused
    const yb = 350;
    h += `<path d="M${x0+64} ${yb}v10M${x0+86} ${yb}v10M${x0+64} ${yb+10}H${x0+86}" stroke="${col('en')}" stroke-width="2" fill="none"/>`;
    h += `<path d="M${x0+108} ${yb}v10" stroke="${col('v5')}" stroke-width="2"/><path d="M${x0+130} ${yb}v10" stroke="${col('gnd')}" stroke-width="2"/>`;
    h += `<text class="pn" x="${x0+152}" y="${yb+12}" text-anchor="middle">×</text><text class="pn" x="${x0+174}" y="${yb+12}" text-anchor="middle">×</text>`;
    h += `<text class="bs" x="${x0+98}" y="${yb+28}" text-anchor="middle">EN · 5V · GND ← LK1 (K21, ${u === 'U3' ? 'K15' : 'K16'}) · × boşta</text>`;
  }
  // LK1 rows
  const rows = [['5V','v5','→ U3, U4, A1, A2, SK1, S2'],['GND','gnd','→ aynı kartlar'],['EN','en','S2 → U3, U4, RB']];
  rows.forEach(([t, c, s], i) => {
    const y = 400 + i * 22;
    h += `<text class="pn" x="54" y="${y + 4}">${t}</text><path d="M86 ${y}H180" stroke="${col(c)}" stroke-width="4" stroke-linecap="round"/><text class="bs" x="188" y="${y + 4}">${esc(s)}</text>`;
  });
  h += pl(110, 466, '5V', 'middle') + pl(150, 466, 'EN', 'middle') + pl(300, 466, 'ADC', 'middle');
  // RB: through lines, resistors to GND bar
  h += `<text class="bt" x="760" y="628" text-anchor="middle">RB 10 kΩ kartı</text><text class="bs" x="760" y="645" text-anchor="middle">kabin · her hat 10 kΩ ile GND'ye</text>`;
  for (const [x, c] of [[556,'en'],[580,'pwm'],[602,'pwm'],[940,'pwm'],[962,'pwm']]) {
    h += `<path d="M${x} 600V670" stroke="${col(c)}" stroke-width="2"/><path d="M${x} 628h6" stroke="var(--ink)" stroke-width="1.2"/>`;
    h += `<rect x="${x + 3}" y="630" width="6" height="16" fill="var(--bg)" stroke="var(--ink)" stroke-width="1.2"/><path d="M${x + 6} 646V658" stroke="var(--ink)" stroke-width="1.2"/>`;
  }
  h += `<path d="M562 658H1100" stroke="${col('gnd')}" stroke-width="2"/><text class="pn" x="1104" y="662">GND</text>`;
  h += `<path d="M556 600V586" stroke="${col('en')}" stroke-width="2"/><text class="pn" x="548" y="592" text-anchor="end">EN ← LK1 (K22)</text>`;
  // A1 pins
  [['PD1',556],['PC6',580],['PB5',602],['PB0',940],['PB1',962]].forEach(([t, x]) => h += pl(x + 3, 748, t, 'end', -90));
  h += pl(528, 784, 'PA2 TX') + pl(528, 804, 'PA3 RX') + pl(528, 944, 'PC1 ADC');
  h += pl(1152, 784, 'PD8 TX', 'end') + pl(1152, 804, 'PD9 RX', 'end') + pl(1152, 834, 'PB8 SCL1', 'end') + pl(1152, 854, 'PB7 SDA1', 'end');
  const bot = ['PA8 SCL3','PC9 SDA3','PE7 XS T5','PE8 XS T4','PE9 XS T3','PE10 XS T2','PE11 XS T1','PE2 Q1','PE4 Q3','PE5 Q6','PE6 Q8','PE13 Z1','PE12 Z2','3V','GND'];
  bot.forEach((t, i) => h += pl(560 + i * 30 + 3, 1012, t, 'start', -90));
  // ESP32 / Pi / IMU pins
  h += pl(472, 664, 'RX2 16', 'end') + pl(472, 684, 'TX2 17', 'end');
  h += pl(1258, 704, 'pin 10 RXD') + pl(1258, 724, 'pin 8 TXD');
  h += pl(1265, 614, 'USB-C', 'middle') + pl(1415, 614, 'CAM1', 'middle') + pl(1530, 614, 'USB', 'middle');
  h += pl(1258, 826, 'SCL') + pl(1258, 846, 'SDA');
  // SK1 groups
  const grp = [[560,590,'I²C'],[620,740,'XSHUT'],[770,860,'QTR'],[890,920,'Z1 Z2'],[950,980,'3V3 GND']];
  grp.forEach(([a, b, t]) => h += `<path d="M${a} 1098H${b}" stroke="var(--grey)" stroke-width="1"/><text class="pn" x="${(a + b) / 2}" y="1110" text-anchor="middle">${t}</text>`);
  // pi kicker
  h += `<text class="bs" x="1470" y="728" text-anchor="middle">GND: pin 6 ↔ A1 GND (K27)</text>`;
  svg.innerHTML = h;

  // legend
  const sw = c => `<span class="sw" data-c="${CLS[c].v}"></span>`;
  const swp = (a, b) => `<span class="sw pair" data-a="${CLS[a].v}" data-b="${CLS[b].v}"></span>`;
  $('#legend').innerHTML = [[swp('g12','gnd'),'+12 V / GND çifti'],[sw('g12'),'+12 V'],[sw('gnd'),'GND'],[swp('mot','mot2'),'motor'],[swp('v5','gnd'),'5 V / GND'],[sw('en'),'EN · acil stop'],[sw('pwm'),'PWM'],[sw('uart'),'UART'],[sw('sen'),'sensör · I²C'],[sw('dat'),'USB · kamera · LiDAR'],['<span class="sw dash"></span>','isteğe bağlı']]
    .map(([s, t]) => `<span>${s}${t}</span>`).join('');
  paint($('#legend'));

  // interaction
  svg.querySelectorAll('g.w').forEach(g => {
    const go = () => select('w', g.dataset.k, 'schem');
    g.addEventListener('click', go);
    g.addEventListener('keydown', e => { if (e.key === 'Enter' || e.key === ' ') { e.preventDefault(); go(); } });
  });
  svg.querySelectorAll('g.b[data-p]').forEach(g => {
    const go = () => select('p', g.dataset.p, 'schem');
    g.addEventListener('click', go);
    g.addEventListener('keydown', e => { if (e.key === 'Enter' || e.key === ' ') { e.preventDefault(); go(); } });
  });
  listeners.push(s => {
    const si = $('#schemInfo');
    if (!s) si.textContent = 'Bir kabloya ya da kutuya tıkla.';
    else {
      const w = WBY[s.id];
      si.innerHTML = (s.type === 'w'
        ? `<b>${s.id}</b> ${esc(wtitle(w))}: ${esc(w.mat)}, ${w.cutTxt}, ${esc(w.gec)}.`
        : `<b>${s.id}</b> ${esc(nameOf(s.id))}: ${esc(PBY[s.id].yer)}.`) + ' <a href="#uc-boyut">3D’de gör</a>';
    }
    svg.classList.toggle('has-sel', !!s && s.type === 'w');
    svg.querySelectorAll('g.w').forEach(g => g.classList.toggle('on', !!s && s.type === 'w' && (g.dataset.k === s.id || (s.id === 'K19' && g.dataset.k === 'K19'))));
    svg.querySelectorAll('g.b').forEach(g => g.classList.toggle('on', !!s && ((s.type === 'p' && g.dataset.p === s.id) || (s.type === 'w' && [WBY[s.id].f, WBY[s.id].t, WBY[s.id].t2].includes(g.dataset.p)))));
  });
  // zoom
  let z = 1;
  const setZ = v => { z = Math.max(.6, Math.min(2.4, v)); svg.style.minWidth = (1180 * z) + 'px'; svg.style.width = z === 1 ? '100%' : (1600 * z * .82) + 'px'; };
  const fit = () => { z = 1; svg.style.minWidth = '0'; svg.style.width = '100%'; };
  $('#zin').onclick = () => setZ(z * 1.25); $('#zout').onclick = () => setZ(z / 1.25); $('#zfit').onclick = fit;}
/* what is wrong, drawn on the schematic: red boxes and red wire codes */
function semaAriza(parcalar, kablolar) {
  $$('#schem g.b[data-p]').forEach(g => g.classList.toggle('ariza', parcalar.has(g.dataset.p)));
  $$('#schem g.w').forEach(g => g.classList.toggle('ariza', kablolar.has(g.dataset.k)));
}

/* small screens: each table cell says its column */
new MutationObserver(() => { for (const c of document.querySelectorAll('.stack td:not([data-l])')) { let i = 0, p = c; while ((p = p.previousElementSibling)) i += p.colSpan; c.dataset.l = c.closest('table').rows[0].cells[i]?.textContent || ''; } })
  .observe(document, {childList: true, subtree: true});
