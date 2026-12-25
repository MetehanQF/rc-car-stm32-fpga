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
