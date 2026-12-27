'use strict';
/* Malzeme: the BOM (hardware/bom.py) by stage, how many are at hand. What is changed here is kept on the car
   (malzeme:<part>, a number) and wins over the BOM's own count; bom.py does not change. No prices. */
serit('malzeme');

const ascii = s => s.normalize('NFD').replace(/[\u0300-\u036f]/g, '').replace(/ı/g, 'i').toLowerCase();
const anahtar = m => 'malzeme:' + ascii(m.asama.split(' ')[0] + '-' + m.parca).replace(/[^a-z0-9]+/g, '-').replace(/^-|-$/g, '').slice(0, 70);
const eldeOf = m => { const v = Notlar.al(anahtar(m)); return typeof v === 'number' ? v : m.elde; };
const tamam = m => eldeOf(m) >= m.gerekli;
const asamaAdi = a => a.replace(/^(\w) - /, (_, n) => n === 'K' ? 'Kumanda · ' : `Aşama ${n} · `);

function ciz() {
  const yalniz = $('#eksikler').checked, rows = VERI.malzeme;
  const asamalar = [...new Set(rows.map(m => m.asama))];
  $('#asamalar').innerHTML = asamalar.map(a => {
    const hepsi = rows.filter(m => m.asama === a), ic = hepsi.filter(m => !yalniz || !tamam(m));
    const n = hepsi.filter(tamam).length;
    return `<div class="asama"><h2>${esc(asamaAdi(a))} <span class="note">${n} / ${hepsi.length} tamam</span></h2>
      <div class="bar"><i data-w="${n / hepsi.length * 100}"></i></div>
      ${ic.length ? `<div class="scroll"><table class="stack"><thead><tr><th>Parça</th><th>Gerekli</th><th>Elde</th><th>Nereden</th><th>Not</th></tr></thead><tbody>${ic.map(m => {
        const k = anahtar(m), degisti = typeof Notlar.al(k) === 'number';
        return `<tr class="${tamam(m) ? 'tamam' : 'eksik'}"><td><b>${esc(m.parca)}</b></td><td class="len">${m.gerekli}</td>
          <td class="len"><input type="number" min="0" max="999" step="1" value="${eldeOf(m)}" data-k="${k}" data-bom="${m.elde}" aria-label="${esc(m.parca)}: elde">${degisti ? ` <span class="note" title="BOM'da ${m.elde}">BOM: ${m.elde}</span>` : ''}</td>
          <td>${esc(m.nereden)}</td><td>${esc(m.not)}</td></tr>`;
      }).join('')}</tbody></table></div>` : '<p class="note">Bu aşamada eksik yok.</p>'}</div>`;
  }).join('');
  $$('#asamalar .bar i').forEach(i => i.style.width = i.dataset.w + '%');
  $$('#asamalar input').forEach(inp => inp.onchange = async () => {
    const v = Math.max(0, Math.min(999, Math.round(+inp.value || 0)));
    try { await Notlar.koy(inp.dataset.k, v === +inp.dataset.bom ? null : v); } catch { /* durum() told */ }
    ciz(); ozet();
  });
}
function vidalar() {
  const v = VERI.vidalar;
  $('#vidaTablo tbody').innerHTML = v.satirlar.map((s, i) => {
    const k = 'malzeme:vida-' + ascii(s.yer).replace(/[^a-z0-9]+/g, '-').replace(/^-|-$/g, '').slice(0, 60);
    return `<tr class="${Notlar.al(k) ? 'tamam' : ''}"><td><input type="checkbox" data-k="${k}"${Notlar.al(k) ? ' checked' : ''} aria-label="${esc(s.yer)}: elde"></td>
      <td>${esc(s.yer)}</td><td class="code">${esc(s.vida)}</td><td class="len">${esc(s.adet)}</td><td>${esc(s.karsi)}</td></tr>`;
  }).join('');
  $('#vidaToplam').innerHTML = md(v.toplam || '');
  $$('#vidaTablo input').forEach(c => c.onchange = async () => {
    try { await Notlar.koy(c.dataset.k, c.checked); } catch { c.checked = !c.checked; }
    c.closest('tr').classList.toggle('tamam', c.checked); ozet();
  });
}
function ozet() {
  const rows = VERI.malzeme, n = rows.filter(tamam).length, eksik = rows.filter(m => !tamam(m));
  const vida = VERI.vidalar.satirlar.length, vidaElde = $$('#vidaTablo input:checked').length;
  $('#ozet').innerHTML = [[`${n} / ${rows.length}`, 'kalem tamam'], [eksik.length, 'kalem eksik'], [`${vidaElde} / ${vida}`, 'vida kalemi elde']]
    .map(([a, t]) => `<div><b class="big">${a}</b><span>${t}</span></div>`).join('');
  $('#ilerleme i').style.width = (n / rows.length * 100) + '%';
  $('#sayi').textContent = eksik.length ? 'Eksik: ' + eksik.map(m => m.parca).slice(0, 6).join(', ') + (eksik.length > 6 ? ` ve ${eksik.length - 6} tane daha` : '') : 'Hiç eksik yok.';
}
$('#eksikler').onchange = ciz;

(async () => {
  try { await veriYukle(); } catch (e) { durum('Liste okunamadı: ' + e.message, true); return; }
  try { await Notlar.yukle(); } catch (e) { durum(e.message, true); }
  ciz(); vidalar(); ozet();
})();
