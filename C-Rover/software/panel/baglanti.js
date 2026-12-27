'use strict';
/* C-Rover bağlantı şeması: 3D, 2D şema ve tablolar aynı veriden (arac-veri.js), üstüne aracın canlı durumu: /events'te
   çalışmayan bir şey varsa ilgili kart ve kablo kırmızı yanar. */
serit('baglanti');
listeners.push(markTables);
/* facts */
{
  const cond = W.reduce((s, w) => s + (w.n || w.p.length) * w.r.length, 0);
  $('#facts').innerHTML = [[W.length,'kablo grubu'],[PARTS.length,'parça'],[cond,'tel'],[HOLES.length,'geçiş deliği']]
    .map(([n, t]) => `<div><b class="big">${n}</b><span>${t}</span></div>`).join('');
}
/* ------------------------------------------------------------------ tables */
{
  const groups = [['guc','Güç · 16 AWG'],['motor','Motor · 16 AWG'],['lojik','5 V besleme'],['en','Acil stop · EN'],['pwm','PWM'],['uart','UART'],['sensor','Sensörler'],['veri','USB · kamera · LiDAR']];
  $('#wireTable tbody').innerHTML = groups.map(([c, t]) => `<tr class="grp"><td colspan="6">${t}</td></tr>` +
    W.filter(w => w.cat === c).map(w => `<tr class="row" tabindex="0" data-w="${w.k}"><td class="code">${w.k}</td>
      <td><b>${esc(wtitle(w))}</b><br><span class="note">${esc(w.ft)} → ${esc(w.tt)}</span>${w.opt ? '<span class="opt-tag">isteğe bağlı</span>' : ''}</td>
      <td>${esc(w.mat)}<br><span class="note">${esc(w.uc)}</span></td>
      <td class="len">${w.cutTxt}${w.p.length > 1 ? '<br><span class="note">çift</span>' : ''}</td>
      <td>${esc(w.gec)}</td><td>${esc(w.not)}</td></tr>`).join('')).join('');
  $('#pinTable tbody').innerHTML = PINS.map(r => `<tr class="row" tabindex="0" data-w="${r[3] === '—' ? '' : r[3]}"><td class="code">${r[0]}</td><td>${r[1]}</td><td>${esc(r[2])}</td><td class="code">${r[3]}</td><td>${esc(r[4])}</td></tr>`).join('');
  $('#partTable tbody').innerHTML = ['Alt gövde','Kapak üstü','Kabin','Tavan','Ön tampon'].map(g => `<tr class="grp"><td colspan="6">${g}</td></tr>` +
    PARTS.filter(p => p.g === g).map(p => `<tr class="row" tabindex="0" data-p="${p.id}"><td class="code">${p.id}</td><td><b>${esc(p.ad)}</b>${p.yeni ? '<span class="new-tag">yeni</span>' : ''}</td><td>${esc(p.yer)}</td><td>${esc(p.tut)}</td><td>${esc(p.vida)}</td><td>${esc(p.not)}</td></tr>`).join('')).join('');
  $('#holeTable tbody').innerHTML = HOLES.map(h => `<tr><td class="code">${h[0]}</td><td>${esc(h[1])}</td><td class="len">${h[2]}</td><td>${h[3].map(k => `<button class="chip kchip" data-w="${k}">${k}</button>`).join('')}</td></tr>`).join('');
  const sum = f => W.filter(f).reduce((s, w) => s + w.total, 0);
  const r16 = sum(w => w.p.includes('g12') || w.cat === 'motor'), k16 = sum(w => (w.p.includes('gnd') && w.cat === 'guc') || w.cat === 'motor');
  const a22 = sum(w => ['K14','K19','K31'].includes(w.k)) * 2;
  $('#matTable tbody').innerHTML = MATS.map(m => `<tr><td><b>${esc(m[0])}</b></td><td class="len">${m[1].replace('{r16}', `≈ ${(r16 / 100 * 1.1).toFixed(1)} m`).replace('{k16}', `≈ ${(k16 / 100 * 1.1).toFixed(1)} m`).replace('{a22}', `≈ ${Math.ceil(a22 / 100 * 1.1)} m toplam`)}</td><td>${esc(m[2])}</td><td>${esc(m[3])}</td></tr>`).join('');
  $('#newList').innerHTML = NEW.map(t => `<li>${t}</li>`).join('');
  document.querySelectorAll('tr.row, #holeTable [data-w]').forEach(el => {
    const go = () => el.dataset.w ? select('w', el.dataset.w, 'table') : el.dataset.p ? select('p', el.dataset.p, 'table') : null;
    el.addEventListener('click', go);
    el.addEventListener('keydown', e => { if (e.key === 'Enter' || e.key === ' ') { e.preventDefault(); go(); } });
  });
}
function markTables(s, from) {
  document.querySelectorAll('tr.row').forEach(r => r.classList.toggle('on', !!s && ((s.type === 'w' && r.dataset.w === s.id) || (s.type === 'p' && r.dataset.p === s.id))));
  if (s && from === 'table') document.getElementById('uc-boyut').scrollIntoView({behavior: matchMedia('(prefers-reduced-motion: reduce)').matches ? 'auto' : 'smooth', block: 'start'});
}
semaCiz();

/* ------------------------------------------------------------------ 3D */
const sahne = aracSahne({
  stage: $('#stage'), labels: $('#labels'), tip: $('#tip'), loading: $('#loading'), views: $('#views'), layers: $('#layers'),
  filters: $('#filters'), showOpt: $('#showOpt'), showLabels: $('#showLabels'),
  etiket: 'Rover\'ın döndürülebilir 3D modeli: kartlar ve kablo güzergâhları', ariza: id => harita.acik && harita.p.has(id) && harita.p.get(id)
});

/* ------------------------------------------------------------------ live: what the car says is wrong, on the boards and wires */
const KIRMIZI = 0xe03131, SARI = 0xf08c00;
const harita = { acik: true, p: new Map(), k: new Map(), satir: [] };      // part / wire -> 'kotu' | 'uyari'
const BULGU = {
  stm32_missing: ['kotu', 'Pi STM32\'yi bulamıyor', 'Pi ile STM32 arasındaki UART (PD8 → pin 10, PD9 ← pin 8, GND pin 6) ve STM32\'nin beslemesi.', ['A1', 'A3'], ['K27', 'K17']],
  stm32_silent: ['kotu', 'STM32 sustu', 'Pi bağlantıyı görüyor ama STM32\'den haber gelmiyor: PD8/PD9 yer değiştirmiş, kopuk ya da kart kilitlenmiş olabilir.', ['A1', 'A3'], ['K27', 'K17']],
  emergency: ['kotu', 'Acil stop basılı', 'Mantar basılıysa çevirip bırak. Basılı değilse EN hattı kopuk: LK1 → S2 → U3, U4 ve PD1.', ['S2', 'LK1'], ['K19', 'K21', 'K22']],
  no_link: ['uyari', 'Kumanda bağlantısı yok', 'ESP32 ile STM32 arasındaki UART (PA2 → GPIO16, PA3 ← GPIO17) ya da telefonun Wi-Fi\'ı.', ['A2'], ['K26', 'K18']],
  lidar: ['kotu', 'LiDAR dönmüyor', 'Direkteki USB kablosu, adaptör ve Pi\'nin USB\'si.', ['LID', 'LA'], ['K28', 'K29']],
  gyro: ['kotu', 'IMU susmuş', 'GY-87 I²C1 hattı: PB8 SCL, PB7 SDA, 5 V ve GND.', ['IMU'], ['K36']],
  ranges: ['kotu', 'Mesafe sensörlerinden haber yok', 'Sensör kartı ve şerit kablo: I²C3 (PA8, PC9), 5 V.', ['SK1'], ['K32', 'K31']],
};
const TOF = ['T5', 'T4', 'T3', 'T2', 'T1'];          // report.ranges: right to left
function haritala(r) {
  const p = new Map(), k = new Map(), satir = [];
  const koy = (seviye, baslik, metin, parcalar, kablolar) => {
    satir.push({seviye, baslik, metin, parcalar, kablolar});
    for (const id of parcalar) if (p.get(id) !== 'kotu') p.set(id, seviye);
    for (const id of kablolar) if (k.get(id) !== 'kotu') k.set(id, seviye);
  };
  const h = r.hindrance, stm = r.working && r.working.stm32;
  if (BULGU[h] && (h.startsWith('stm32') || h === 'emergency' || h === 'no_link')) koy(...BULGU[h]);
  if (stm) {
    for (const n of ['lidar', 'gyro', 'ranges']) if (r.working[n] === false) koy(...BULGU[n]);
    if (r.working.ranges !== false) (r.ranges || []).forEach((v, i) => {
      if (v === null) koy('kotu', `${TOF[i]} ölçmüyor`, `${nameOf(TOF[i])}: XSHUT PE${7 + i}, şerit kablodaki teli ve sensörün I²C uçları.`, [TOF[i]], ['K33']);
    });
    const zemin = [['Z2', 'K35', 'PE12'], ['QTR', 'K34', 'PE2, 4, 5, 6'], ['Z1', 'K35', 'PE13']];
    (r.floor || []).forEach((f, i) => {
      const [id, kab, pin] = zemin[i];
      if (f === 0) koy('uyari', `${id} zemin görmüyor`, `Araç kalkık değilse ${nameOf(id)} (${pin}): yüksekliği, kablosu, 3,3 V beslemesi.`, [id], [kab]);
    });
    if (r.low) koy('uyari', 'Batarya zayıf', `${r.battery != null ? r.battery.toFixed(1) + ' V' : ''}${r.charge != null ? ', %' + r.charge : ''}. Şarj et; PC1'deki bölücü (4 × 10k + 10k) okumayı veriyor.`, ['BT1'], []);
  }
  if (r.camera === 'missing') koy('kotu', 'Kamera yok', 'Pi\'nin CAM1 soketindeki şerit kablo (22-15): yönü ve kilidi.', ['CAM'], ['K30']);
  const hl = harita.saglik;
  if (hl && hl.weak) koy('kotu', 'Pi\'nin gerilimi düşük', 'XL4016 çıkışı 5,1 V mu, USB-C kablosu (K09) sağlam mı?', ['U2', 'A3'], ['K09']);
  else if (hl && hl.was_weak) koy('uyari', 'Pi\'nin gerilimi bir kez düşmüş', 'Açıldığından beri en az bir kez. XL4016 çıkışını yük altında ölç.', ['U2'], ['K09']);
  if (hl && hl.heat >= 80) koy('uyari', `Pi ${hl.heat} °C`, 'Fanı ve kabinin havalandırmasını kontrol et.', ['A3'], []);
  harita.p = p; harita.k = k; harita.satir = satir;
}
function haritaCiz(baglanti) {
  const el = $('#canliDurum');
  const on = harita.acik;
  if (!baglanti) el.innerHTML = `<p class="note">${esc(harita.mesaj || 'Araca bağlanılıyor…')}</p>`;
  else if (!harita.satir.length) el.innerHTML = '<p class="iyi">Araç her şeyin çalıştığını söylüyor.</p>';
  else el.innerHTML = harita.satir.map(s => `<div class="bulgu ${s.seviye}"><b>${esc(s.baslik)}</b><p>${esc(s.metin)}</p>
      <div class="links">${s.parcalar.map(id => `<button data-p="${id}">${id}</button>`).join('')}${s.kablolar.map(id => `<button data-w="${id}">${id}</button>`).join('')}</div></div>`).join('');
  el.querySelectorAll('[data-p]').forEach(b => b.onclick = () => select('p', b.dataset.p, 'info'));
  el.querySelectorAll('[data-w]').forEach(b => b.onclick = () => select('w', b.dataset.w, 'info'));
  sahne.stil = !on ? null : u => {
    const s = u.kind === 'w' ? harita.k.get(u.k) : u.p ? harita.p.get(u.p) : null;
    return s ? {renk: s === 'kotu' ? '#e03131' : '#f08c00', parla: sel ? null : s === 'kotu' ? KIRMIZI : SARI, guc: .35} : null;     // with a selection, dimmed like the rest
  };
  sahne.yenile();
  semaAriza(on ? harita.p : new Map(), on ? harita.k : new Map());
}
$('#showFaults').onchange = e => { harita.acik = e.target.checked; haritaCiz(!!harita.son); };
let ozet = '';
function dinle() {
  const es = new EventSource('events');
  es.onmessage = e => {
    const r = JSON.parse(e.data);
    if (r.health) harita.saglik = r.health;
    harita.son = r;
    haritala(r);
    const yeni = JSON.stringify(harita.satir);
    if (yeni !== ozet) { ozet = yeni; haritaCiz(true); }
  };
  es.onerror = () => {
    harita.son = null; harita.mesaj = 'Araca bağlanılamadı; yeniden deneniyor.'; ozet = '';
    harita.p = new Map(); harita.k = new Map(); harita.satir = [];
    haritaCiz(false);
  };
}
haritaCiz(false);
dinle();
