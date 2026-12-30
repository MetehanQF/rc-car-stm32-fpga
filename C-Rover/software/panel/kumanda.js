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
      'Pilleri kapaktaki açıklıktan tutamakların içine, iki eyerin üstüne oturt. Uçlardaki alçak duraklar boyuna kaymayı önler; tırnaklardaki kabloları durakların üstünden açıklığa çıkar.',
      '**İki hücre paralel:** aynı model ve aynı şarjda olsun, gerilim farkı 0,05 V\'tan az. Lehim tırnaklı hücre kullan, hücreye doğrudan lehim yapma.']},
  {id: 'kablo', ad: 'Kablolar', bak: ON, golge: true, bag: true, vurgu: /^_(esp32|pcf8574_[12]|sarj_karti|yukseltici|pil_(sol|sag)|stop_butonu|anahtar_guc)$/,
    is: ['Kablo kablo liste ve şema aşağıda, **Bağlantı** bölümünde: KM01–KM27. Kabloya tıklayınca iki ucu 3D\'de parlar.',
      'Önce dağıtım kartını hazırla: 5 V ve GND barası, pil ölçümü için 100 k / 100 k bölücü, titreşim motorları için iki AO3400, buzzer için bir NPN.',
      'Sıra: güç zinciri (KM01–KM06), MT3608\'in çıkışında 5,0 V\'u ölç, ESP32\'nin beslemesi (KM07), sonra geri kalanlar.',
      '**STOP doğrudan ESP32\'ye** (KM17), araya PCF8574 girmez.']},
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
  if (bag) { const w = bag.type === 'k' ? KBY[bag.id] : null; return meshlerOf(w ? kutuUclari(w) : [bag.id]).includes(u.n) ? {parla: AKS, guc: .45} : {op: .1}; }
  if (secili) return u.n === secili ? {parla: AKS, guc: .45} : {op: .12};
  const a = ADIMLAR[simdi], i = meshAdim(u.n);
  if (i > simdi) return {gizli: true};
  const kabuk = /^(on_kabuk|arka_kapak)$/.test(u.n);                // the shells carry the step: they do not glow with it
  if ((i === simdi && !kabuk) || (a.vurgu && a.vurgu.test(u.n))) return {parla: AKS, guc: kabuk ? .12 : .2};
  if (a.golge) return {op: .12};                                     // what is in front of the parts of this step
  return null;
};

/* ------------------------------------------------------------------ wiring: what goes where, with which wire
   From firmware/controller/controller/controller.ino (pins) and input.h (switch bits). The values on the
   distribution board (resistors, diodes, transistors) are this page's suggestion: docs/kumanda.md names only the parts. */
const KUTU = {     // id: [x, y, w, h, title, sub, meshes]
  PIL: [30, 44, 160, 60, 'Piller · 2 × 18650', 'tutamaklarda, paralel', ['_pil_sol', '_pil_sag']],
  TP: [240, 44, 150, 60, 'TP4056', 'USB-C şarj, korumalı', ['_sarj_karti']],
  IO: [440, 44, 120, 60, 'I/O anahtarı', 'alt kenar', ['_anahtar_guc']],
  MT: [610, 44, 150, 60, 'MT3608', '→ 5,0 V', ['_yukseltici']],
  DK: [960, 44, 200, 556, 'Dağıtım kartı', 'küçük pertinaks', []],
  ESP: [500, 150, 180, 450, 'ESP32-S3', 'N16R8 DevKitC-1', ['_esp32']],
  JSL: [150, 186, 180, 76, 'Sol joystick', 'gaz · X, Y', ['_gimbal_sol']],
  JSR: [150, 282, 180, 52, 'Sağ joystick', 'direksiyon · X, Y', ['_gimbal_sag']],
  TFT: [150, 354, 180, 148, '2,8" TFT', 'MSP2807, ILI9341', ['_tft']],
  PCF: [760, 186, 170, 52, 'PCF8574 × 2', '0x20, 0x21 · aşağıda', ['_pcf8574_1', '_pcf8574_2']],
  ENK: [760, 258, 170, 76, 'Enkoder', 'MENÜ düğmesi', ['_enkoder']],
  STOP: [760, 354, 170, 28, 'STOP butonu', '', ['_stop_butonu']],
  LED: [760, 402, 170, 28, 'Işık çubuğu', '', ['_led_cubugu']],
  TIT: [960, 630, 95, 44, 'Titreşim', 'sol, sağ', ['_titresim_sol', '_titresim_sag']],
  BUZ: [1065, 630, 95, 44, 'Buzzer', 'pasif', ['_buzzer']],
  PCF1: [40, 750, 170, 240, 'PCF8574 0x20', 'anahtarlar', ['_pcf8574_1']],
  HIZ: [350, 756, 190, 58, 'HIZ', 'ON-OFF-ON', ['_anahtar_hiz']],
  FAR: [350, 818, 190, 24, 'FAR', '', ['_anahtar_far']],
  MOD: [350, 846, 190, 58, 'MOD', 'ON-OFF-ON', ['_anahtar_mod']],
  TANK: [350, 908, 190, 24, 'TANK', '', ['_anahtar_tank']],
  OTO: [350, 938, 190, 24, 'OTONOM (kapaklı)', '', ['_arm_anahtari']],
  PCF2: [620, 750, 170, 130, 'PCF8574 0x21', 'tuşlar', ['_pcf8574_2']],
  T1: [930, 758, 230, 24, 'Tuş 1 · sol sinyal', '', ['_tus_1']],
  T2: [930, 788, 230, 24, 'Tuş 2 · dörtlü flaşör', '', ['_tus_2']],
  T3: [930, 818, 230, 24, 'Tuş 3 · korna', '', ['_tus_3']],
  T4: [930, 848, 230, 24, 'Tuş 4 · sağ sinyal', '', ['_tus_4']],
};
const SOL = ['3V3', '1', '2', '', '4', '5', '', '7', '8', '9', '10', '11', '12'];                 // ESP32 pins, left and right side
const SAG = ['15 SDA', '16 SCL', '', '17', '18', '21', '', '38', '', '42', '', '6', '39', '40', '41', '5V', 'GND'];
const sira = i => 200 + 24 * i, pin = (yan, p) => sira(yan.indexOf(p));
const R3 = i => 770 + 30 * i;                                           // PCF8574 rows
const KAT = {pil: ['Pil', '--c12'], v5: ['5 V', '--c5'], v33: ['3,3 V', '--cuart'], analog: ['Analog', '--cmot'], i2c: ['I²C', '--cpwm'],
  spi: ['Ekran (SPI)', '--csen'], giris: ['Anahtar ve tuş', '--cdat'], stop: ['STOP', '--cen'], cikis: ['Çıkış', '--cen']};
const ARTI = '--c12', EKSI = '--cgnd';
const yatay = (x1, x2, y) => [[x1, y], [x2, y]];
// k, category, from, to, [from box, to box], wire, note, lines: [points, colour or 'cift' for a + / − pair]
const KABLOLAR = [
  ['KM01', 'pil', 'sol 18650: + ve −', 'TP4056: B+ ve B−', ['PIL', 'TP'], '22 AWG silikon, kırmızı + siyah', 'Hücrenin tırnağına lehim; kapaktaki açıklıktan içeri.', [[yatay(190, 240, 62), 'cift']]],
  ['KM02', 'pil', 'sağ 18650: + ve −', 'TP4056: B+ ve B−', ['PIL', 'TP'], '22 AWG silikon, kırmızı + siyah', '**İki hücre burada paralel olur.** Aynı model, aynı şarj; gerilim farkı 0,05 V\'tan az olmadan birleştirme.', [[yatay(190, 240, 86), 'cift']]],
  ['KM03', 'pil', 'TP4056: OUT+', 'I/O anahtarı: orta bacak', ['TP', 'IO'], '22 AWG kırmızı', '', [[yatay(390, 440, 74), ARTI]]],
  ['KM04', 'pil', 'I/O anahtarı: uç bacak', 'MT3608: VIN+', ['IO', 'MT'], '22 AWG kırmızı', 'Anahtarın öbür ucu boş kalır.', [[yatay(560, 610, 74), ARTI]]],
  ['KM05', 'pil', 'TP4056: OUT−', 'MT3608: VIN−', ['TP', 'MT'], '22 AWG siyah', '', [[[[315, 104], [315, 120], [640, 120], [640, 104]], EKSI]]],
  ['KM06', 'v5', 'MT3608: VOUT+ ve VOUT−', 'dağıtım kartı: 5 V ve GND barası', ['MT', 'DK'], '22 AWG kırmızı + siyah', '**Önce ayarla:** hiçbir şey bağlı değilken MT3608\'in çıkışını 5,0 V\'a getir, sonra bağla.', [[yatay(760, 960, 64), 'cift']]],
  ['KM07', 'v5', 'dağıtım kartı: 5 V, GND', 'ESP32: 5V ve GND pini', ['DK', 'ESP'], '24 AWG, ESP32 tarafı Dupont dişi', '', [[yatay(680, 960, pin(SAG, '5V')), '--c5'], [yatay(680, 960, pin(SAG, 'GND')), EKSI]]],
  ['KM08', 'v5', 'dağıtım kartı: 5 V, GND', 'TFT: VCC ve GND', ['DK', 'TFT'], '26 AWG, ekran tarafı Dupont dişi', 'Ekranın kartındaki regülatör 3,3 V\'u kendisi yapar.', [[[[975, 600], [975, 616], [245, 616], [245, 502]], 'cift']]],
  ['KM09', 'v5', 'dağıtım kartı: 5 V, GND', 'ışık çubuğu: 5V ve GND', ['DK', 'LED'], '24 AWG', 'Şeridin girişine 100 µF kondansatör (önerilen).', [[yatay(930, 960, 416), 'cift']]],
  ['KM10', 'analog', 'MT3608: VIN+ (anahtardan sonra)', 'ESP32: GPIO 6 (pil ölçümü)', ['MT', 'ESP'], '28 AWG', 'Dağıtım kartındaki 100 k / 100 k bölücüden geçer. Anahtardan sonra olduğu için kapalıyken pili boşaltmaz; yazılım okunanı 2 ile çarpar.',
    [[[[685, 104], [685, 132], [960, 132]], ARTI], [yatay(680, 960, pin(SAG, '6')), '--cmot']]],
  ['KM11', 'v33', 'ESP32: 3V3 ve GND', 'iki joystick: potansiyometrelerin kenar bacakları', ['ESP', 'JSL'], '28 AWG', 'Her joystick\'te iki potansiyometre var (X, Y); her birinin bir kenarı 3,3 V, öbürü GND.',
    [[yatay(330, 500, pin(SOL, '3V3')), '--cuart'], [[[150, 240], [130, 240], [130, 300], [150, 300]], '--cuart']]],
  ['KM12', 'analog', 'sol joystick: X ve Y orta bacak', 'ESP32: GPIO 1 (X), GPIO 2 (Y)', ['JSL', 'ESP'], '28 AWG', 'Ters dönen ekseni kenar bacakları değiştirerek ya da yazılımda çevir.', [[yatay(330, 500, pin(SOL, '1')), '--cmot'], [yatay(330, 500, pin(SOL, '2')), '--cmot']]],
  ['KM13', 'analog', 'sağ joystick: X ve Y orta bacak', 'ESP32: GPIO 4 (X), GPIO 5 (Y)', ['JSR', 'ESP'], '28 AWG', '', [[yatay(330, 500, pin(SOL, '4')), '--cmot'], [yatay(330, 500, pin(SOL, '5')), '--cmot']]],
  ['KM14', 'spi', 'TFT: LED, RESET, DC, CS, SDI, SCK', 'ESP32: GPIO 7, 8, 9, 10, 11, 12', ['TFT', 'ESP'], '6 damar 28 AWG, Dupont dişi', 'LED → 7 (arka ışık), RESET → 8, DC → 9, CS → 10, SDI (MOSI) → 11, SCK → 12. SDO ve dokunmatik T_* pinleri boş kalır.',
    ['7', '8', '9', '10', '11', '12'].map(p => [yatay(330, 500, pin(SOL, p)), '--csen'])],
  ['KM15', 'i2c', 'ESP32: 3V3, GND, GPIO 15 (SDA), GPIO 16 (SCL)', 'PCF8574 0x20, oradan 0x21', ['ESP', 'PCF'], '4 damar 28 AWG, Dupont dişi', 'İki modül aynı hatta zincir. Modüllerin kendi pull-up dirençleri yeter. **İkincisinin adres köprüsünü 0x21\'e çevir.**',
    [[yatay(680, 760, pin(SAG, '15 SDA')), '--cpwm'], [yatay(680, 760, pin(SAG, '16 SCL')), '--cpwm']]],
  ['KM16', 'giris', 'ENK: A, B, orta (C); buton iki bacak', 'ESP32: GPIO 17 (A), 18 (B), 21 (buton); C ve butonun öbür bacağı GND', ['ENK', 'ESP'], '28 AWG', 'Dahili pull-up; harici direnç yok. Ters dönüyorsa A ile B\'yi değiştir.',
    ['17', '18', '21'].map(p => [yatay(680, 760, pin(SAG, p)), '--cdat'])],
  ['KM17', 'stop', 'STOP butonu: iki bacak', 'ESP32: GPIO 38 ve GND', ['STOP', 'ESP'], '24 AWG', 'Araya PCF8574 girmez: güvenlik sinyali doğrudan okunur. Basınca kapanan (NO) buton varsayılan; NC takarsan config.h\'de STOP_OPENS_WHEN_PRESSED 1 yap, o zaman kopan tel de STOP sayılır.',
    [[yatay(680, 760, pin(SAG, '38')), '--cen']]],
  ['KM18', 'cikis', 'ESP32: GPIO 42', 'ışık çubuğu: DIN', ['ESP', 'LED'], '28 AWG', '330 Ω seri direnç, şeridin girişine yakın (önerilen). LED\'ler şeritte DIN → DOUT zinciri.', [[yatay(680, 760, pin(SAG, '42')), '--cen']]],
  ['KM19', 'cikis', 'ESP32: GPIO 39', 'dağıtım kartı → sol titreşim motoru', ['ESP', 'TIT'], '28 AWG; motora 26 AWG', 'Kartta AO3400: kapıya 100 Ω, kapıdan GND\'ye 100 kΩ. Motorun + ucu 5 V\'a, − ucu AO3400\'ün drain\'ine; motorun uçlarına ters 1N5819.',
    [[yatay(680, 960, pin(SAG, '39')), '--cen'], [[[985, 600], [985, 630]], '--cen']]],
  ['KM20', 'cikis', 'ESP32: GPIO 40', 'dağıtım kartı → sağ titreşim motoru', ['ESP', 'TIT'], '28 AWG; motora 26 AWG', 'Soldakinin aynısı, ikinci AO3400 ile.', [[yatay(680, 960, pin(SAG, '40')), '--cen'], [[[1030, 600], [1030, 630]], '--cen']]],
  ['KM21', 'cikis', 'ESP32: GPIO 41', 'dağıtım kartı → buzzer', ['ESP', 'BUZ'], '28 AWG', 'Kartta NPN (S8050 ya da 2N2222), bazda 1 kΩ. Buzzer + → 5 V, − → kollektör, emitör GND.', [[yatay(680, 960, pin(SAG, '41')), '--cen'], [[[1112, 600], [1112, 630]], '--cen']]],
  ['KM22', 'giris', 'HIZ: iki uç bacak, orta', '0x20: P0, P1; orta GND', ['HIZ', 'PCF1'], '28 AWG', 'P0 kapalı = yavaş, P1 kapalı = hızlı, ortada orta.', [[yatay(210, 350, R3(0)), '--cdat'], [yatay(210, 350, R3(1)), '--cdat']]],
  ['KM23', 'giris', 'FAR', '0x20: P2; öbür bacak GND', ['FAR', 'PCF1'], '28 AWG', 'Kapalı = farlar açık.', [[yatay(210, 350, R3(2)), '--cdat']]],
  ['KM24', 'giris', 'MOD: iki uç bacak, orta', '0x20: P3, P4; orta GND', ['MOD', 'PCF1'], '28 AWG', 'P3 kapalı = MANUEL, P4 kapalı = OTONOM, ortada YARDIMLI.', [[yatay(210, 350, R3(3)), '--cdat'], [yatay(210, 350, R3(4)), '--cdat']]],
  ['KM25', 'giris', 'TANK', '0x20: P5; öbür bacak GND', ['TANK', 'PCF1'], '28 AWG', 'Kapalı = tank karışımı (iki çubuk iki taraf).', [[yatay(210, 350, R3(5)), '--cdat']]],
  ['KM26', 'giris', 'OTONOM (kapaklı anahtar)', '0x20: P6; öbür bacak GND', ['OTO', 'PCF1'], '28 AWG', 'P7 boş.', [[yatay(210, 350, R3(6)), '--cdat']]],
  ['KM27', 'giris', 'dört metal tuş', '0x21: P0, P1, P2, P3; öbür bacaklar ortak GND', ['T1', 'PCF2'], '28 AWG', 'Soldan sağa: sol sinyal (P0), dörtlü (P1), korna (P2), sağ sinyal (P3).',
    [0, 1, 2, 3].map(i => [yatay(790, 930, R3(i)), '--cdat'])],
].map(([k, cat, ft, tt, uc, mat, not, cizgi]) => ({k, cat, ft, tt, uc, mat, not, cizgi}));
const KBY = Object.fromEntries(KABLOLAR.map(w => [w.k, w]));
const kutuUclari = w => w.k === 'KM27' ? ['T1', 'T2', 'T3', 'T4', 'PCF2'] : w.k === 'KM11' ? ['ESP', 'JSL', 'JSR'] : w.uc;
const meshlerOf = ids => ids.flatMap(id => KUTU[id][6]);
let bag = null;                                     // {type: 'k' | 'b', id}: the wire or box picked on the schematic

function semaKumanda() {
  const svg = $('#schem'), d = pts => 'M' + pts.map(p => p.join(' ')).join('L');
  const kaydir = (pts, s) => pts.map(([x, y], i) => { const a = pts[Math.min(i + 1, pts.length - 1)], b = pts[Math.max(i - 1, 0)];
    const yat = Math.abs((a[1] - b[1])) < Math.abs((a[0] - b[0])); return yat ? [x, y + s] : [x + s, y]; });
  let h = '';
  h += `<rect class="zone" x="14" y="14" width="1166" height="110" rx="8"/><text class="zl" x="26" y="32">GÜÇ</text>`;
  h += `<rect class="zone" x="14" y="136" width="1166" height="552" rx="8"/><text class="zl" x="26" y="154">KARTLAR VE ÖN YÜZ</text>`;
  h += `<rect class="zone" x="14" y="700" width="1166" height="300" rx="8"/><text class="zl" x="26" y="718">ANAHTAR KARTLARI · her anahtarın ve tuşun öbür bacağı GND (ortak tel)</text>`;
  for (const w of KABLOLAR) {
    let g = `<g class="w" data-k="${w.k}" tabindex="0" role="button" aria-label="${w.k}: ${esc(w.ft)} → ${esc(w.tt)}">`;
    for (const [pts, renk] of w.cizgi) {
      g += `<path class="hit" d="${d(pts)}"/>`;
      if (renk === 'cift') g += `<path d="${d(kaydir(pts, -2.6))}" stroke="var(${w.cat === 'pil' ? ARTI : '--c5'})" stroke-width="2.2" fill="none"/><path d="${d(kaydir(pts, 2.6))}" stroke="var(${EKSI})" stroke-width="2.2" fill="none"/>`;
      else g += `<path d="${d(pts)}" stroke="var(${renk})" stroke-width="2" fill="none"/>`;
    }
    const pts = w.cizgi[0][0], i = pts.slice(1).reduce((best, p, j) => Math.hypot(p[0] - pts[j][0], p[1] - pts[j][1]) > Math.hypot(pts[best + 1][0] - pts[best][0], pts[best + 1][1] - pts[best][1]) ? j : best, 0);
    const lx = (pts[i][0] + pts[i + 1][0]) / 2, ly = (pts[i][1] + pts[i + 1][1]) / 2;
    g += `<text class="kl" x="${lx}" y="${ly - 5}" text-anchor="middle">${w.k}</text></g>`;
    h += g;
  }
  for (const [id, [x, y, w, hh, t, s]] of Object.entries(KUTU)) {
    const tek = hh <= 28 || !s;
    h += `<g class="b" data-b="${id}" tabindex="0" role="button" aria-label="${esc(t)}"><rect class="blk" x="${x}" y="${y}" width="${w}" height="${hh}" rx="5"/>` +
      (id === 'ESP' ? `<text class="bt" x="${x + w / 2}" y="${y + 20}" text-anchor="middle">${t}</text><text class="bs" x="${x + w / 2}" y="${y + 36}" text-anchor="middle">${s}</text>`
        : tek ? `<text class="bt" x="${x + 10}" y="${y + hh / 2 + 5}">${esc(t)}</text>`
        : `<text class="bt" x="${x + 10}" y="${y + 20}">${esc(t)}</text><text class="bs" x="${x + 10}" y="${y + 36}">${esc(s)}</text>`) + '</g>';
  }
  SOL.forEach((p, i) => { if (p) h += `<text class="pn" x="508" y="${sira(i) + 4}">${p}</text>`; });
  SAG.forEach((p, i) => { if (p) h += `<text class="pn" x="672" y="${sira(i) + 4}" text-anchor="end">${p}</text>`; });
  for (let i = 0; i < 8; i++) h += `<text class="pn" x="202" y="${R3(i) + 4}" text-anchor="end">P${i}</text>`;
  for (let i = 0; i < 4; i++) h += `<text class="pn" x="782" y="${R3(i) + 4}" text-anchor="end">P${i}</text>`;
  [['dağıtım kartında:', 488], ['5 V ve GND barası', 506], ['100 k / 100 k bölücü', 524], ['2 × AO3400 + diyot', 542], ['NPN, buzzer için', 560]]
    .forEach(([t, y], i) => h += `<text class="${i ? 'bs' : 'pn'}" x="972" y="${y - 300}">${t}</text>`);
  svg.innerHTML = h;
  $$('#schem g.w').forEach(g => tusla(g, () => bagSec('k', g.dataset.k)));
  $$('#schem g.b').forEach(g => tusla(g, () => bagSec('b', g.dataset.b)));
}

function kabloTablosu() {
  $('#ktablo tbody').innerHTML = Object.entries(KAT).map(([c, [ad, v]]) => {
    const ic = KABLOLAR.filter(w => w.cat === c);
    return ic.length ? `<tr class="grp"><td colspan="5"><span class="sw" data-c="${v}"></span>${esc(ad)}</td></tr>` + ic.map(w =>
      `<tr class="row" tabindex="0" data-k="${w.k}"><td class="code">${w.k}</td><td>${esc(w.ft)}</td><td>${esc(w.tt)}</td><td>${esc(w.mat)}</td><td>${md(w.not)}</td></tr>`).join('') : '';
  }).join('');
  paint($('#ktablo'));
  $$('#ktablo tr.row').forEach(r => tusla(r, () => bagSec('k', r.dataset.k)));
}

function bagSec(type, id) {
  bag = type && !(bag && bag.type === type && bag.id === id) ? {type, id} : null;
  if (bag && secili) { secili = null; $$('#tablo tr.row').forEach(r => r.classList.remove('on')); }
  const w = bag && bag.type === 'k' ? KBY[bag.id] : null;
  const kablolar = !bag ? [] : w ? [w.k] : KABLOLAR.filter(x => kutuUclari(x).includes(bag.id)).map(x => x.k);
  $('#schem').classList.toggle('has-sel', !!bag);
  $$('#schem g.w').forEach(g => g.classList.toggle('on', kablolar.includes(g.dataset.k)));
  $$('#schem g.b').forEach(g => g.classList.toggle('on', !!bag && (bag.type === 'b' ? g.dataset.b === bag.id : kutuUclari(w).includes(g.dataset.b))));
  $$('#ktablo tr.row').forEach(r => r.classList.toggle('on', kablolar.includes(r.dataset.k)));
  const b = bag && bag.type === 'b' ? KUTU[bag.id] : null;
  $('#schemInfo').innerHTML = w ? `<b>${w.k}</b> · ${esc(w.ft)} → ${esc(w.tt)} · <span class="note">${esc(w.mat)}</span>${w.not ? ' · ' + md(w.not) : ''}`
    : b ? `<b>${esc(b[4])}</b>${b[5] ? ' · ' + esc(b[5]) : ''} · kabloları: ${kablolar.join(', ') || 'yok'}${b[6].length ? '' : ' · 3D modelde yok'}`
    : 'Bir kabloya ya da kutuya tıkla; uçları 3D\'de de parlar.';
  sahne.yenile();
}

function goster(i, kaydir) {
  simdi = Math.max(0, Math.min(ADIMLAR.length - 1, i));
  const a = ADIMLAR[simdi], b = bittiMi(simdi), ad = 'montaj:kumanda.' + a.id;
  if (secili) sec(null);
  if (bag) bagSec(null);
  $('#adim').innerHTML = `<span class="sayac">Adım ${simdi + 1} / ${ADIMLAR.length}</span><h3>${esc(a.ad)}</h3>
    <ol>${a.is.map(t => `<li>${md(t)}</li>`).join('')}</ol>
    ${a.bag ? '<p><a class="button" href="#baglanti">Bağlantı şemasına git</a></p>' : ''}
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
  if (secili && bag) bagSec(null);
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
  semaKumanda(); kabloTablosu(); ciz();
  const ilk = ADIMLAR.findIndex(a => a.id === location.hash.slice(1));
  goster(ilk >= 0 ? ilk : Math.max(0, ADIMLAR.findIndex((_, i) => !bittiMi(i))));
})();
