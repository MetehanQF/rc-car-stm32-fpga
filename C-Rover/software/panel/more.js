'use strict';
/* What the panel does beside showing the car: the house, tours, photos, recorded drives, the check before a drive, measures and
   messages. Runs after panel.js and shares its names. */
const make = (tag, props = {}, ...children) => { const e = Object.assign(document.createElement(tag), props); e.append(...children); return e; };
const clock_ = when => new Date(when * 1000).toLocaleTimeString('tr-TR', { hour: '2-digit', minute: '2-digit' });
function day(when) {
  const d = new Date(when * 1000), today = new Date(), days = Math.round((new Date(today.toDateString()) - new Date(d.toDateString())) / 864e5);
  return (days === 0 ? 'Bugün' : days === 1 ? 'Dün' : d.toLocaleDateString('tr-TR', { day: 'numeric', month: 'long' })) + ' ' + clock_(when);
}
const lasting = sec => sec < 60 ? `${Math.round(sec)} sn` : `${Math.floor(sec / 60)} dk ${Math.round(sec % 60)} sn`;
const read = async path => { const r = await fetch(path); if (r.status === 401) location.reload(); if (!r.ok) throw new Error(path); return r.json(); };

/* ---- four pages in the panel ---- */
const PAGES = ['drive', 'house', 'past', 'car'];
let page = 'drive';
function turnTo(name) {
  page = name;
  for (const p of PAGES) { $(p).hidden = p !== name; $('tab-' + p).setAttribute('aria-selected', p === name); $('tab-' + p).tabIndex = p === name ? 0 : -1; }
  sheet.scrollTop = 0;
  if (name === 'drive') { if (s && shape) drawFront(replay ? seen : s); wake(); }
  if (name === 'past') listDrives();
  if (name === 'house') listPhotos();
  if (name === 'car') askMeasures();
  if (s) more();
}
for (const p of PAGES) $('tab-' + p).addEventListener('click', () => { turnTo(p); if (upright.matches && (p !== 'drive' || !sheet.classList.contains('open'))) unfold(true); });
document.querySelector('.tabs').addEventListener('keydown', e => {
  const by = { ArrowRight: 1, ArrowLeft: -1 }[e.key];
  if (!by) return;
  const next = PAGES[(PAGES.indexOf(page) + by + 4) % 4];
  turnTo(next); $('tab-' + next).focus();
});

/* ---- called with every report ---- */
let drives = null, homeShown = null, firstDrive = true;
function more() {
  if (s.drive) { if (!firstDrive) sumUp(s.drive); drives = null; if (page === 'past') listDrives(); }
  firstDrive = false;
  if ('photos' in s && page === 'house') listPhotos();
  if (s.health) health = s.health;
  $('ready').hidden = false;
  showChecks();
  if (changed('home', [home, s.house])) showHome();
  if (changed('tour', s.tour)) showTour();
  if (s.scan) drawAhead();
  showFollowing();
}

/* ---- the check before a drive ---- */
let health = {};
const SENSOR_NAMES = ['sağ köşe', 'sağ', 'orta', 'sol', 'sol köşe'];
function checks() {
  const on = s.working.stm32, list = [], add = (name, state, says) => list.push([name, state, says]);
  add('STM32', on ? 'ok' : 'bad', on ? 'Haberleşiyor' : HINDRANCES[s.hindrance === 'stm32_missing' ? 'stm32_missing' : 'stm32_silent'][1]);
  const remote = !on ? ['none', 'STM32 olmadan bilinmiyor'] : { 3: ['ok', 'Açık, OTONOM’da'], 6: ['bad', 'Kapalı ya da uzakta. Kumandayı aç.'], 5: ['bad', 'STOP basılı. Bırak, çubukları ortada tut.'], 4: ['wait', 'Kapalı, telefon sürüyor.'],
    0: ['wait', 'Çubukları yarım saniye ortada tut.'], 7: ['none', 'Acil stop açılınca belli olur'] }[s.stm32] || ['wait', 'Açık. MOD’u OTONOM yap, OTONOM anahtarını kapatıp aç.'];
  add('Kumanda', ...remote);
  add('Acil stop', !on ? 'none' : s.stm32 === 7 ? 'bad' : 'ok', !on ? 'STM32 olmadan bilinmiyor' : s.stm32 === 7 ? 'Basılı. Çevirip aç.' : 'Basılı değil');
  add('Batarya', !s.battery ? 'none' : { ok: 'ok', low: 'wait', empty: 'bad' }[s.low], !s.battery ? 'Ölçülmüyor' : `Yaklaşık %${s.charge}, ${number(s.battery, 1)} V` + (s.low === 'ok' ? '' : '. Şarj et.'));
  add('LiDAR', s.working.lidar ? 'ok' : 'bad', s.working.lidar ? 'Dönüyor' : HINDRANCES.lidar[1]);
  add('Jiroskop', !s.working.gyro ? 'bad' : s.autonomy === 'calibrating' ? 'wait' : 'ok', !s.working.gyro ? HINDRANCES.gyro[1] : s.autonomy === 'calibrating' ? 'Sıfırlanıyor. Aracı kıpırdatma.' : 'Sıfırlandı');
  const fitted = shape.sensors.map((x, i) => x.fitted ? i : -1).filter(i => i >= 0), dead = fitted.filter(i => s.ranges[i] === null);
  add('Mesafe sensörleri', !on ? 'none' : dead.length ? 'bad' : 'ok', !on ? 'STM32 olmadan bilinmiyor' : dead.length ? `Cevap yok: ${dead.map(i => SENSOR_NAMES[i]).join(', ')}. Kablosuna bak.` : `${fitted.length} sensör çalışıyor`);
  const floor = s.floor || [], places = ['sağ köşe', 'orta', 'sol köşe'], none = places.filter((_, i) => floor[i] === 0), absent = places.filter((_, i) => floor[i] === null);
  add('Zemin sensörleri', !on || absent.length === 3 ? 'none' : none.length ? 'bad' : absent.length ? 'wait' : 'ok', !on ? 'STM32 olmadan bilinmiyor' : absent.length === 3 ? 'Takılı değil. Araç merdiven boşluğunu göremez.'
    : none.length ? `Zemin yok: ${none.join(', ')}. Araç kaldırılmış olabilir.` : absent.length ? `Zemini henüz görmedi: ${absent.join(', ')}` : 'Üçü de zemini görüyor');
  add('Konum', s.autonomy === 'lost' || s.place === 'searching' ? 'wait' : s.quality < 0.5 ? 'wait' : 'ok', s.autonomy === 'lost' || s.place === 'searching' ? 'Haritada yerini arıyor. Kumandayla biraz gezdir.' : `Haritaya uyumu %${Math.round(s.quality * 100)}`);
  add('Kamera', { none: 'none', missing: 'bad', starting: 'wait' }[s.camera] || 'ok', { none: 'Takılı değil', missing: 'Görüntü yok. Kablosuna bak.', starting: 'Açılıyor', off: 'Kimse izlemediği için kapalı' }[s.camera] || 'Çalışıyor');
  if ('heat' in health || 'weak' in health) {
    const hot = health.heat >= 80, weak = health.weak, was = !weak && health.was_weak;
    add('Pi 5', hot || weak ? 'bad' : health.heat >= 70 || was ? 'wait' : 'ok', [weak ? 'Gerilim düşük, 5 V regülatörüne bak' : was ? 'Açıldığından beri gerilimi en az bir kez düştü' : '', 'heat' in health ? `${health.heat} °C` : ''].filter(Boolean).join('. '));
  }
  if ('room' in health) add('Disk', health.room < 0.5 ? 'bad' : health.room < 2 ? 'wait' : 'ok', `${number(health.room, health.room < 10 ? 1 : 0)} GB boş`);
  return list;
}
function showChecks() {
  const list = checks();
  if (!changed('checks', list)) return;
  // what does not keep it from driving: camera, disk, and the battery until it is empty
  const missing = list.filter(([name, state]) => state === 'bad' || state === 'wait' && !['Kamera', 'Disk', 'Batarya', 'Pi 5', 'Zemin sensörleri'].includes(name)), warned = list.some(([, state]) => state === 'wait');
  $('ready').className = 'ready ' + (missing.some(([, state]) => state === 'bad') ? 'bad' : missing.length || warned ? 'wait' : 'ok');
  set('readyText', !missing.length ? warned ? 'Sürebilir, bir uyarı var' : 'Sürmeye hazır' : missing.length === 1 ? `Eksik: ${missing[0][0]}` : `${missing.length} eksik var`);
  $('checks').replaceChildren(...list.map(([name, state, says]) => make('li', { className: state }, make('b', { textContent: name }), make('span', { textContent: says }))));
}
$('ready').addEventListener('click', () => { turnTo('car'); if (upright.matches) unfold(true); });

/* ---- along a line on the floor ---- */
$('laneWidth').value = localStorage.getItem('lane') || 55;
$('eyes').append(...Array.from({ length: 8 }, () => make('i')));
function showFollowing() {
  const eyes = s.eyes && s.eyes.slice().reverse(), camera = s.camera !== 'none';      // the car tells them from right to left
  $('following').hidden = !eyes && !camera;
  $('alongLine').hidden = !eyes;
  $('eyes').hidden = !eyes || !!s.follow && s.follow.kind === 'lane';
  $('inLane').hidden = !camera;
  $('laneWidth').parentElement.hidden = !camera || !!s.follow;
  $('alongLine').setAttribute('aria-pressed', !!s.follow && s.follow.kind === 'line');
  $('inLane').setAttribute('aria-pressed', !!s.follow && s.follow.kind === 'lane');
  if (eyes) {
    const light = [...eyes].sort((a, b) => a - b)[1], dark = Math.max(...eyes, light * 1.7, light + 250);
    [...$('eyes').children].forEach((e, i) => { e.style.filter = `brightness(${1 - 0.85 * Math.max(0, eyes[i] - light) / (dark - light)})`; });
  }
  set('followTip', !s.follow ? 'Çizgi için ön tamponu çizginin üstüne koy. Şerit için aracı iki çizginin ortasına, düz bir yere koy.'
    : { following: 'Çizgiyi görüyor.', crossing: 'Çizgi bir an görünmüyor, düz devam ediyor.', 'to the corner': 'Köşeye geldi.', turning: 'Çizginin devamını arıyor.', looking: 'Şeridi arıyor.' }[s.follow.phase]);
}
$('alongLine').addEventListener('click', () => send({ do: 'follow', what: 'line' }));
$('inLane').addEventListener('click', () => {
  localStorage.setItem('lane', $('laneWidth').value);
  send({ do: 'follow', what: 'lane', width: $('laneWidth').value / 100 });
});

/* ---- places, the way home, tours ---- */
let route_ = [];                                            // ids in the order they were touched
const uncover = () => { if (upright.matches) unfold(false); };
const pick = (x, y, name) => { uncover(); choose([x, y], name); };
function showHome() {
  const known = s.house, none = !home.places.length;
  $('noHouse').hidden = known;
  for (const b of $('house').querySelectorAll('button, input')) b.disabled = !known;
  $('quick').hidden = !known || none;
  $('chips').replaceChildren(make('button', { textContent: 'Ev', onclick: () => pick(...home.base, 'Ev') }), ...home.places.map(p => make('button', { textContent: p.name, onclick: () => pick(p.x, p.y, p.name) })));
  $('places').replaceChildren(...home.places.map(p => make('li', {}, make('b', { textContent: p.name }),
    make('button', { textContent: 'Git', disabled: !known, ariaLabel: `${p.name}: git`, onclick: () => pick(p.x, p.y, p.name) }),
    make('button', { textContent: 'Sil', disabled: !known, ariaLabel: `${p.name}: sil`, onclick: () => confirm(`“${p.name}” silinsin mi?`) && send({ do: 'remove', id: p.id }) }))));
  if (none) $('places').append(make('li', { className: 'tip', textContent: 'Henüz ad verilmiş bir yer yok.' }));
  $('zones').replaceChildren(...home.zones.map((z, i) => {
    const [a, b, c] = z.points, long = Math.hypot(a[0] - b[0], a[1] - b[1]), wide = Math.hypot(b[0] - c[0], b[1] - c[1]);
    return make('li', {}, make('b', { textContent: `Bölge ${i + 1}` }), make('span', { textContent: `${number(long, 1)} × ${number(wide, 1)} m` }),
      make('button', { textContent: 'Sil', disabled: !known, ariaLabel: `Bölge ${i + 1}: sil`, onclick: () => confirm(`Bölge ${i + 1} silinsin mi? Araç oraya girebilir.`) && send({ do: 'remove', id: z.id }) }));
  }));
  $('tourMaker').hidden = none;
  const nameOf = id => (home.places.find(p => p.id === id) || {}).name;
  $('plans').replaceChildren(...(home.plans || []).map(p => make('li', { className: 'tall' }, make('b', { textContent: `${p.at}, ${p.days.length === 7 ? 'her gün' : p.days.map(d => DAYS[d]).join(' ')}` }),
    make('span', { textContent: p.places.map(nameOf).join(', ') + (p.photos ? ', fotoğraflı' : '') + (p.back ? ', sonra ev' : '') }),
    make('button', { textContent: 'Sil', disabled: !known, ariaLabel: `${p.at} turunu sil`, onclick: () => confirm(`${p.at} turu silinsin mi?`) && send({ do: 'remove', id: p.id }) }))));
  $('lowHome').checked = !!home.back_when_low;
  route_ = route_.filter(id => home.places.some(p => p.id === id));
  showRoute();
  if (homeShown !== JSON.stringify(home.places)) { homeShown = JSON.stringify(home.places); if (!replay) again(); }
}
function showRoute() {
  $('tourChips').replaceChildren(...home.places.map(p => {
    const at = route_.indexOf(p.id);
    return make('button', { textContent: (at < 0 ? '' : `${at + 1}. `) + p.name, ariaPressed: at >= 0, disabled: !s.house, onclick: () => { if (at < 0) route_.push(p.id); else route_.splice(at, 1); showRoute(); } });
  }));
  $('tourGo').disabled = !route_.length || !s.house;
  $('tourGo').className = route_.length ? 'primary' : '';
  $('planGo').disabled = $('tourGo').disabled;
}
$('tourGo').addEventListener('click', async () => {
  if (await send({ do: 'tour', places: route_, photos: $('tourPhotos').checked, back: $('tourBack').checked })) { route_ = []; showRoute(); turnTo('drive'); uncover(); }
});
const DAYS = ['Pzt', 'Sal', 'Çar', 'Per', 'Cum', 'Cmt', 'Paz'];
$('planDays').append(...DAYS.map((d, i) => make('label', {}, make('input', { type: 'checkbox', value: i, checked: i < 5 }), d)));
$('planner').addEventListener('submit', async e => {
  e.preventDefault();
  const days = [...$('planDays').querySelectorAll(':checked')].map(x => +x.value);
  if (await send({ do: 'plan', at: $('planAt').value, days, zone: Intl.DateTimeFormat().resolvedOptions().timeZone, places: route_, photos: $('tourPhotos').checked, back: $('tourBack').checked })) { route_ = []; showRoute(); note('Tur planlandı.'); }
});
$('lowHome').addEventListener('change', async () => { if (await send({ do: 'back when low', on: $('lowHome').checked })) note($('lowHome').checked ? 'Batarya azalınca eve dönecek.' : 'Kendiliğinden eve dönmeyecek.'); });
$('bringIn').addEventListener('click', () => $('houseFile').click());
$('houseFile').addEventListener('change', async () => {
  const file = $('houseFile').files[0];
  $('houseFile').value = '';
  if (!file || !confirm(`“${file.name}” yüklensin mi? Aracın şimdiki haritası, yerleri ve planları kenara konur.`)) return;
  try {
    const r = await fetch('/house', { method: 'POST', headers: { 'Content-Type': 'application/x-rover-house' }, body: file });
    note(r.ok ? 'Ev yüklendi. Araç yerini arıyor.' : PROBLEMS[(await r.json()).error] || 'Dosya yüklenemedi.', 6000);
  } catch { note('Dosya araca ulaşmadı.'); }
});
const STOPS = { waiting: ['', 'sırada'], going: ['wait', 'gidiyor'], there: ['ok', 'vardı'], missed: ['bad', 'ulaşamadı'] };
function showTour() {
  $('touring').hidden = !s.tour;
  if (!s.tour) return;
  $('touringTitle').textContent = s.tour.over ? 'Tur bitti' : 'Tur sürüyor';
  $('stops').replaceChildren(...s.tour.stops.map(({ name, state }) => make('li', { className: STOPS[state][0] }, make('b', { textContent: name || 'Ev' }), make('span', { textContent: STOPS[state][1] }))));
}
$('goHome').addEventListener('click', async () => { if (await send({ do: 'home' })) { note('Eve dönüyor.'); uncover(); } });
$('setHome').addEventListener('click', async () => { if (await send({ do: 'base' })) note('Aracın durduğu yer artık evi.'); });
$('here').addEventListener('submit', async e => { e.preventDefault(); if (await send({ do: 'place', name: $('hereName').value })) $('hereName').value = ''; });
$('nameIt').addEventListener('click', () => { $('confirm').hidden = true; $('naming').hidden = false; $('newName').value = ''; $('newName').focus(); });
$('unnamed').addEventListener('click', () => choose(null));
$('naming').addEventListener('submit', async e => {
  e.preventDefault();
  if (await send({ do: 'place', name: $('newName').value, x: chosen[0], y: chosen[1] })) { choose(null); note('Kaydedildi.'); }
});

/* ---- drawing where the car must not go; always on the map from above ---- */
let wasSolid = false;
function fence(on) {
  fencing = on ? { points: null, from: null } : null;
  $('fencing').hidden = !on; $('fenceSave').hidden = true; $('fenceHint').hidden = false;
  if (on) { choose(null); wasSolid = solid; if (solid) look3d(false); uncover(); } else if (wasSolid) { wasSolid = false; look3d(true); }
  wake();
}
function drawFence(points) {
  fencing.points = points;
  $('fenceSave').hidden = false; $('fenceHint').hidden = true;
  wake();
}
$('fence').addEventListener('click', () => fence(true));
$('fenceNo').addEventListener('click', () => fence(false));
$('fenceSave').addEventListener('click', async () => { if (await send({ do: 'zone', points: fencing.points })) { fence(false); note('Araç oraya girmeyecek.'); } });

/* ---- photos ---- */
async function listPhotos() {
  let all;
  try { all = (await read('/photos')).photos; } catch { all = []; }
  $('photos').replaceChildren(...all.slice(0, 60).map(p => make('button', { ariaLabel: `${p.label || 'Fotoğraf'}, ${day(p.when)}`, onclick: () => showPhoto(p) }, make('img', { src: `/photos/${p.id}`, loading: 'lazy', alt: '' }), make('span', { textContent: p.label || clock_(p.when) }))));
  if (!all.length) $('photos').append(make('p', { className: 'tip', textContent: 'Henüz fotoğraf yok. Kameranın altındaki “Fotoğraf çek”le ya da turda çekilir.' }));
}
function showPhoto(p) {
  $('photoBig').src = `/photos/${p.id}`; $('photoBig').alt = p.label || 'Aracın çektiği fotoğraf';
  $('photoText').textContent = [p.label, day(p.when)].filter(Boolean).join(', ');
  $('photoSave').href = `/photos/${p.id}`; $('photoSave').download = `rover-${p.id}.jpg`;
  $('photoNo').onclick = async () => { if (confirm('Bu fotoğraf silinsin mi?') && await send({ do: 'no photo', id: p.id })) { $('photo').close(); listPhotos(); } };
  $('photo').showModal();
}
$('photoClose').addEventListener('click', () => $('photo').close());
$('shoot').addEventListener('click', async () => {
  $('shoot').disabled = true;
  if (await send({ do: 'photo' })) note('Fotoğraf çekildi, Ev sekmesinde.');
});

/* ---- recorded drives ---- */
const RESULTS = { arrived: ['ok', 'vardı'], unreachable: ['bad', 'yol bulamadı'], stuck: ['bad', 'sıkıştı'], lost: ['bad', 'yerini kaybetti'], off_track: ['', 'çizgi bitti'], idle: ['', 'durduruldu'] };
function told(d) {
  const [kind, end] = d.by === 'hand' ? ['', 'kumandayla'] : RESULTS[d.result] || ['', ''];
  return { kind, name: d.to || (d.by === 'hand' ? 'Elle sürüş' : 'Sürüş'), says: [`${number(d.metres, 1)} m`, lasting(d.seconds), end, d.contacts ? `${d.contacts} temas` : ''].filter(Boolean).join(', ') };
}
async function listDrives() {
  if (!drives) { try { ({ drives } = await read('/drives')); } catch { drives = []; } }
  $('drives').replaceChildren(...drives.map(d => {
    const { kind, name, says } = told(d);
    return make('li', { className: 'tall ' + kind }, make('b', { textContent: name }), make('span', { textContent: `${day(d.began)}. ${says}` }), make('button', { textContent: 'İzle', ariaLabel: `${name}, ${day(d.began)}: izle`, onclick: () => watchAgain(d) }));
  }));
  if (!drives.length) $('drives').append(make('li', { className: 'tip', textContent: 'Araç sürülünce kayıtlar burada birikir. En yeni 100 sürüş saklanır.' }));
}
let sumTimer = 0;
function sumUp(d) {
  if (replay || d.by === 'hand' || chosen || fencing) return;
  const { name, says } = told(d);
  $('summaryText').replaceChildren(make('b', { textContent: name }), ' ' + says);
  $('summary').hidden = false; $('hint').hidden = true;
  $('summaryPlay').onclick = () => watchAgain(d);
  clearTimeout(sumTimer);
  sumTimer = setTimeout(() => { $('summary').hidden = true; }, 15000);
}
$('summaryNo').addEventListener('click', () => { $('summary').hidden = true; });

async function watchAgain(d) {
  $('summary').hidden = true;
  let frames;
  try {
    const r = await fetch(`/drives/${d.id}`);
    if (!r.ok) throw 0;
    frames = (await r.text()).trim().split('\n').map(line => JSON.parse(line));
  } catch { return note('Kayıt açılamadı.'); }
  if (frames.length < 2) return note('Bu kayıt boş.');
  let scan = [], path = [], of = { places: [], zones: [], base: [0, 0] };
  for (const f of frames) {                                 // what was written only now and then holds until the next time
    if (f.scan) { scan = f.scan; path = f.path; } else { f.scan = scan; f.path = path; }
    if (f.home) of = f.home;
    f.home = of;
  }
  const from = frames[0].t, till = frames.at(-1).t;
  if (replay) stopWatching(false);
  fence(false); choose(null);
  let map = -1;
  replay = {
    playing: true, pace: 1, t: from, i: 0, get home() { return frames[this.i].home; },
    move(ms) {
      if (this.playing) { this.t = Math.min(till, this.t + Math.min(ms, 500) / 1000 * this.pace); if (this.t >= till) { this.playing = false; bar(); } }
      return this.t;
    },
    near() {                                                // the reports around that moment
      if (frames[this.i].t > this.t) this.i = 0;
      while (this.i < frames.length - 1 && frames[this.i + 1].t <= this.t) this.i++;
      let m = this.i;
      while (m > 0 && !('map' in frames[m])) m--;
      if (m !== map) { map = m; readMap(frames[m].map || null); }
      if (document.activeElement !== $('seek') || this.playing) $('seek').value = 1000 * (this.t - from) / (till - from);
      set('replayAt', `${lasting(this.t - from)} / ${lasting(till - from)}`);
      return frames.slice(Math.max(0, this.i - 2), this.i + 4);
    },
    to(share) { this.t = from + share * (till - from); },
  };
  $('replayOf').textContent = `${told(d).name}, ${day(d.began)}`;
  $('replay').hidden = false; $('main').classList.add('old');
  noMap();
  pose = eye = null; trail = [];
  uncover(); bar(); wake();
}
function bar() {
  if (!replay) return;
  $('play').textContent = replay.playing ? 'Durdur' : replay.t >= 0 && $('seek').value >= 999 ? 'Baştan' : 'Oynat';
  $('faster').textContent = replay.pace + '×';
}
function stopWatching(back = true) {
  replay = null;
  $('replay').hidden = true; $('main').classList.remove('old');
  if (!back) return;
  noMap();
  if (liveMap) readMap(liveMap);
  pose = eye = null; trail = []; reports = s ? [s] : [];
  shown.ranges = null;
  if (s) showDash(s);
  wake();
}
$('play').addEventListener('click', () => { if ($('play').textContent === 'Baştan') { replay.to(0); trail = []; } replay.playing = !replay.playing; bar(); wake(); });
$('faster').addEventListener('click', () => { replay.pace = { 1: 3, 3: 8, 8: 1 }[replay.pace]; bar(); });
$('seek').addEventListener('input', () => { replay.playing = false; trail = []; replay.to($('seek').value / 1000); bar(); wake(); });
$('replayEnd').addEventListener('click', () => stopWatching());

/* ---- the camera: larger, and the way drawn onto its picture ---- */
const swapped = () => document.querySelector('.panel').classList.contains('swapped');
$('big').addEventListener('click', () => swap(!swapped()));
$('mapBack').addEventListener('click', () => swap(false));
function swap(on) {
  document.querySelector('.panel').classList.toggle('swapped', on);
  $(on ? 'main' : 'cameraBox').prepend($('cameraStage'));
  $(on ? 'cameraBox' : 'main').prepend($('mapStage'));
  if (on) { if (!watching) $('watch').click(); choose(null); }
  $('big').textContent = on ? 'Küçült' : 'Büyüt';
  uncover();
  eye = null;
  drawAhead(); wake();
}
/* Where the car is going, as a band as wide as the car, no farther than the floor can be seen. */
function drawAhead() {
  const c = $('ahead'), w = c.clientWidth, h = c.clientHeight, image = $('picture');
  if (!w || !shape) return;
  const ratio = sized(c, w, h), g = c.getContext('2d');
  g.setTransform(ratio, 0, 0, ratio, 0, 0);
  g.clearRect(0, 0, w, h);
  if (image.hidden || !image.naturalWidth || !s || !busy(s) || s.hindrance || !s.path || s.path.length < 4) return;
  const fit = Math.min(w / image.naturalWidth, h / image.naturalHeight), W = image.naturalWidth * fit, H = image.naturalHeight * fit;
  const { x: ahead, z, tilt: down, wide } = shape.camera, a = down * Math.PI / 180, focal = W / 2 / Math.tan(wide * Math.PI / 360);
  const [px, py, turned] = s.pose, cos = Math.cos(turned), sin = Math.sin(turned), own = (x, y) => [(x - px) * cos + (y - py) * sin, -(x - px) * sin + (y - py) * cos];
  const open = new Array(72).fill(Infinity), slot = (x, y) => Math.floor((Math.atan2(y, x) / Math.PI + 1) * 36) % 72;      // how far the laser saw each way
  pairs(s.scan, (x, y) => { const [u, v] = own(x, y), k = slot(u, v); open[k] = Math.min(open[k], Math.hypot(u, v)); });
  const line = [];
  let far = 0, last = null;
  softened(s.path).forEach(([x, y]) => {
    const p = own(x, y);
    if (last && far >= 0) far += Math.hypot(p[0] - last[0], p[1] - last[1]);
    last = p;
    if (far < 0 || far > 3.5 || Math.hypot(...p) > open[slot(...p)] + 0.05 && p[0] > 0.3) { far = -1; return; }
    if (p[0] > ahead + 0.16) line.push(p);
  });
  if (line.length < 2) return;
  const seenAt = (u, v) => { const f = (u - ahead) * Math.cos(a) + z * Math.sin(a), up = (u - ahead) * Math.sin(a) - z * Math.cos(a); return [w / 2 - focal * v / f, h / 2 - focal * up / f]; };
  const sides = [1, -1].map(side => line.map((p, i) => {
    const q = line[Math.min(i + 1, line.length - 1)], o = line[Math.max(i - 1, 0)], l = Math.hypot(q[0] - o[0], q[1] - o[1]) || 1;
    return seenAt(p[0] - side * (q[1] - o[1]) / l * shape.width / 2, p[1] + side * (q[0] - o[0]) / l * shape.width / 2);
  }));
  g.save();
  g.beginPath(); g.rect((w - W) / 2, (h - H) / 2, W, H); g.clip();
  const fade = g.createLinearGradient(0, sides[0].at(-1)[1], 0, h);
  fade.addColorStop(0, 'rgb(242 138 53 / .15)'); fade.addColorStop(1, 'rgb(242 138 53 / .5)');
  g.fillStyle = fade;
  const band = new Path2D();
  for (let i = 1; i < line.length; i++) {                   // every piece the same way round, so that overlaps count once
    const q = [sides[0][i - 1], sides[0][i], sides[1][i], sides[1][i - 1]];
    const area = q.reduce((n, [x, y], k) => { const [u, v] = q[(k + 1) % 4]; return n + x * v - u * y; }, 0);
    const piece = new Path2D();
    (area < 0 ? q.reverse() : q).forEach(p => piece.lineTo(...p));
    piece.closePath();
    band.addPath(piece);
  }
  g.fill(band);
  const middle = line.map(p => seenAt(...p));
  g.strokeStyle = colour.accent; g.lineWidth = Math.max(3, w / 160); g.lineJoin = g.lineCap = 'round';
  g.beginPath(); middle.forEach(p => g.lineTo(...p)); g.stroke();
  g.restore();
}

/* ---- measures of the real car ---- */
const MEASURES = {
  wheel: ['Tekerlek çapı', 'mm', 'Lastikle birlikte, yerde ölç.'], rpm: ['Tekerlek hızı', 'devir/dk', 'Tam güçte, tekerlek boştayken.'], track: ['İz genişliği', 'mm', 'Sol ve sağ tekerleğin ortaları arası.'],
  scrub: ['Dönüş kaybı', 'kat', 'Araç istenenden yavaş dönüyorsa büyüt.'], lidar_yaw: ['LiDAR yönü', '°', 'Üçgeni düz ileri bakıyorsa 0, sola dönükse artı.'], camera_tilt: ['Kamera eğimi', '°', 'Aşağı doğru.'],
};
let asked_ = false;
async function askMeasures() {
  if (asked_) return;
  let got;
  try { got = await read('/measures'); } catch { return; }
  asked_ = true;
  const rows = Object.entries(MEASURES).map(([key, [name, unit, tip]]) => {
    const { value, usual, low, high } = got.measures[key];
    return make('label', {}, make('b', { textContent: name }), make('input', { type: 'number', name: key, value, min: low, max: high, step: key === 'scrub' ? 0.05 : key === 'wheel' ? 0.5 : 1, required: true }), make('i', { textContent: unit }), make('small', { textContent: `${tip} Tasarımda ${number(usual, usual % 1 ? 1 : 0)}.` }));
  });
  const corners = make('label', { className: 'tick' }, make('input', { type: 'checkbox', name: 'corners', checked: !!got.measures.corners.value }), ' Köşe sensörleri takılı');
  $('measures').replaceChildren(make('p', { className: 'tip', textContent: 'Gerçek araçta ölçünce düzelt. Kaydedince program birkaç saniyeliğine yeniden başlar.' }), ...rows, corners, make('p', { className: 'tip', id: 'learned' }), make('button', { textContent: 'Kaydet ve yeniden başlat', disabled: !got.changeable }));
  $('learned').textContent = `Sürerken ölçülen gerçek hız, beklenenin %${Math.round(100 * s.scale)} kadarı.`;
}
$('measures').addEventListener('submit', async e => {
  e.preventDefault();
  const form = new FormData(e.target), measures = Object.fromEntries(Object.keys(MEASURES).map(k => [k, +form.get(k)]));
  measures.corners = form.has('corners') ? 1 : 0;
  if (await send({ do: 'measure', measures })) { asked_ = false; note('Kaydedildi. Program yeniden başlıyor.', 8000); }
});

/* ---- messages ---- */
async function phone() {
  const can = 'serviceWorker' in navigator && 'PushManager' in window && 'Notification' in window;
  if (!can) { $('bell').hidden = true; $('bellText').textContent = 'Bu tarayıcı bildirim alamıyor. iPhone’da önce paneli Ana Ekran’a ekle.'; return; }
  const worker = await navigator.serviceWorker.register('/sw.js'), now = await worker.pushManager.getSubscription();
  $('bell').textContent = now ? 'Bildirimleri kapat' : 'Bildirimleri aç';
  $('bell').onclick = async () => {
    $('bell').disabled = true;
    try {
      if (now) { await send({ do: 'bell', on: false, address: now.endpoint }); await now.unsubscribe(); note('Bildirimler kapandı.'); } else if (await Notification.requestPermission() !== 'granted') note('Tarayıcı bildirimlere izin vermiyor. İzni site ayarlarından aç.', 7000);
      else {
        const { key } = await read('/bell'), raw = Uint8Array.from(atob(key.replace(/-/g, '+').replace(/_/g, '/')), c => c.charCodeAt(0));
        const made = await worker.pushManager.subscribe({ userVisibleOnly: true, applicationServerKey: raw });
        if (await send({ do: 'bell', on: true, address: made.endpoint })) note('Bu cihaza haber gelecek.'); else await made.unsubscribe();
      }
    } catch { note('Bildirim açılamadı. Tarayıcının bildirim ayarına bak.', 6000); }
    $('bell').disabled = false;
    phone();
  };
}
phone().catch(() => { $('bell').hidden = true; $('bellText').textContent = 'Bildirimler burada kullanılamıyor.'; });

const visits = +(localStorage.getItem('visits') || 0);
if (visits < 3) { localStorage.setItem('visits', visits + 1); setTimeout(() => { if (s && !busy(s) && !chosen) note('Hedef için dokun, gezmek için sürükle.', 6000); }, 1500); }
turnTo('drive');
connect();
film();
