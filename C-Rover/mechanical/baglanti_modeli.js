// Packs the assembly STLs in cikti/ into one file for the wiring page of the panel (software/panel/baglanti.html):
// int16 positions in 0.01 mm plus indices, and a list saying where each part starts. node mechanical/baglanti_modeli.js
// Packs the assembly STLs in mechanical/cikti into model.bin for the wiring page (three.js).
// Each mesh: vertices deduplicated, positions as int16 in 0.01 mm, indices uint16 or uint32.
//   node C-Rover/docs/baglanti-semasi/paketle.js
const fs = require('fs'), path = require('path');
const src = path.join(__dirname, 'cikti');
const out = [], meta = [];
let off = 0;
for (const f of fs.readdirSync(src).filter(f => f.endsWith('.stl')).sort()) {
  const b = fs.readFileSync(path.join(src, f)), n = b.readUInt32LE(80);
  const map = new Map(), pos = [], idx = new Uint32Array(n * 3);
  for (let i = 0; i < n; i++) for (let v = 0; v < 3; v++) {
    const o = 84 + i * 50 + 12 + v * 12;
    const q = [0, 1, 2].map(k => Math.round(b.readFloatLE(o + k * 4) * 100));
    const key = q.join(',');
    let j = map.get(key);
    if (j === undefined) { j = pos.length / 3; map.set(key, j); pos.push(...q); }
    idx[i * 3 + v] = j;
  }
  const nv = pos.length / 3, big = nv > 65535;
  const P = Buffer.from(new Int16Array(pos).buffer);
  const I = Buffer.from((big ? idx : Uint16Array.from(idx)).buffer);
  const pad = x => Buffer.concat([x, Buffer.alloc((4 - x.length % 4) % 4)]);
  const Pp = pad(P), Ip = pad(I);
  meta.push({ n: f.replace('.stl', ''), v: nv, t: n, p: off, i: off + Pp.length, b: big ? 1 : 0 });
  out.push(Pp, Ip); off += Pp.length + Ip.length;
}
const dest = path.join(__dirname, '..', 'software', 'panel', 'files');
fs.writeFileSync(path.join(dest, 'baglanti-model.bin'), Buffer.concat(out));
fs.writeFileSync(path.join(dest, 'baglanti-model.json'), JSON.stringify(meta));
console.log(meta.length + ' parts, ' + (off / 1e6).toFixed(2) + ' MB');
