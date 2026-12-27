'use strict';
/* Montaj: the car built up step by step in 3D. Each printed part (by its mesh name), board (by its code) and wire belongs
   to the first step that names it; a step shows what came before as it is, its own parts glowing, nothing after it. */
serit('montaj');

const UST = {pos: [0.1, 0, 700], tgt: [0, 0, 40]}, GENEL = {pos: [480, 400, 380], tgt: [0, 0, 80]}, ON = {pos: [470, 170, 170], tgt: [150, 0, 60]},
  KABIN = {pos: [300, 260, 420], tgt: [10, 0, 150]}, TEKER = {pos: [230, 520, 190], tgt: [0, 0, 60]};
const ADIMLAR = [
  {id: 'govde', ad: 'Gövde', m: /^govde_(on|arka)$/, vida: ['Gövde birleşimi'], bak: GENEL,
    is: ['Ön ve arka gövdeyi bindirme plakasından birleştir. Vidalar plakaya diş açar.', 'Çapraz sırayla, plastiği ezmeden sık.']},
  {id: 'motor', ad: 'Motorlar', p: ['M1', 'M2', 'M3', 'M4'], vida: ['Motorlar'], bak: UST, golge: /^govde_/,
    is: ['Dört motoru yuvalarına, her biri altı vidayla redüktörün dişli deliklerinden.', 'Her motorun uçlarına 100 nF kondansatörü şimdi lehimle; gövdenin içinde lehim zor.']},
  {id: 'surucu', ad: 'Regülatörler ve sürücüler', m: /^tabla_/, p: ['U1', 'U2', 'U3', 'U4'], vida: ['Regülatör tablaları', 'BTS7960'], bak: UST, golge: /^govde_/,
    is: ['**Önce ayarla:** hiçbir şey bağlı değilken LM2596 (U1) çıkışını 5,0 V\'a, XL4016 (U2) çıkışını 5,1 V\'a getir.', 'Regülatörleri tablalarına, tablaları gövdeye. Vidalar ayaklara diş açar.', 'BTS7960\'ları sol (U3) ve sağ (U4) yerlerine.']},
  {id: 'guc', ad: 'Batarya ve güç zinciri', m: /^alt_kapak$/, p: ['BT1', 'J1', 'F1', 'S1', 'DP'], k: ['K01', 'K02', 'K03', 'K04', 'K05', 'K06', 'K07', 'K08', 'K25'], vida: ['Alt kapak'], bak: UST, golge: /^(govde_|alt_kapak)/,
    is: ['J1 → F1 → S1 → DP (K01–K04), sonra DP\'den U1, U2, U3, U4\'e dört çift (K05–K08). Hepsi 16 AWG.', 'Sigortayı tak, anahtar kapalıyken bataryayı bağla. Anahtarı açınca DP\'de 11–12,6 V, sonra U1 ve U2\'nin girişinde aynısını ölç.', 'Alt kapağı kapat.']},
  {id: 'motor-kablo', ad: 'Motor kabloları', k: ['K10', 'K11', 'K12', 'K13'], bak: UST, golge: /^(govde_|alt_kapak)/,
    is: ['Sürücülerin M+ / M− çıkışından motorlara, tabandaki güç kanalından.', '**Sağ motorlar ters bağlı:** iki tarafta da RPWM ileri; sağdakiler aynaya baktığı için uçları ters takılır.']},
  {id: 'lojik', ad: 'Lojik kart', p: ['LK1'], k: ['K14', 'K15', 'K16', 'K21'], bak: UST, golge: /^(govde_|alt_kapak)/,
    is: ['LK1\'i köpük bantla yerine yapıştır.', 'K14: U1 çıkışından LK1\'e. LK1\'in 5V sırasında 5,0 V ölç.', 'K15, K16: sürücülerin VCC ve GND\'si. K21: iki sürücünün R_EN + L_EN köprüsüne EN.']},
  {id: 'tampon', ad: 'Tamponlar, çamurluklar, sensörler', m: /^(tampon_|camurluk_|cizgi_sensoru_tutucu|zemin_kolu_|_lamba)/, p: ['T1', 'T2', 'T3', 'T4', 'T5', 'QTR', 'Z1', 'Z2'],
    vida: ['VL53L1X, QTR-8RC, kamera', 'Çizgi sensörü tutucusu', 'Zemin sensörü kolları', 'Tampon (her biri)', 'Çamurluk'], bak: ON, golge: /^govde_/,
    is: ['Beş VL53L1X\'i ön tampona, QTR-8RC\'yi tutucusuna; ikisi de M2 × 6, plastiğe diş açar.', 'FC-51\'leri zemin kollarına, kolları tamponun içine.', 'Tamponları tak: dış vidalar M3 × 20, iç vidalar M3 × 30. **Dış vidalar 25 mm\'den uzun olmasın**, motor yuvasına değer.', 'Çamurluklar, somunları gövdenin içinde.']},
  {id: 'sensor-kart', ad: 'Sensör kartı', p: ['SK1'], k: ['K31', 'K33', 'K34', 'K35'], bak: ON, golge: /^(govde_|tampon_on)/,
    is: ['SK1\'i ön duvarın içine yapıştır.', 'K33: beş ToF\'a, ön duvardaki 10 × 36 delikten. K34: QTR\'ye. K35: iki FC-51\'e, kolun üstünden kablo bağıyla.', 'K31: LK1\'den SK1\'e 5 V ve GND.']},
  {id: 'kapak', ad: 'Kapak, yuvalar, acil stop', m: /^(kapak_|yuva_|esp32_kapagi|imu_tutucu|direnc_tutucu)/, p: ['S2'], k: ['K19'],
    vida: ['STM32 yuvası', 'Pi 5 yuvası', 'ESP32 yuvası', 'IMU tutucusu', '10 kΩ kartı ve tutucusu', 'Kapak → gövde'], bak: GENEL,
    is: ['Yuvaları ve tutucuları kapağa; somunlar kapağın altında.', 'Acil stopu kapağa tak, JST\'sini K19\'a bağla. Mantar çekiliyken LK1\'in EN sırasında 5 V, basılıyken 0 V.', 'Kapağı gövdeye. Kapaktan geçecek kablolara kapağı yana yatırabilecek kadar pay bırak (15 cm).']},
  {id: 'kartlar', ad: 'Kartlar ve kabin kabloları', p: ['A1', 'A2', 'A3', 'RB', 'IMU'], k: ['K17', 'K18', 'K22', 'K23', 'K24', 'K26', 'K27', 'K32', 'K36', 'K37', 'K09'], vida: ['ESP32 kapağı'], bak: KABIN,
    is: ['STM32, Pi 5, ESP32, IMU ve 10 kΩ kartını yuvalarına.', 'K17, K18: STM32 ve ESP32\'nin beslemesi. İkisi de yanmalı.', 'K22–K24: EN ve PWM, 10 kΩ kartının üstünden. Açılışta RPWM ve LPWM\'de 0 V olmalı.', 'K26: ESP32, K27: Pi UART, K36: IMU, K32: sensör şeridi H2\'den.', 'Pi 5: XL4016 çıkışında 5,1 V\'u bir kez daha ölç, sonra USB-C\'yi (K09) tak.']},
  {id: 'kabin', ad: 'Kabin ve camlar', m: /^(kabin|cam_)/, vida: ['Kabin tırnakları'], bak: KABIN,
    is: ['Kabini kapağın altındaki çıkıntılara vidala.', 'Camları yerlerine oturt.']},
  {id: 'tavan', ad: 'Tavan: kamera ve LiDAR', m: /^(tavan_rafi|lidar_diregi|kamera_tabani|kamera_plakasi)$/, p: ['CAM', 'LID', 'LA'], k: ['K28', 'K29', 'K30'],
    vida: ['Tavan rafı', 'LiDAR direği flanşı', 'LiDAR', 'Kamera tabanı', 'Kamera ekseni'], bak: KABIN,
    is: ['Tavan rafını ve LiDAR direğini kabinin içinden yukarı vidala.', 'LiDAR\'ı direğe: M2.5 × 10, en çok 4 mm içeri.', 'Kamerayı plakasına, plakayı tabanına; eksen M3 × 40 ve fiberli somun.', 'K28, K29: LiDAR → adaptör → Pi. K30: kamera şeridi tavandaki yarıktan Pi\'nin CAM1\'ine.']},
  {id: 'teker', ad: 'Tekerlekler', m: /^(_gobek_|jant_|lastik_|kilit_halkasi_)/, vida: ['Jant → PL-1999', 'Kilit halkası'], bak: TEKER,
    is: ['PL-1999 göbeğini motor miline tak.', 'TPU lastiği janta geçir, kilit halkasıyla sıkıştır. Vidalar janta diş açar.', 'Jantı göbeğe: vidalar janttaki Ø3,4 deliklerden geçer, göbeğin dişlerine girer.', 'Tekerlekler havadayken dene: ileri komutunda dördü de ileri dönmeli.']},
];

// which step each part, wire and mesh belongs to
const adimOf = {p: {}, k: {}};
ADIMLAR.forEach((a, i) => { for (const id of a.p || []) adimOf.p[id] ??= i; for (const k of a.k || []) adimOf.k[k] ??= i; });
const meshAdim = n => { const i = ADIMLAR.findIndex(a => a.m && a.m.test(n)); return i < 0 ? -1 : i; };
const missing = [...PARTS.filter(p => adimOf.p[p.id] === undefined).map(p => p.id), ...W.filter(w => adimOf.k[w.k] === undefined).map(w => w.k)];
if (missing.length) console.warn('montaj: adımı olmayan', missing);

let simdi = 0;
const bittiMi = i => !!Notlar.al('montaj:' + ADIMLAR[i].id);
const AKS = 0x7c3aed;

const sahne = aracSahne({
  stage: $('#stage'), labels: $('#labels'), tip: $('#tip'), loading: $('#loading'), bas: ADIMLAR[0].bak,
  etiket: 'Montaj adımındaki araç, 3D', etiketler: id => adimOf.p[id] === simdi,
  modlar: {govde: 0, kapak: 0, kabin: 0, tampon: 0, teker: 0, yuva: 0, ust: 0},
  adi: n => n.replace(/^_/, '').replace(/_/g, ' ')
});
sahne.stil = u => {
  const i = u.kind === 'w' ? adimOf.k[u.k] : u.p ? adimOf.p[u.p] : meshAdim(u.n);
  if (i === undefined || i < 0) return null;
  if (i > simdi) return {gizli: true};
  if (i === simdi) return sel ? null : {parla: AKS, guc: u.kind === 'w' ? .12 : .2};
  const a = ADIMLAR[simdi];
  if (u.kind === 'g' && a.golge && a.golge.test(u.n)) return {op: .18};
  return sel ? null : u.kind === 'w' ? {op: .5} : null;
};

const vidaTablosu = yerler => {
  const rows = (VERI ? VERI.vidalar.satirlar : []).filter(v => yerler.includes(v.yer));
  return rows.length ? `<table><thead><tr><th>Yer</th><th>Vida</th><th>Adet</th></tr></thead><tbody>${rows.map(v => `<tr><td>${esc(v.yer)}</td><td class="code">${esc(v.vida)}</td><td>${esc(v.adet)}</td></tr>`).join('')}</tbody></table>
    <p class="note">${esc(rows.map(v => v.yer + ': ' + v.karsi).join(' · '))}</p>` : '';
};
function goster(i, kaydir) {
  simdi = Math.max(0, Math.min(ADIMLAR.length - 1, i));
  const a = ADIMLAR[simdi], b = bittiMi(simdi);
  if (sel) select(null);
  $('#adim').innerHTML = `<span class="sayac">Adım ${simdi + 1} / ${ADIMLAR.length}</span><h3>${esc(a.ad)}</h3>
    <ol>${a.is.map(t => `<li>${md(t)}</li>`).join('')}</ol>
    ${a.vida ? vidaTablosu(a.vida) : ''}
    ${(a.p || []).length || (a.k || []).length ? `<div class="links">${(a.p || []).map(id => `<button data-p="${id}" title="${esc(nameOf(id))}">${id}</button>`).join('')}${(a.k || []).map(k => `<button data-w="${k}" title="${esc(wtitle(WBY[k]))}">${k}</button>`).join('')}</div>` : ''}
    <div class="toggles mt"><label><input type="checkbox" id="bitti"${b ? ' checked' : ''}> Bu adım bitti${b ? ` <span class="note">(${tarih(Notlar.zaman('montaj:' + a.id))})</span>` : ''}</label></div>
    <div class="ileri"><button id="geri"${simdi === 0 ? ' disabled' : ''}>← Önceki</button><button id="sonraki"${simdi === ADIMLAR.length - 1 ? ' disabled' : ''}>Sonraki →</button></div>`;
  $$('#adim [data-p]').forEach(x => x.onclick = () => select('p', x.dataset.p, 'adim'));
  $$('#adim [data-w]').forEach(x => x.onclick = () => select('w', x.dataset.w, 'adim'));
  $('#geri').onclick = () => goster(simdi - 1);
  $('#sonraki').onclick = () => goster(simdi + 1);
  $('#bitti').onchange = async e => {
    try { await Notlar.koy('montaj:' + a.id, e.target.checked); } catch { e.target.checked = !e.target.checked; }
    ozet(); goster(simdi);
  };
  sahne.bak(a.bak.pos, a.bak.tgt);
  sahne.yenile();
  ozet();
  if (kaydir) $('#uc-boyut').scrollIntoView({behavior: sakin() ? 'auto' : 'smooth'});
  history.replaceState(null, '', '#' + a.id);
}
function ozet() {
  const n = ADIMLAR.filter((_, i) => bittiMi(i)).length;
  $('#ozet').innerHTML = `<div><b class="big">${n} / ${ADIMLAR.length}</b><span>adım bitti</span></div>` +
    `<div><b class="big">${ADIMLAR.reduce((s, a) => s + (a.k || []).length, 0)}</b><span>kablo grubu</span></div>`;
  $('#ilerleme i').style.width = (n / ADIMLAR.length * 100) + '%';
  $('#adimlar').innerHTML = ADIMLAR.map((a, i) => `<li><button data-i="${i}" class="${bittiMi(i) ? 'bitti' : ''}"${i === simdi ? ' aria-current="step"' : ''}>${i + 1}. ${esc(a.ad)}</button></li>`).join('');
  $$('#adimlar button').forEach(x => x.onclick = () => goster(+x.dataset.i, true));
}
addEventListener('keydown', e => {
  if (e.target.closest('input, textarea, select')) return;
  if (e.key === 'ArrowRight') goster(simdi + 1); else if (e.key === 'ArrowLeft') goster(simdi - 1);
});

(async () => {
  try { await Promise.all([Notlar.yukle(), veriYukle()]); } catch (e) { durum(e.message, true); }
  const ilk = ADIMLAR.findIndex(a => a.id === location.hash.slice(1));
  goster(ilk >= 0 ? ilk : Math.max(0, ADIMLAR.findIndex((_, i) => !bittiMi(i))));
})();
