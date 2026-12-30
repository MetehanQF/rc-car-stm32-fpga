// Builds what the car's pages in the panel read, from the files the rest of the repository keeps (node 18+, nothing to install):
//
//   node C-Rover/software/panel/uret.js            writes files/arac-model.*, files/kumanda-model.* and arac-veri.json
//   node C-Rover/software/panel/uret.js --kontrol  writes nothing; fails when a written file is out of date or a pin
//                                                  in arac-veri.js is not where firmware/stm32/board/board.c has it
//
// arac-model.*  the assembly STLs of mechanical/cikti (rover.py writes them; git keeps only this packed copy):
//               int16 positions in 0.01 mm and indices, one list saying where each part starts
// kumanda-model.*  the same for the controller, from kumanda/cikti (kumanda.py writes them)
// arac-surum.js  a short hash of each model, put on its address: files/ stays a day in the caches, a new model
//               gets a new address
// arac-veri.json  print list (mechanical/baski/parcalar.csv), parts (hardware/bom.py), screws (docs/yapilacaklar.md),
//               test steps (docs/masa-denemesi.md, firmware/stm32/README.md), the firmware's pins and the
//               controller's print list (kumanda/baski/parcalar.csv)
'use strict';
const fs = require('fs'), path = require('path'), crypto = require('crypto');
const HERE = __dirname, ROVER = path.join(HERE, '..', '..'), OUT = path.join(HERE, 'files');
const CHECK = process.argv.includes('--kontrol');
const read = f => fs.readFileSync(path.join(ROVER, f), 'utf8').replace(/\r\n/g, '\n');
let bad = 0;
const fail = text => { console.error('SORUN  ' + text); bad++; };

// ---------------------------------------------------------------- the model
function packModel(dir, maker) {
  const src = path.join(ROVER, dir);
  if (!fs.existsSync(src)) { console.log(`${dir} yok: model eskisi gibi kalıyor (${maker} ile üretilir)`); return null; }
  const out = [], meta = []; let off = 0;
  for (const f of fs.readdirSync(src).filter(f => f.endsWith('.stl')).sort()) {
    const b = fs.readFileSync(path.join(src, f)), n = b.readUInt32LE(80);
    const map = new Map(), pos = [], idx = new Uint32Array(n * 3);
    for (let i = 0; i < n; i++) for (let v = 0; v < 3; v++) {
      const o = 84 + i * 50 + 12 + v * 12;
      const q = [0, 1, 2].map(k => Math.round(b.readFloatLE(o + k * 4) * 100));
      const key = q.join(','); let j = map.get(key);
      if (j === undefined) { j = pos.length / 3; map.set(key, j); pos.push(...q); }
      idx[i * 3 + v] = j;
    }
    const nv = pos.length / 3, big = nv > 65535;
    const pad = x => Buffer.concat([x, Buffer.alloc((4 - x.length % 4) % 4)]);
    const P = pad(Buffer.from(new Int16Array(pos).buffer)), I = pad(Buffer.from((big ? idx : Uint16Array.from(idx)).buffer));
    meta.push({ n: f.replace('.stl', ''), v: nv, t: n, p: off, i: off + P.length, b: big ? 1 : 0 });
    out.push(P, I); off += P.length + I.length;
  }
  return { bin: Buffer.concat(out), json: JSON.stringify(meta) };
}

// ---------------------------------------------------------------- lists
function printList(file = 'mechanical/baski/parcalar.csv') {
  const [head, ...rows] = read(file).trim().split('\n').map(l => l.split(','));
  const at = Object.fromEntries(head.map((h, i) => [h, i]));
  return rows.map(r => ({ grup: r[at.sira], parca: r[at.parca], malzeme: r[at.malzeme],
    olcu: [r[at.x_mm], r[at.y_mm], r[at.z_mm]].map(Number), gram: Number(r[at.dolu_agirlik_g]) }));
}

function partsList() {
  const rows = [], text = read('hardware/bom.py');
  const body = text.slice(text.indexOf('ROWS = ['), text.indexOf('\n]\n', text.indexOf('ROWS = [')));
  const str = '"((?:[^"\\\\]|\\\\.)*)"';
  const re = new RegExp(`^\\s*\\(${str}, ${str}, (\\d+), (\\d+), ${str}, ${str}\\),?\\s*$`);
  for (const line of body.split('\n').slice(1)) {
    if (!line.trim()) continue;
    const m = line.match(re);
    if (!m) { fail('hardware/bom.py satırı okunamadı: ' + line.trim().slice(0, 60)); continue; }
    const u = s => s.replace(/\\(.)/g, '$1');
    rows.push({ asama: u(m[1]), parca: u(m[2]), gerekli: +m[3], elde: +m[4], nereden: u(m[5]), not: u(m[6]) });
  }
  return rows;
}

function screwList() {
  const doc = read('docs/yapilacaklar.md');
  const part = doc.slice(doc.indexOf('## Vida listesi'), doc.indexOf('\n## ', doc.indexOf('## Vida listesi') + 5));
  const rows = part.split('\n').filter(l => l.startsWith('|') && !/^\|\s*(Yer|---)/.test(l))
    .map(l => l.split('|').slice(1, -1).map(c => c.trim())).map(([yer, vida, adet, karsi]) => ({ yer, vida, adet, karsi }));
  const total = (part.match(/^Toplam M3:.*$/m) || [''])[0];
  if (!rows.length) fail('docs/yapilacaklar.md: Vida listesi tablosu bulunamadı');
  return { satirlar: rows, toplam: total };
}

// Numbered steps under the headings of a markdown file. Lines that continue a step (indented) are joined to it.
function steps(file, level, pick) {
  const out = [], lines = read(file).split('\n');
  let cur = null, item = null;
  let head = null;                              // the header of the table being read, when it is a table of trials
  const cells = l => l.split('|').slice(1, -1).map(c => c.trim());
  for (const line of lines) {
    const h = line.match(/^(#{2,3}) (.+)$/);
    if (h) { cur = h[1].length === level && pick(h[2]) ? { baslik: h[2].trim(), kaynak: file, adimlar: [] } : null; if (cur) out.push(cur); item = head = null; continue; }
    if (!cur) continue;
    if (line.startsWith('|')) {                 // | Dene | Sonuç | and | Çubuk | PC6 | ...: each row is a trial
      const c = cells(line);
      if (head === null) head = /^(Dene|Çubuk|Dönerken)$/.test(c[0]) ? c : false;
      else if (head && !/^-+$/.test(c[0])) cur.adimlar.push(head.length === 2 ? `${c[0]} → ${c[1]}` : `${head[0]} ${c[0]}: ` + c.slice(1).map((v, j) => `${head[j + 1]} ${v}`).join(', '));
      item = null; continue;
    }
    head = null;
    // a numbered step goes on in indented lines; a paragraph led by **Label:** goes on to the empty line
    const n = line.match(/^\d+\. (.+)$/), lab = line.match(/^\*\*([^*]+?):\*\* (.+)$/);
    if (n) { item = 'liste'; cur.adimlar.push(n[1]); }
    else if (lab) { item = 'paragraf'; cur.adimlar.push((lab[1] === 'Görmen gereken' ? 'Görmen gereken: ' : `**${lab[1]}:** `) + lab[2]); }
    else if (!line.trim()) item = null;
    else if ((item === 'liste' && /^ {2,}\S/.test(line)) || (item === 'paragraf' && !/^(#|\d+\. |---)/.test(line))) cur.adimlar[cur.adimlar.length - 1] += ' ' + line.trim();
    else item = null;
  }
  return out.filter(s => s.adimlar.length);
}

const ascii = s => s.normalize('NFD').replace(/[\u0300-\u036f]/g, '').replace(/ı/g, 'i').toLowerCase();
function testList() {
  return [
    ...steps('docs/masa-denemesi.md', 2, h => /^Aşama/.test(h)).map(s => ({ ...s, kimlik: 'masa-' + s.baslik.match(/\d+/)[0] })),
    ...steps('firmware/stm32/README.md', 2, h => /^İlk deneme/.test(h)).map(s => ({ ...s, kimlik: 'stm32-ilk' })),
    ...steps('firmware/stm32/README.md', 3, h => /^(Sensörler|Zemin sensörleri|Raspberry Pi bağlantısı)/.test(h))
      .map(s => ({ ...s, kimlik: 'stm32-' + ascii(s.baslik.split(/[ (]/)[0]) })),
  ];
}

// ---------------------------------------------------------------- pins
const expand = name => {                       // 'PE7-11', 'PE2,4,5,6', 'PD12–15' -> each pin
  const m = name.match(/^P([A-E])(\d+)(?:([-–])(\d+)|((?:,\d+)+))?$/);
  if (!m) return [];
  const [, port, a, dash, b, list] = m;
  if (dash) return Array.from({ length: +b - +a + 1 }, (_, i) => `P${port}${+a + i}`);
  if (list) return [a, ...list.slice(1).split(',')].map(n => `P${port}${n}`);
  return [`P${port}${a}`];
};
function boardPins() {
  const text = read('firmware/stm32/board/board.c');
  const head = text.slice(0, text.indexOf('*/'));
  const pins = new Map();
  for (const line of head.split('\n')) {
    const m = line.match(/^ \*\s+(P[A-E][\d,\-]+(?:\s+P[A-E][\d,\-]+)?)\s{2,}(\S.*?)\s{2,}(.*)$/);
    if (!m) continue;
    for (const tok of m[1].split(/\s+/)) for (const p of expand(tok)) pins.set(p, `${m[2]} · ${m[3]}`.trim());
  }
  return pins;
}
function pagePins() {
  const text = fs.readFileSync(path.join(HERE, 'arac-veri.js'), 'utf8');
  const block = text.slice(text.indexOf('PINS: ['), text.indexOf('\n],', text.indexOf('PINS: [')));
  const out = new Set();
  for (const m of block.matchAll(/\n\s*\['([^']+)'/g)) for (const p of expand(m[1].replace(/\s/g, ''))) out.add(p);
  return out;
}

// ---------------------------------------------------------------- write or check
const board = boardPins(), page = pagePins();
for (const p of board.keys()) if (!page.has(p)) fail(`board.c'deki ${p} (${board.get(p)}) arac-veri.js'in pin tablosunda yok`);
for (const p of page) if (!board.has(p)) fail(`arac-veri.js'teki ${p} board.c'nin pin listesinde yok`);

const data = JSON.stringify({ baski: printList(), malzeme: partsList(), vidalar: screwList(), denemeler: testList(),
  pinler: [...board].map(([pin, ne]) => ({ pin, ne })), kumanda: { baski: printList('kumanda/baski/parcalar.csv') } });
const model = packModel('mechanical/cikti', 'rover.py'), kumanda = packModel('kumanda/cikti', 'kumanda.py');
// the model is part of the login page's files (files/, open to all, for the showcase); the lists only for who logged in
const files = [['arac-veri.json', data, HERE], ...(model ? [['arac-model.json', model.json, OUT], ['arac-model.bin', model.bin, OUT]] : []),
  ...(kumanda ? [['kumanda-model.json', kumanda.json, OUT], ['kumanda-model.bin', kumanda.bin, OUT]] : [])];
const hash = (fresh, name) => { const f = path.join(OUT, name + '.bin'), b = fresh ? fresh.bin : fs.existsSync(f) ? fs.readFileSync(f) : null;
  return b ? crypto.createHash('sha1').update(b).digest('hex').slice(0, 10) : ''; };
files.push(['arac-surum.js', `'use strict';\n/* Written by uret.js: a short hash of each packed model, put on its address (arac-3d.js). */\n` +
  `var MODEL_SURUM = ${JSON.stringify({'arac-model': hash(model, 'arac-model'), 'kumanda-model': hash(kumanda, 'kumanda-model')})};\n`, HERE]);
for (const [name, content, dir] of files) {
  const file = path.join(dir, name), shown = path.relative(HERE, file).replace(/\\/g, '/'), now = fs.existsSync(file) ? fs.readFileSync(file) : null;
  const same = now && Buffer.compare(now, Buffer.from(content)) === 0;
  if (CHECK) { if (!same) fail(`${shown} güncel değil: node C-Rover/software/panel/uret.js`); }
  else if (!same) { fs.writeFileSync(file, content); console.log(`${shown} yazıldı (${(Buffer.byteLength(content) / 1024).toFixed(0)} kB)`); }
}
console.log(`${board.size} pin board.c ile karşılaştırıldı`);
if (bad) { console.error(`${bad} sorun`); process.exit(1); }
console.log('tamam');
