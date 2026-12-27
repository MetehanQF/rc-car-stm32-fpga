'use strict';
/* Vitrin: the car and its wiring for anybody, without logging in. Nothing of the house, nothing live, nothing that drives. */
{
  const tel = W.reduce((s, w) => s + (w.n || w.p.length) * w.r.length, 0);
  $('#facts').innerHTML = [[PARTS.length, 'kart ve parça'], [W.length, 'kablo grubu'], [tel, 'tel'], [HOLES.length, 'geçiş deliği']]
    .map(([n, t]) => `<div><b class="big">${n}</b><span>${t}</span></div>`).join('');
}
semaCiz();
aracSahne({
  stage: $('#stage'), labels: $('#labels'), tip: $('#tip'), loading: $('#loading'), views: $('#views'), layers: $('#layers'),
  filters: $('#filters'), showOpt: $('#showOpt'), showLabels: $('#showLabels'),
  etiket: 'C-Rover\'ın döndürülebilir 3D modeli: kartlar ve kablo güzergâhları'
});
