'use strict';
/* Baskı listesi: every printed part, its state kept on the car (baski:<part>), and the part in 3D. The mesh names in the
   model are the part names in parcalar.csv. */
serit('baski');

const DURUMLAR = [['', 'basılmadı'], ['basiliyor', 'tablada'], ['basildi', 'basıldı'], ['takildi', 'takıldı'], ['tekrar', 'yeniden basılacak']];
const BITTI = new Set(['basildi', 'takildi']);
const DESTEK = {govde_arka: 'normal destek, yalnız tabladan', tampon_on: 'üst plakanın altı', tampon_arka: 'üst plakanın altı', kabin: '4 tırnağın altı'};
const malzemeOf = b => /^lastik_/.test(b.parca) ? 'TPU 95A' : /^cam_/.test(b.parca) ? 'PLA, koyu' : b.parca === 'tampon_on' ? 'PLA, siyah' : 'PLA';
const grupAdi = g => { const t = g.replace(/^\d+_/, '').replace(/_/g, ' ').replace('tekerlegi', 'tekerleği').replace('camurluk', 'çamurluk').replace('regulator tablalari', 'regülatör tablaları').replace('zemin sensoru', 'zemin sensörü').replace('ust', 'üst'); return t[0].toUpperCase() + t.slice(1); };
const durumOf = p => Notlar.al('baski:' + p) || '';
let secili = null;

const sahne = aracSahne({
  stage: $('#stage'), tip: $('#tip'), loading: $('#loading'), kablolar: false, govdeSec: true,
  modlar: {govde: 0, kapak: 0, kabin: 0, tampon: 0, teker: 0, yuva: 0, ust: 0}, bas: {pos: [520, 430, 420], tgt: [0, 0, 100]},
  etiket: 'Rover\'ın basılan parçaları, 3D',
  adi: n => VERI && VERI.baski.some(b => b.parca === n) ? `${n} · ${DURUMLAR.find(d => d[0] === durumOf(n))[1]}` : n,
  tikla: u => { if (u && u.kind === 'g') sec(u.n, true); else sec(null); return true; }
});
sahne.stil = u => {
  if (u.kind !== 'g') return {op: .1};                      // boards: only where they go
  const d = durumOf(u.n);
  if (u.n === secili) return {parla: 0x7c3aed, guc: .45};
  if (d === 'basiliyor') return {parla: 0xf08c00, guc: .35};
  if (!BITTI.has(d) && $('#soluk').checked) return {op: .14};
  return null;
};
$('#soluk').onchange = () => sahne.yenile();

function sec(parca, kaydir) {
  secili = parca && secili !== parca ? parca : null;
  $$('#tablo tr.row').forEach(r => r.classList.toggle('on', r.dataset.parca === secili));
  const b = secili && VERI.baski.find(x => x.parca === secili);
  $('#secili').innerHTML = b ? `<h3><span class="k">${esc(b.parca)}</span></h3>
    <dl><dt>Grup</dt><dd>${esc(grupAdi(b.grup))}</dd><dt>Malzeme</dt><dd>${esc(malzemeOf(b))} <span class="note">(sonra ${esc(b.malzeme)})</span></dd>
    <dt>Ölçü</dt><dd>${b.olcu.join(' × ')} mm</dd><dt>Ağırlık</dt><dd>≈ ${b.gram} g</dd><dt>Destek</dt><dd>${esc(DESTEK[b.parca] || 'gerekmiyor')}</dd>
    <dt>Dosya</dt><dd><code>mechanical/baski/${esc(b.grup)}/</code></dd>
    <dt>Durum</dt><dd>${esc(DURUMLAR.find(d => d[0] === durumOf(b.parca))[1])}${Notlar.zaman('baski:' + b.parca) ? ` · ${tarih(Notlar.zaman('baski:' + b.parca))}` : ''}</dd></dl>`
    : '<h3>Seçili parça</h3><p class="note">Listede bir satıra ya da 3D\'de bir parçaya tıkla.</p>';
  if (kaydir && secili) { const r = $(`#tablo tr[data-parca="${secili}"]`); if (r) r.scrollIntoView({block: 'center', behavior: sakin() ? 'auto' : 'smooth'}); }
  sahne.yenile();
}

function ciz() {
  const f = $('#filtre').value, rows = VERI.baski;
  const goster = b => !f || (f === 'bitti') === BITTI.has(durumOf(b.parca));
  const gruplar = [...new Set(rows.map(b => b.grup))];
  $('#tablo tbody').innerHTML = gruplar.map(g => {
    const ic = rows.filter(b => b.grup === g && goster(b));
    if (!ic.length) return '';
    const n = rows.filter(b => b.grup === g && BITTI.has(durumOf(b.parca))).length, top = rows.filter(b => b.grup === g).length;
    return `<tr class="grp"><td colspan="6">${esc(grupAdi(g))} <span class="note">${n} / ${top}</span></td></tr>` + ic.map(b => {
      const d = durumOf(b.parca);
      return `<tr class="row durum-${d || 'yok'}${b.parca === secili ? ' on' : ''}" tabindex="0" data-parca="${b.parca}">
        <td class="code">${esc(b.parca)}</td><td><span class="etiket${/TPU/.test(malzemeOf(b)) ? ' tpu' : ''}">${esc(malzemeOf(b))}</span></td>
        <td class="len">${b.olcu.join(' × ')}</td><td class="len">${b.gram} g</td><td>${esc(DESTEK[b.parca] || '—')}</td>
        <td><select data-parca="${b.parca}" aria-label="${esc(b.parca)} durumu">${DURUMLAR.map(([v, t]) => `<option value="${v}"${v === d ? ' selected' : ''}>${t}</option>`).join('')}</select></td></tr>`;
    }).join('');
  }).join('');
  $$('#tablo tr.row').forEach(r => tusla(r, () => sec(r.dataset.parca)));
  $$('#tablo select').forEach(s => {
    s.onclick = e => e.stopPropagation();
    s.onkeydown = e => e.stopPropagation();
    s.onchange = async () => {
      try { await Notlar.koy('baski:' + s.dataset.parca, s.value || null); } catch { /* durum() told */ }
      ciz(); ozet(); if (secili === s.dataset.parca) { secili = null; sec(s.dataset.parca); } else sahne.yenile();
    };
  });
}
function ozet() {
  const rows = VERI.baski, bitti = rows.filter(b => BITTI.has(durumOf(b.parca)));
  const g = l => l.reduce((s, b) => s + b.gram, 0);
  const kalan = rows.filter(b => !BITTI.has(durumOf(b.parca))), tpu = kalan.filter(b => /^lastik_/.test(b.parca));
  $('#ozet').innerHTML = [[`${bitti.length} / ${rows.length}`, 'parça basıldı'], [`${(g(bitti) / 1000).toFixed(2)} kg`, 'basılan'],
    [`${((g(kalan) - g(tpu)) / 1000).toFixed(2)} kg`, 'kalan PLA'], [`${(g(tpu) / 1000).toFixed(2)} kg`, 'kalan TPU']]
    .map(([n, t]) => `<div><b class="big">${n}</b><span>${t}</span></div>`).join('');
  $('#ilerleme i').style.width = (bitti.length / rows.length * 100) + '%';
  $('#sayi').textContent = `${rows.filter(b => durumOf(b.parca) === 'basiliyor').length} tablada · ${rows.filter(b => durumOf(b.parca) === 'tekrar').length} yeniden basılacak`;
}
$('#filtre').onchange = ciz;

(async () => {
  try { await veriYukle(); } catch (e) { durum('Liste okunamadı: ' + e.message, true); return; }
  try { await Notlar.yukle(); } catch (e) { durum(e.message, true); }
  ciz(); ozet(); sahne.yenile();
})();
