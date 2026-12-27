'use strict';
/* Denemeler: the steps of every trial in the repo's documents (uret.js reads them), ticked off on the car
   (deneme:<trial>:<step> = true, with the time) and a note under each trial (deneme:<trial>:not). */
serit('denemeler');

const KAYNAK = {'docs/masa-denemesi.md': 'Masa denemesi', 'firmware/stm32/README.md': 'STM32 denemeleri'};

function ciz() {
  const liste = VERI.denemeler;
  $('#denemeler').innerHTML = liste.map(d => {
    const n = d.adimlar.filter((_, i) => Notlar.al(`deneme:${d.kimlik}:${i}`)).length;
    const not = Notlar.al(`deneme:${d.kimlik}:not`) || '';
    return `<article class="deneme" id="${d.kimlik}"><header><h3>${md(d.baslik)}</h3><span class="kaynak">${esc(KAYNAK[d.kaynak] || d.kaynak)} · ${n} / ${d.adimlar.length}</span></header>
      <div class="bar"><i data-w="${n / d.adimlar.length * 100}"></i></div>
      <ul>${d.adimlar.map((a, i) => {
        const k = `deneme:${d.kimlik}:${i}`, ok = !!Notlar.al(k), gor = a.startsWith('Görmen gereken: ');
        return `<li class="${ok ? 'yapildi' : ''}${gor ? ' gor' : ''}"><label><input type="checkbox" data-k="${k}"${ok ? ' checked' : ''}>
          <span class="t">${gor ? '<b>Görmen gereken:</b> ' + md(a.slice(16)) : md(a)}</span><span class="ne-zaman">${ok ? tarih(Notlar.zaman(k)) : ''}</span></label></li>`;
      }).join('')}</ul>
      <details${not ? ' open' : ''}><summary>Not${not ? '' : ' ekle'}</summary><textarea maxlength="300" data-k="deneme:${d.kimlik}:not" aria-label="${esc(d.baslik)}: not" placeholder="Ne oldu, neyi değiştirdin?">${esc(not)}</textarea></details></article>`;
  }).join('');
  $$('#denemeler .bar i').forEach(i => i.style.width = i.dataset.w + '%');
  $$('#denemeler input[type=checkbox]').forEach(c => c.onchange = async () => {
    try { await Notlar.koy(c.dataset.k, c.checked); } catch { c.checked = !c.checked; return; }
    const y = scrollY; ciz(); ozet(); scrollTo(0, y);
  });
  $$('#denemeler textarea').forEach(t => t.onchange = async () => { try { await Notlar.koy(t.dataset.k, t.value.trim().slice(0, 300) || null); } catch { /* durum() told */ } });
}
function ozet() {
  const liste = VERI.denemeler, toplam = liste.reduce((s, d) => s + d.adimlar.length, 0);
  const yapilan = liste.reduce((s, d) => s + d.adimlar.filter((_, i) => Notlar.al(`deneme:${d.kimlik}:${i}`)).length, 0);
  const biten = liste.filter(d => d.adimlar.every((_, i) => Notlar.al(`deneme:${d.kimlik}:${i}`))).length;
  const sira = liste.find(d => !d.adimlar.every((_, i) => Notlar.al(`deneme:${d.kimlik}:${i}`)));
  $('#ozet').innerHTML = [[`${biten} / ${liste.length}`, 'deneme bitti'], [`${yapilan} / ${toplam}`, 'adım geçti']]
    .map(([a, t]) => `<div><b class="big">${a}</b><span>${t}</span></div>`).join('') +
    (sira ? `<div><a class="button" href="#${sira.kimlik}">Sıradaki: ${md(sira.baslik)}</a><span>&nbsp;</span></div>` : '');
  $('#ilerleme i').style.width = (yapilan / toplam * 100) + '%';
}

(async () => {
  try { await veriYukle(); } catch (e) { durum('Liste okunamadı: ' + e.message, true); return; }
  try { await Notlar.yukle(); } catch (e) { durum(e.message, true); }
  ciz(); ozet();
  if (location.hash) { const el = document.getElementById(location.hash.slice(1)); if (el) el.scrollIntoView(); }
})();
