'use strict';
const $ = id => document.getElementById(id);
const PROBLEMS = { 403: 'Parola yanlış.', 429: 'Çok fazla yanlış deneme. Bir dakika bekleyip yeniden dene.' };
$('form').addEventListener('submit', async e => {
  e.preventDefault();
  $('problem').textContent = '';
  try {
    const r = await fetch('/login', { method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify({ password: $('password').value }) });
    if (r.ok) return location.reload();
    $('problem').textContent = PROBLEMS[r.status] || 'Giriş yapılamadı.';
    $('password').select();
  } catch { $('problem').textContent = 'Araca ulaşılamadı.'; }
});

/* The car itself, turning slowly; drag to turn it. Its picture stays where it cannot be drawn. */
{
  const stage = $('stage'), still = matchMedia('(prefers-reduced-motion: reduce)');
  const colour = { bg: '#6d3fdc', haze: '#3f1c8c', grid: '#6d3fdc', accent: '#cdbcff', wall: '#fff', ok: '#fff' };
  const rings = [[0.34, 0.5], [0.52, 0.34], [0.74, 0.22], [1.02, 0.13], [1.36, 0.07]];
  let yaw = 2.55, pitch = 0.42, before = 0, held = null, spin = 0.22, ready = false;
  function show(now) {
    if (!held && !still.matches) yaw += spin * Math.min((now - before) / 1000, 0.1);
    before = now;
    const wide = stage.clientWidth / stage.clientHeight;
    Scene.stand(yaw, pitch, 0.94 / Math.min(1, wide * 0.92));
    Scene.draw({ pose: [0, 0, 0], tilt: 0, wheels: [0, 0], colour, trail: [], scan: [], path: [], sights: [], goal: null, chosen: null, stage: true, rings, time: now });
    if (!document.hidden && (!still.matches || held)) requestAnimationFrame(show); else ready = false;
  }
  const go = () => { if (!ready) { ready = true; before = performance.now(); requestAnimationFrame(show); } };
  if (Scene.start(stage, () => { $('scene').classList.add('live'); go(); }, false)) {
    document.addEventListener('visibilitychange', () => { if (!document.hidden && stage.offsetParent && $('scene').classList.contains('live')) go(); });
    addEventListener('resize', go);
    stage.addEventListener('pointerdown', e => { held = [e.clientX, e.clientY]; stage.setPointerCapture(e.pointerId); go(); });
    stage.addEventListener('pointermove', e => {
      if (!held) return;
      yaw -= (e.clientX - held[0]) * 0.008;
      pitch = Math.max(0.15, Math.min(1.2, pitch + (e.clientY - held[1]) * 0.005));
      held = [e.clientX, e.clientY];
    });
    for (const kind of ['pointerup', 'pointercancel']) stage.addEventListener(kind, () => { held = null; });
  }
}
