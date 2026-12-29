'use strict';
/* Kumanda: the hand controller's print list and its assembly, on its own model (files/kumanda-model.*, uret.js packs
   kumanda/cikti). Every mesh belongs to the first step whose pattern names it. Kept on the car as
   baski:kumanda.<part> and montaj:kumanda.<step>. */
serit('kumanda');

const RENK = [['on_kabuk', '#2B2F35'], ['arka_kapak', '#3B4048'], ['tutamak', '#E07A2E'], ['stop_koruma', '#E07A2E'], ['gimbal_cercevesi', '#E07A2E'],
  ['enkoder_dugmesi', '#C9CED3'], ['tus_', '#C9CED3'], ['isik', '#F2EEDC'], ['pcf', '#2F7D55'], ['tft', '#111A22'], ['gimbal', '#A9AFB6'],
  ['titresim', '#C9CED3'], ['pil', '#2E6DB4'], ['anahtar', '#C9CED3'], ['arm', '#C8302A'], ['enkoder', '#A9AFB6'], ['stop_butonu', '#C8302A'],
  ['led', '#F2EEDC'], ['esp32', '#2F7D55'], ['sarj', '#2E6DB4'], ['yukseltici', '#2E6DB4'], ['buzzer', '#111111']];   // as kumanda.py's renders
const renkOf = n => (RENK.find(([p]) => n.replace(/^_/, '').startsWith(p)) || [0, '#888888'])[1];
const AD = {on_kabuk: 'ön kabuk', arka_kapak: 'arka kapak', tutamak_sol: 'sol tutamak', tutamak_sag: 'sağ tutamak', stop_koruma: 'stop koruma halkası',
  gimbal_cercevesi_sol: 'sol gimbal çerçevesi', gimbal_cercevesi_sag: 'sağ gimbal çerçevesi', enkoder_dugmesi: 'enkoder düğmesi', isik_difuzoru: 'ışık difüzörü',
  _anahtar_hiz: 'HIZ anahtarı', _anahtar_far: 'FAR anahtarı', _anahtar_mod: 'MOD anahtarı', _anahtar_tank: 'TANK anahtarı', _anahtar_guc: 'I/O anahtarı',
  _arm_anahtari: 'OTONOM anahtarı (kapaklı)', _enkoder: 'enkoder (MENÜ)', _stop_butonu: 'STOP butonu', _tft: '2,8" TFT ekran', _led_cubugu: 'WS2812 ışık çubuğu',
  _gimbal_sol: 'sol joystick (gaz)', _gimbal_sag: 'sağ joystick (direksiyon)', _esp32: 'ESP32-S3', _pcf8574_1: 'PCF8574 0x20', _pcf8574_2: 'PCF8574 0x21',
  _sarj_karti: 'TP4056 şarj kartı', _yukseltici: 'MT3608 5 V', _buzzer: 'buzzer', _pil_sol: 'sol 18650', _pil_sag: 'sağ 18650',
  _titresim_sol: 'sol titreşim motoru', _titresim_sag: 'sağ titreşim motoru', _tus_1: 'tuş 1 · sol sinyal', _tus_2: 'tuş 2 · dörtlü', _tus_3: 'tuş 3 · korna', _tus_4: 'tuş 4 · sağ sinyal'};
const adOf = n => AD[n] || n.replace(/^_/, '').replace(/_/g, ' ');

// the model: face at z = 0 looking up, back plate at z = -44, the grips down to -72
const ON = {pos: [130, -400, 470], tgt: [0, -20, -20]}, YAKIN = {pos: [70, -250, 230], tgt: [0, -25, -10]},
  ARKA = {pos: [120, 340, -430], tgt: [0, -20, -30]};
const ADIMLAR = [
  {id: 'yuz', ad: 'Ön yüzün kontrolleri', m: /^(on_kabuk|_anahtar_(hiz|far|mod|tank)|_arm_anahtari|_enkoder|enkoder_dugmesi|_tus_\d|_stop_butonu|stop_koruma)$/, bak: ON,
    is: ['Ön kabuğu yüzü aşağı koy. Toggle\'ları (HIZ, FAR, MOD, TANK) ve kapaklı OTONOM anahtarını arkadan deliklerine geçir, önden kendi somunlarıyla sık.',
      'Enkoderi MENÜ deliğine aynı şekilde tak, düğmeyi D mile bastır.',
      'Dört metal tuşu 16 mm deliklere, somunları içeriden. Soldan sağa: sol sinyal, dörtlü, korna, sağ sinyal.',
      'STOP: koruma halkasını yüze koy, butonu halkanın tabanından geçir. İçerideki somun ikisini birlikte sıkar; halkanın çentikleri yanlara baksın.']},
  {id: 'joystick', ad: 'Joystick\'ler', m: /^(_gimbal_(sol|sag)|gimbal_cercevesi_(sol|sag))$/, bak: YAKIN,
    is: ['Joystick\'i arkadan 41 mm\'lik deliğe sok. Gövdesi yüzün arkasına dayanır.',
      'Önden turuncu çerçeveyi, üstüne joystick\'in kendi baskı halkasını koy. Dört M2,5 vidayla sık (pakette 5 vida var).',
      'Vidalar çerçeveden dolayı 2 mm kısa gelirse 2 mm daha uzun M2,5 kullan.',
      'Sol joystick gaz, sağ joystick direksiyon. Ters dönen eksen kabloda ya da yazılımda çevrilir.']},
  {id: 'ekran', ad: 'Ekran ve ışık çubuğu', m: /^(_tft|isik_difuzoru|_led_cubugu)$/, bak: ARKA,
    is: ['Ekranı camı pencereye değecek şekilde dört ayağa koy, M3 vidalarla bağla.',
      'Difüzörü üst kenardaki yarığa içeriden, flanşı içte kalacak şekilde oturt.',
      'Sekiz WS2812 LED\'i şeride 9,5 mm arayla lehimle, DIN → DOUT zinciri. Şeridi çerçevenin içine, difüzörün arkasına sıcak tutkalla yapıştır.']},
  {id: 'ic', ad: 'Şarj kartı, I/O, titreşim', m: /^(_sarj_karti|_anahtar_guc|_titresim_(sol|sag))$/, bak: ARKA,
    is: ['TP4056 şarj kartını dört ayağa yapıştır; USB-C\'si alt kenardaki USB yarığına baksın.',
      'I/O anahtarını alt kenardaki deliğe, kendi somunuyla.',
      'İki titreşim motorunu lastik kılıflarıyla U yataklara sıcak tutkalla tuttur.']},
  {id: 'kapak', ad: 'Arka kapağın kartları', m: /^(arka_kapak|_esp32|_pcf8574_[12]|_yukseltici|_buzzer)$/, bak: ON, golge: true,
    is: ['**Önce ayarla:** MT3608\'in çıkışını hiçbir şey bağlı değilken 5,0 V\'a getir. Sonra kapaktaki tavasına oturt.',
      'ESP32\'yi kapaktaki yastığa köpük bantla yapıştır. USB-C\'leri üst kenardaki yarığa baksın; kapak kapalıyken programlanır.',
      'İki PCF8574\'ü ESP32\'nin sağına köpük bantla. İkincisinin adres köprüsünü 0x21\'e çevir.',
      'Buzzer\'ı kapaktaki yuvasına; ses delikleri kapakta.']},
  {id: 'tutamak', ad: 'Tutamaklar ve piller', m: /^(tutamak_(sol|sag)|_pil_(sol|sag))$/, bak: ARKA,
    is: ['Tutamakları arka kapağa içeriden üçer M3 × 10 vidayla bağla. **Kapak ön kabuğa kapanmadan** yapılmalı.',
      'Pilleri kapaktaki açıklıktan tutamakların içine sok.',
      '**İki hücre paralel:** aynı model ve aynı şarjda olsun, gerilim farkı 0,05 V\'tan az. Lehim tırnaklı hücre kullan, hücreye doğrudan lehim yapma.']},
  {id: 'kablo', ad: 'Kablolar', bak: ON, golge: true, vurgu: /^_(esp32|pcf8574_[12]|sarj_karti|yukseltici|pil_(sol|sag)|stop_butonu|anahtar_guc)$/,
    is: ['Güç: 18650 × 2 (paralel) → TP4056 → I/O anahtarı → MT3608 → 5 V. 5 V\'tan ESP32\'nin 5V pini, ekran, ışık çubuğu, titreşim ve buzzer.',
      'Anahtarlar ve tuşlar iki PCF8574\'e (I²C: GPIO 15 SDA, 16 SCL). **STOP doğrudan ESP32\'ye**, GPIO 38: güvenlik sinyali araya çip girmeden okunur.',
      'Joystick\'ler 5 kΩ: orta bacak çıkış (GPIO 1, 2, 4, 5), kenar bacaklar 3,3 V ve GND. Ekran SPI, GPIO 7–12. Pil 100 k / 100 k bölücüyle GPIO 6\'ya.',
      'Tam pin planı `docs/kumanda.md`, Elektronik bölümünde.']},
  {id: 'kapat', ad: 'Kapatma', bak: ARKA, vurgu: /^arka_kapak$/,
    is: ['Kabloları sıkıştırmadan kapağı ön kabuğa koy; kenardaki dudak kapaktaki kanala oturur.',
      'Altı M3 × 12 havşa başlı vidayla arkadan, çapraz sırayla sık.',
      'İlk açılış: önce USB-C\'den şarj et, sonra I/O\'yu aç.']},
];
const meshAdim = n => ADIMLAR.findIndex(a => a.m && a.m.test(n));

// the print plates of kumanda/baski/kumanda.3mf
const TABLALAR = [
  {ad: '1 · Tutamaklar', renk: 'turuncu', parcalar: ['tutamak_sol', 'tutamak_sag'], not: 'kubbenin tepesine ağaç destek, yalnız tabladan'},
  {ad: '2 · Küçük parçalar', renk: 'turuncu', parcalar: ['gimbal_cercevesi_sol', 'gimbal_cercevesi_sag', 'stop_koruma', 'enkoder_dugmesi'],
    not: 'önce bunu bas: çerçeveyi joystick\'e koy, delikler tutuyorsa ön kabuk da tutar'},
  {ad: '3 · Işık difüzörü', renk: 'şeffaf ya da beyaz', parcalar: ['isik_difuzoru'], not: '%100 dolgu, geniş yüz tablada'},
  {ad: '4 · Arka kapak', renk: 'siyah', parcalar: ['arka_kapak'], not: 'dış yüz tablada, destek yok'},
  {ad: '5 · Ön kabuk', renk: 'siyah', parcalar: ['on_kabuk'], not: 'yüz tablada, destek yok. Bambu\'nun "havada kalan konsol" uyarısı 4 küçük köprü için: geç.'},
];
const tablaOf = p => TABLALAR.find(t => t.parcalar.includes(p));
const DURUMLAR = [['', 'basılmadı'], ['basiliyor', 'tablada'], ['basildi', 'basıldı'], ['takildi', 'takıldı'], ['tekrar', 'yeniden basılacak']];
const BITTI = new Set(['basildi', 'takildi']);
const durumOf = p => Notlar.al('baski:kumanda.' + p) || '';
const bittiMi = i => !!Notlar.al('montaj:kumanda.' + ADIMLAR[i].id);
const satir = p => (VERI && VERI.kumanda ? VERI.kumanda.baski : []).find(b => b.parca === p);

let simdi = 0, secili = null;
const AKS = 0x7c3aed;
const sahne = aracSahne({
  stage: $('#stage'), tip: $('#tip'), loading: $('#loading'), model: 'files/kumanda-model', renk: renkOf, zemin: false, govdeSec: true,
  bas: ADIMLAR[0].bak, etiket: 'Kumandanın 3D modeli', adi: adOf,
  tikla: u => { if (u && tablaOf(u.n)) sec(u.n); else if (secili) sec(null); return true; }
});
sahne.stil = u => {
  if (secili) return u.n === secili ? {parla: AKS, guc: .45} : {op: .12};
  const a = ADIMLAR[simdi], i = meshAdim(u.n);
  if (i > simdi) return {gizli: true};
  const kabuk = /^(on_kabuk|arka_kapak)$/.test(u.n);                // the shells carry the step: they do not glow with it
  if ((i === simdi && !kabuk) || (a.vurgu && a.vurgu.test(u.n))) return {parla: AKS, guc: kabuk ? .12 : .2};
  if (a.golge) return {op: .12};                                     // what is in front of the parts of this step
  return null;
};

function goster(i, kaydir) {
  simdi = Math.max(0, Math.min(ADIMLAR.length - 1, i));
  const a = ADIMLAR[simdi], b = bittiMi(simdi), ad = 'montaj:kumanda.' + a.id;
  if (secili) sec(null);
  $('#adim').innerHTML = `<span class="sayac">Adım ${simdi + 1} / ${ADIMLAR.length}</span><h3>${esc(a.ad)}</h3>
    <ol>${a.is.map(t => `<li>${md(t)}</li>`).join('')}</ol>
    <div class="toggles mt"><label><input type="checkbox" id="bitti"${b ? ' checked' : ''}> Bu adım bitti${b ? ` <span class="note">(${tarih(Notlar.zaman(ad))})</span>` : ''}</label></div>
    <div class="ileri"><button id="geri"${simdi === 0 ? ' disabled' : ''}>← Önceki</button><button id="sonraki"${simdi === ADIMLAR.length - 1 ? ' disabled' : ''}>Sonraki →</button></div>`;
  $('#geri').onclick = () => goster(simdi - 1);
  $('#sonraki').onclick = () => goster(simdi + 1);
  $('#bitti').onchange = async e => {
    try { await Notlar.koy(ad, e.target.checked); } catch { e.target.checked = !e.target.checked; }
    goster(simdi);
  };
  sahne.bak(a.bak.pos, a.bak.tgt);
  sahne.yenile();
  ozet();
  if (kaydir) $('#uc-boyut').scrollIntoView({behavior: sakin() ? 'auto' : 'smooth'});
  history.replaceState(null, '', '#' + a.id);
}

function sec(p, kaydir) {
  secili = p && secili !== p ? p : null;
  $$('#tablo tr.row').forEach(r => r.classList.toggle('on', r.dataset.parca === secili));
  const b = secili && satir(secili), t = secili && tablaOf(secili), z = secili && Notlar.zaman('baski:kumanda.' + secili);
  $('#secili').innerHTML = b ? `<h3><span class="k">${esc(b.parca)}</span> ${esc(adOf(b.parca))}</h3>
    <dl><dt>Tabla</dt><dd>${esc(t.ad)}</dd><dt>Renk</dt><dd>PLA, ${esc(t.renk)} <span class="note">(sonra ${esc(b.malzeme)})</span></dd>
    <dt>Ölçü</dt><dd>${b.olcu.join(' × ')} mm</dd><dt>Ağırlık</dt><dd>≈ ${b.gram} g</dd><dt>Not</dt><dd>${esc(t.not)}</dd>
    <dt>Montaj</dt><dd>adım ${meshAdim(b.parca) + 1}, ${esc(ADIMLAR[meshAdim(b.parca)].ad)}</dd>
    <dt>Durum</dt><dd>${esc(DURUMLAR.find(d => d[0] === durumOf(b.parca))[1])}${z ? ` · ${tarih(z)}` : ''}</dd></dl>`
    : '<h3>Seçili parça</h3><p class="note">Baskı listesinde bir satıra ya da 3D\'de basılan bir parçaya tıkla.</p>';
  if (kaydir && secili) $('#uc-boyut').scrollIntoView({behavior: sakin() ? 'auto' : 'smooth'});
  sahne.yenile();
}

function ciz() {
  $('#tablo tbody').innerHTML = TABLALAR.map(t => {
    const n = t.parcalar.filter(p => BITTI.has(durumOf(p))).length;
    return `<tr class="grp"><td colspan="5">${esc(t.ad)} <span class="note">${n} / ${t.parcalar.length} · ${esc(t.not)}</span></td></tr>` + t.parcalar.map(p => {
      const b = satir(p) || {olcu: [], gram: 0}, d = durumOf(p);
      return `<tr class="row durum-${d || 'yok'}${p === secili ? ' on' : ''}" tabindex="0" data-parca="${p}">
        <td><span class="code">${esc(p)}</span><br><span class="note">${esc(adOf(p))}</span></td><td><span class="etiket">PLA, ${esc(t.renk)}</span></td>
        <td class="len">${b.olcu.join(' × ')}</td><td class="len">${b.gram} g</td>
        <td><select data-parca="${p}" aria-label="${esc(p)} durumu">${DURUMLAR.map(([v, x]) => `<option value="${v}"${v === d ? ' selected' : ''}>${x}</option>`).join('')}</select></td></tr>`;
    }).join('');
  }).join('');
  $$('#tablo tr.row').forEach(r => tusla(r, () => sec(r.dataset.parca, true)));
  $$('#tablo select').forEach(s => {
    s.onclick = e => e.stopPropagation();
    s.onkeydown = e => e.stopPropagation();
    s.onchange = async () => {
      try { await Notlar.koy('baski:kumanda.' + s.dataset.parca, s.value || null); } catch { /* durum() told */ }
      ciz(); ozet(); if (secili === s.dataset.parca) { secili = null; sec(s.dataset.parca); }
    };
  });
}

function ozet() {
  const hepsi = TABLALAR.flatMap(t => t.parcalar), basildi = hepsi.filter(p => BITTI.has(durumOf(p)));
  const g = l => l.reduce((s, p) => s + ((satir(p) || {}).gram || 0), 0), n = ADIMLAR.filter((_, i) => bittiMi(i)).length;
  $('#ozet').innerHTML = [[`${basildi.length} / ${hepsi.length}`, 'parça basıldı'], [`${g(hepsi.filter(p => !basildi.includes(p)))} g`, 'kalan PLA'],
    [`${n} / ${ADIMLAR.length}`, 'montaj adımı bitti']].map(([a, b]) => `<div><b class="big">${a}</b><span>${b}</span></div>`).join('');
  $('#ilerleme i').style.width = (n / ADIMLAR.length * 100) + '%';
  $('#baskiBar i').style.width = (basildi.length / hepsi.length * 100) + '%';
  $('#adimlar').innerHTML = ADIMLAR.map((a, i) => `<li><button data-i="${i}" class="${bittiMi(i) ? 'bitti' : ''}"${i === simdi ? ' aria-current="step"' : ''}>${i + 1}. ${esc(a.ad)}</button></li>`).join('');
  $$('#adimlar button').forEach(x => x.onclick = () => goster(+x.dataset.i, true));
}

addEventListener('keydown', e => {
  if (e.target.closest('input, textarea, select')) return;
  if (e.key === 'ArrowRight') goster(simdi + 1); else if (e.key === 'ArrowLeft') goster(simdi - 1);
});

(async () => {
  try { await Promise.all([Notlar.yukle(), veriYukle()]); } catch (e) { durum(e.message, true); }
  ciz();
  const ilk = ADIMLAR.findIndex(a => a.id === location.hash.slice(1));
  goster(ilk >= 0 ? ilk : Math.max(0, ADIMLAR.findIndex((_, i) => !bittiMi(i))));
})();
