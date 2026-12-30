'use strict';
/* The car in 3D, for every page: the printed parts and boards from files/arac-model.* (uret.js packs mechanical/cikti),
   the wires along their routes, labels, picking. It follows the one selection of arac-ortak.js. A page changes how a
   mesh looks with `stil`: given what the mesh is ({kind:'p'|'w'|'g', n: mesh name, p: part, k: wire, g: group}), it
   returns nothing for the usual look, or {gizli}, {op: opacity}, {parla: colour}, {renk: colour}.

     const s = aracSahne({stage: $('#stage'), views: $('#views'), layers: $('#layers'), ...});
     s.stil = info => ...; s.yenile();

   Another model (the controller): {model: 'files/kumanda-model', renk: name => colour, zemin: false}. Its meshes are all
   kind 'g' with no group, and the car's wires, boards and boxes are left out.
*/
function aracSahne(o) {
  const { GROUPS, MODES, PARTCOL, MESH2PART, EXTRA_BOX, UPPER } = ARAC;
  const stage = o.stage, labelsEl = o.labels, tip = o.tip, lo = o.loading, baska = !!o.model;
  const api = { stil: null, hazir: null, yenile: () => apply(), bak, setView: i => setView(i), mod: groupMode => { Object.assign(modes, groupMode); renderLayers(); apply(); } };
  if (!window.THREE || !THREE.OrbitControls) {
    if (lo) lo.textContent = '3D kitaplığı yüklenemedi. Sayfanın geri kalanı yine kullanılabilir.';
    api.hazir = Promise.resolve(false);
    return api;
  }
  const renderer = new THREE.WebGLRenderer({antialias: true});
  renderer.setPixelRatio(Math.min(devicePixelRatio, 2));
  stage.prepend(renderer.domElement);
  renderer.domElement.setAttribute('aria-label', o.etiket || 'Rover\'ın döndürülebilir 3D modeli');
  renderer.domElement.tabIndex = 0;
  const scene = new THREE.Scene();
  const camera = new THREE.PerspectiveCamera(35, 1, 5, 5000);
  camera.up.set(0, 0, 1);
  const controls = new THREE.OrbitControls(camera, renderer.domElement);
  controls.enableDamping = true; controls.dampingFactor = .12;
  scene.add(new THREE.HemisphereLight(0xffffff, 0x8890a0, .75));
  const sun = new THREE.DirectionalLight(0xffffff, .75); sun.position.set(300, 400, 700); scene.add(sun);
  const fill = new THREE.DirectionalLight(0xffffff, .35); fill.position.set(-400, -300, 200); scene.add(fill);
  const ground = new THREE.Mesh(new THREE.CircleGeometry(420, 64), new THREE.MeshBasicMaterial({color: 0x000000, transparent: true, opacity: .06}));
  ground.position.z = -.5; if (o.zemin !== false) scene.add(ground);

  const all = [];                       // every mesh: model, boxes, wires
  const wireMeshes = {};                // k -> [mesh]
  const partMeshes = {};                // id -> [mesh]
  const pickables = [];
  const modes = Object.fromEntries(GROUPS.map(g => [g.id, (o.modlar || {})[g.id] ?? g.def]));
  const kablolar = o.kablolar !== false && !baska;
  let needs = true;
  const req = () => { needs = true; };
  const dark = () => document.documentElement.dataset.theme === 'dark' || (document.documentElement.dataset.theme !== 'light' && matchMedia('(prefers-color-scheme: dark)').matches);

  function theme() {
    const d = dark();
    scene.background = new THREE.Color(d ? 0x17191b : 0xf1f2f3);
    ground.material.color.set(d ? 0xffffff : 0x000000);
    for (const m of all) m.userData.renk0 = m.userData.base(d);
    apply();
  }

  // views
  const VIEWS = o.gorunumler || ARAC.VIEWS;
  if (o.views) {
    o.views.innerHTML = VIEWS.map((v, i) => `<button data-v="${i}" aria-pressed="${i === 0}">${v.ad}</button>`).join('');
    o.views.querySelectorAll('button').forEach(b => b.onclick = () => setView(+b.dataset.v));
  }
  function setView(i, instant) {
    const v = VIEWS[i];
    if (o.views) o.views.querySelectorAll('button').forEach(b => b.setAttribute('aria-pressed', +b.dataset.v === i));
    if (v.modes) { Object.assign(modes, v.modes); renderLayers(); apply(); }
    bak(v.pos, v.tgt, instant);
  }
  function bak(pos, tgt, instant) {
    const from = camera.position.clone(), to = new THREE.Vector3(...pos), t0 = controls.target.clone(), t1 = new THREE.Vector3(...tgt);
    if (instant || sakin()) { camera.position.copy(to); controls.target.copy(t1); controls.update(); req(); return; }
    const T = performance.now();
    const step = now => { const a = Math.min(1, (now - T) / 600), e = a < .5 ? 2 * a * a : 1 - (-2 * a + 2) ** 2 / 2;
      camera.position.lerpVectors(from, to, e); controls.target.lerpVectors(t0, t1, e); controls.update(); req(); if (a < 1) requestAnimationFrame(step); };
    requestAnimationFrame(step);
  }
  function renderLayers() {
    if (!o.layers) return;
    o.layers.innerHTML = GROUPS.map(g => `<span>${g.ad}</span><button data-g="${g.id}" aria-label="${g.ad}: ${MODES[modes[g.id]]}">${MODES[modes[g.id]]}</button>`).join('');
    o.layers.querySelectorAll('button').forEach(b => b.onclick = () => { modes[b.dataset.g] = (modes[b.dataset.g] + 1) % 3; renderLayers(); apply(); });
  }
  renderLayers();

  // wire filters
  const catOn = Object.fromEntries(CATS.map(c => [c.id, true]));
  if (o.filters) {
    o.filters.innerHTML = CATS.map(c => `<button data-c="${c.id}" aria-pressed="true">${c.b ? `<span class="sw pair" data-a="${CLS[c.a].v}" data-b="${CLS[c.b].v}"></span>` : `<span class="sw" data-c="${CLS[c.a].v}"></span>`}${c.ad}</button>`).join('');
    paint(o.filters);
    o.filters.querySelectorAll('button').forEach(b => b.onclick = () => { catOn[b.dataset.c] = !catOn[b.dataset.c]; b.setAttribute('aria-pressed', catOn[b.dataset.c]); apply(); });
  }
  if (o.showOpt) o.showOpt.onchange = () => apply();

  // the look of every mesh: its group's mode, the selection, then what the page says
  function apply() {
    const s = sel, wk = s && s.type === 'w' ? s.id : null, pid = s && s.type === 'p' ? s.id : null;
    const ends = wk ? ARAC.ends(wk) : [], pw = pid ? connOf(pid) : [];
    const showOpt = !o.showOpt || o.showOpt.checked;
    for (const m of all) {
      const u = m.userData;
      let vis = true, op = 1, em = 0x000000, ei = 0, renk = u.renk0;
      if (u.kind === 'g') {
        const md = modes[u.g];
        vis = md !== 2; op = md === 1 ? (u.g === 'teker' ? .35 : .16) : 1;
      } else if (u.kind === 'p') {
        const hit = u.p === pid || ends.includes(u.p);
        const ust = UPPER.has(u.p) ? modes.ust : 0;
        vis = ust !== 2 || hit;
        op = s && !hit ? .2 : ust === 1 ? .3 : 1;
        if (hit) { em = 0xffffff; ei = .22; }
      } else {
        const w = WBY[u.k];
        vis = catOn[w.cat] && (!w.opt || showOpt);
        const on = !s || w.k === wk || pw.includes(w.k);
        op = on ? (w.opt ? .55 : 1) : .12;
        if (w.k === wk) { em = 0x333333; ei = 1; }
      }
      const st = api.stil && api.stil(u);
      if (st) {
        if (st.gizli) vis = false;
        if (st.op != null) op = st.op;
        if (st.renk) renk = st.renk;
        if (st.parla) { em = st.parla; ei = st.guc ?? .45; }
      }
      m.visible = vis;
      m.material.color.set(renk);
      m.material.transparent = op < 1; m.material.opacity = op; m.material.depthWrite = op >= 1;
      m.material.emissive.set(em); m.material.emissiveIntensity = ei;
    }
    req();
  }
  listeners.push(() => apply());

  // wires
  function tube(pts, r, v, k) {
    const path = new THREE.CurvePath();
    const P = pts.map(p => new THREE.Vector3(...p));
    for (let i = 1; i < P.length; i++) path.add(new THREE.LineCurve3(P[i - 1], P[i]));
    const geo = new THREE.TubeGeometry(path, Math.max(8, Math.round(plen(pts) / 4)), r, 8, false);
    const m = new THREE.Mesh(geo, new THREE.MeshStandardMaterial({roughness: .5, metalness: 0}));
    m.userData = {k, kind: 'w', base: () => css(v) || '#888'};
    return m;
  }
  if (kablolar) {
    const offs = [[.85,.85,.85],[-.85,-.85,-.85]];
    for (const w of W) {
      const arr = wireMeshes[w.k] = [];
      const r = w.n && w.n > 6 ? 2.4 : w.n ? 1.3 : (w.cat === 'guc' || w.cat === 'motor') ? 1.5 : w.cat === 'veri' ? 1.4 : 1.0;
      for (const pl of w.r) {
        if (w.p.length === 2) w.p.forEach((c, i) => arr.push(tube(pl.map(p => p.map((x, j) => x + offs[i][j] * (r + .3))), r, CLS[c].v, w.k)));
        else arr.push(tube(pl, r, CLS[w.p[0]].v, w.k));
      }
      arr.forEach(m => { scene.add(m); pickables.push(m); all.push(m); });
    }
  }
  // boxes for the boards that have no mesh
  for (const [id, spec] of Object.entries(baska ? {} : EXTRA_BOX)) {
    for (let i = 0; i < spec.length; i += 2) {
      const m = new THREE.Mesh(new THREE.BoxGeometry(...spec[i + 1]), new THREE.MeshStandardMaterial({roughness: .6}));
      m.position.set(...spec[i]); m.userData = {p: id, kind: 'p', n: '_' + id, base: () => PARTCOL[id]};
      scene.add(m); pickables.push(m); all.push(m); (partMeshes[id] = partMeshes[id] || []).push(m);
    }
  }

  // labels: the part code; the name too when it is selected
  const labelEls = labelsEl ? PARTS.map(p => {
    const el = document.createElement('div');
    el.className = 'lbl'; el.title = p.ad;
    el.tabIndex = 0; el.setAttribute('role', 'button');
    tusla(el, () => select('p', p.id, '3d'));
    labelsEl.appendChild(el);
    return [p, el];
  }) : [];
  if (o.showLabels) o.showLabels.onchange = () => { labelsEl.style.display = o.showLabels.checked ? '' : 'none'; req(); };
  const v3 = new THREE.Vector3();
  function placeLabels() {
    if (!labelsEl || (o.showLabels && !o.showLabels.checked)) return;
    const w = stage.clientWidth, h = stage.clientHeight;
    const ends = sel && sel.type === 'w' ? ARAC.ends(sel.id) : [];
    for (const [p, el] of labelEls) {
      v3.set(...p.p).project(camera);
      const isSel = !!sel && ((sel.type === 'p' && sel.id === p.id) || ends.includes(p.id));
      const seen = (partMeshes[p.id] || []).some(m => m.visible);
      const show = seen && v3.z < 1 && Math.abs(v3.x) < 1.05 && Math.abs(v3.y) < 1.05 && (!sel || sel.type !== 'w' || isSel) && (!o.etiketler || o.etiketler(p.id) || isSel);
      el.style.display = show ? '' : 'none';
      if (!show) continue;
      el.style.opacity = sel && sel.type === 'p' && !isSel ? .35 : 1;
      el.style.left = ((v3.x + 1) / 2 * w) + 'px'; el.style.top = ((1 - v3.y) / 2 * h) + 'px';
      const html = isSel ? `<b>${p.id}</b> ${esc(p.ad)}` : `<b>${p.id}</b>`;
      if (el.innerHTML !== html) el.innerHTML = html;
      el.classList.toggle('sel', isSel);
      el.classList.toggle('ariza', !!(o.ariza && o.ariza(p.id)));
    }
  }

  // picking
  const ray = new THREE.Raycaster(), ndc = new THREE.Vector2();
  function pick(e) {
    const r = renderer.domElement.getBoundingClientRect();
    ndc.set((e.clientX - r.left) / r.width * 2 - 1, -((e.clientY - r.top) / r.height) * 2 + 1);
    ray.setFromCamera(ndc, camera);
    const hits = ray.intersectObjects(pickables.filter(m => m.visible), false);
    return hits.length ? hits[0].object : null;
  }
  const ad = u => u.kind === 'w' ? `${u.k} · ${wtitle(WBY[u.k])}` : u.p ? `${u.p} · ${nameOf(u.p)}` : (o.adi ? o.adi(u.n) : u.n);
  let down = null;
  renderer.domElement.addEventListener('pointerdown', e => { down = [e.clientX, e.clientY]; });
  renderer.domElement.addEventListener('pointerup', e => {
    if (!down || Math.hypot(e.clientX - down[0], e.clientY - down[1]) > 5) return;
    const m = pick(e), u = m && m.userData;
    if (o.tikla && o.tikla(u)) return;
    if (!u) { if (sel) select(null); return; }
    if (u.kind === 'w') select('w', u.k, '3d'); else if (u.p) select('p', u.p, '3d');
  });
  renderer.domElement.addEventListener('pointermove', e => {
    if (!tip) return;
    if (e.buttons) { tip.style.display = 'none'; return; }
    const m = pick(e);
    if (!m) { tip.style.display = 'none'; renderer.domElement.style.cursor = ''; return; }
    const r = stage.getBoundingClientRect();
    tip.textContent = ad(m.userData);
    tip.style.display = 'block'; tip.style.left = (e.clientX - r.left + 14) + 'px'; tip.style.top = (e.clientY - r.top + 10) + 'px';
    renderer.domElement.style.cursor = 'pointer';
  });
  renderer.domElement.addEventListener('pointerleave', () => { if (tip) tip.style.display = 'none'; });

  // size, loop, theme
  const ro = new ResizeObserver(() => { const w = stage.clientWidth, h = stage.clientHeight; renderer.setSize(w, h, false); camera.aspect = w / h; camera.updateProjectionMatrix(); req(); });
  ro.observe(stage);
  controls.addEventListener('change', req);
  (function loop() { requestAnimationFrame(loop); if (controls.update() || needs) { renderer.render(scene, camera); placeLabels(); needs = false; } })();
  new MutationObserver(theme).observe(document.documentElement, {attributes: true, attributeFilter: ['data-theme']});
  matchMedia('(prefers-color-scheme: dark)').addEventListener('change', theme);
  if (o.bas) bak(o.bas.pos, o.bas.tgt, true); else setView(0, true);
  theme();

  // the model: int16 positions in 1/100 mm, uint16 or uint32 indices, one entry per mesh
  api.hazir = (async () => {
    try {
      const yol = o.model || 'files/arac-model', v = (typeof MODEL_SURUM === 'object' ? MODEL_SURUM : {})[yol.split('/').pop()];
      const q = v ? '?v=' + v : '';                                   // files/ stays a day in the caches: a new model, a new address
      const meta = await (await fetch(yol + '.json' + q)).json();
      const res = await fetch(yol + '.bin' + q);
      if (!res.ok) throw new Error(res.status);
      const total = +res.headers.get('Content-Length') || 0, reader = res.body.getReader(), chunks = [];
      let got = 0;
      for (;;) { const {done, value} = await reader.read(); if (done) break; chunks.push(value); got += value.length;
        if (lo) lo.textContent = `3D model yükleniyor… ${(got / 1e6).toFixed(1)}${total ? ' / ' + (total / 1e6).toFixed(1) : ''} MB`; }
      const buf = new Uint8Array(got); let at = 0; for (const c of chunks) { buf.set(c, at); at += c.length; }
      const ab = buf.buffer;
      for (const e of meta) {
        const pos = new Int16Array(ab, e.p, e.v * 3), f = new Float32Array(e.v * 3);
        for (let i = 0; i < f.length; i++) f[i] = pos[i] / 100;
        const idx = e.b ? new Uint32Array(ab, e.i, e.t * 3) : new Uint16Array(ab, e.i, e.t * 3);
        let geo = new THREE.BufferGeometry();
        geo.setAttribute('position', new THREE.BufferAttribute(f, 3)); geo.setIndex(new THREE.BufferAttribute(idx, 1));
        geo = geo.toNonIndexed(); geo.computeVertexNormals();
        const pid = baska ? null : MESH2PART[e.n];
        const grp = pid || baska ? null : GROUPS.find(g => g.m && g.m.test(e.n));
        let base;
        if (baska) { const r = o.renk ? o.renk(e.n) : null; base = typeof r === 'function' ? r : () => r || '#9aa3ab'; }
        else if (pid) base = () => PARTCOL[pid];
        else if (/^lastik_/.test(e.n)) base = d => d ? '#3a3a3a' : '#2b2b2b';
        else if (/^cam_/.test(e.n)) base = () => '#9cc7e6';
        else if (/^_lamba/.test(e.n)) base = () => '#f2eedc';
        else if (grp && grp.id === 'yuva') base = d => d ? '#6d7680' : '#7d868f';
        else if (grp && grp.id === 'teker') base = d => d ? '#5d646b' : '#8b939b';
        else base = d => d ? '#a7b0b8' : '#9aa3ab';
        const m = new THREE.Mesh(geo, new THREE.MeshStandardMaterial({roughness: .75, metalness: 0, side: THREE.DoubleSide}));
        m.userData = {n: e.n, base, kind: pid ? 'p' : 'g', p: pid, g: grp ? grp.id : baska ? null : 'govde'};
        if (pid) (partMeshes[pid] = partMeshes[pid] || []).push(m);
        if (pid || o.govdeSec) pickables.push(m);
        all.push(m);
        scene.add(m);
      }
      theme();
      if (lo) lo.remove();
      return true;
    } catch (err) {
      if (lo) lo.textContent = '3D model yüklenemedi (' + err.message + '). Sayfanın geri kalanı tam.';
      theme();
      return false;
    }
  })();
  api.meshler = all;
  return api;
}
