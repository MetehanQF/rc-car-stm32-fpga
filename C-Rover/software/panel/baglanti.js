'use strict';
/* C-Rover bağlantı şeması: 3D (three.js, files/), 2D şema ve tablolar aynı veriden. Kartların yeri mechanical/cikti STL'lerinden;
   model mechanical/baglanti_modeli.js ile files/baglanti-model.* olarak paketlenir. Pinler firmware/stm32/board/board.c ile aynı. */
/* small screens: each table cell says its column */
new MutationObserver(()=>{for(const c of document.querySelectorAll('.stack td:not([data-l])')){let i=0,p=c;while(p=p.previousElementSibling)i+=p.colSpan;c.dataset.l=c.closest('table').rows[0].cells[i]?.textContent||''}}).observe(document,{childList:true,subtree:true})

{
/* ------------------------------------------------------------------ data */
const CLS = {
  g12:{ad:'+12 V',v:'--c12'}, gnd:{ad:'GND',v:'--cgnd'}, mot:{ad:'Motor',v:'--cmot'}, mot2:{ad:'Motor −',v:'--cmot'},
  v5:{ad:'5 V',v:'--c5'}, en:{ad:'EN · acil stop',v:'--cen'}, pwm:{ad:'PWM',v:'--cpwm'}, uart:{ad:'UART',v:'--cuart'},
  sen:{ad:'Sensör · I²C',v:'--csen'}, dat:{ad:'USB · kamera · LiDAR',v:'--cdat'}
};
const CATS = [
  {id:'guc',ad:'Güç 12 V',a:'g12',b:'gnd'},{id:'motor',ad:'Motor',a:'mot',b:'mot'},{id:'lojik',ad:'5 V besleme',a:'v5',b:'gnd'},
  {id:'en',ad:'Acil stop · EN',a:'en'},{id:'pwm',ad:'PWM',a:'pwm'},{id:'uart',ad:'UART',a:'uart'},{id:'sensor',ad:'Sensör',a:'sen'},{id:'veri',ad:'USB · kamera',a:'dat'}
];

// Components. p: anchor for the 3D label (mm, CAD axes: x forward, y left, z up)
const PARTS = [
  {id:'BT1',ad:'Batarya 3S2P 18650 + BMS',m:'_batarya',p:[19,0,128],g:'Alt gövde',yer:'Alt gövde, ortada, dik duruyor; kabloları öne bakıyor',tut:'Batarya yuvası + alt_kapak (dolgulu)',vida:'Alt kapak 4 × M3 × 10',not:'Alttan girer. 9,0–12,6 V'},
  {id:'J1',ad:'XT60 çifti',m:'_batarya_fisi',p:[84,0,112],g:'Alt gövde',yer:'Bataryanın önündeki boşluk, ortada yatık',tut:'—',vida:'Serbest yatar',not:'Kapağı açıp yukarıdan tak'},
  {id:'F1',ad:'Sigorta 10 A (IC-235, 5x20)',m:'_sigorta_yuvasi',p:[-150,-20,116],g:'Alt gövde',yer:'Arka yüz, sağ (y = −20)',tut:'Arka duvardaki Ø13 delik',vida:'Yuvanın kendi somunu',not:'Yedek sigorta BOM\'da (3 adet)'},
  {id:'S1',ad:'Ana anahtar KCD2',m:'_anahtar',p:[-150,25,116],g:'Alt gövde',yer:'Arka yüz, sol (y = 25), tamponun üstü',tut:'Arka duvardaki 19,2 × 13,2 pencere',vida:'Tırnaklarıyla oturur',not:'İki kutbu kısa bir köprüyle paralel bağla'},
  {id:'S2',ad:'Acil stop Gwest A5-01ZS (1NC)',m:'_acil_stop',p:[-122,-55,164],g:'Kapak üstü',yer:'Arka kapak, sağ arka köşe; kontak bloğu gövdeye sarkıyor',tut:'kapak_arka, Ø22,5 delik',vida:'Butonun panel somunu',not:'Çevirerek açılır'},
  {id:'DP',ad:'Dağıtım noktası (+12 V ve GND)',m:null,p:[-112,0,62],g:'Alt gövde',yer:'Arka motorların arası, arka erişim deliğinin önü',tut:'—',vida:'Çift taraflı köpük bant',not:'2 × Wago 221-415 (5 girişli): biri +12 V, biri GND',yeni:1},
  {id:'U1',ad:'LM2596 (12 V → 5,0 V)',m:'_regulator',p:[-68,35,74],g:'Alt gövde',yer:'Alt gövde, sol arka',tut:'tabla_lm2596',vida:'Tabla 4 × M3 × 10 ayaklara; kart tablaya',not:'Lojik hattın tamamını besler'},
  {id:'U2',ad:'XL4016 (12 V → 5,1 V)',m:'_pi_regulator',p:[-65,-28,88],g:'Alt gövde',yer:'Alt gövde, sağ arka',tut:'tabla_xl4016',vida:'Tabla 4 × M3 × 10; kart tablaya 4 × M3 × 8',not:'Yalnız Pi 5\'i besler'},
  {id:'U3',ad:'BTS7960 sürücü, sol',m:'_surucu_sol',p:[0,59.5,88],g:'Alt gövde',yer:'Bataryanın sol yanı',tut:'Tabandaki 4 ayak',vida:'4 × M3 × 10',not:'Güç klemensi arkaya, pin başlığı öne'},
  {id:'U4',ad:'BTS7960 sürücü, sağ',m:'_surucu_sag',p:[0,-59.5,88],g:'Alt gövde',yer:'Bataryanın sağ yanı',tut:'Tabandaki 4 ayak',vida:'4 × M3 × 10',not:'Güç klemensi arkaya, pin başlığı öne'},
  {id:'M1',ad:'Motor ön sol',m:'_motor_on_sol',p:[110,58,80],g:'Alt gövde',yer:'Ön sol',tut:'Motor yuvası',vida:'6 × M3 × 12',not:'Uçlarına 100 nF'},
  {id:'M2',ad:'Motor arka sol',m:'_motor_arka_sol',p:[-110,58,80],g:'Alt gövde',yer:'Arka sol',tut:'Motor yuvası',vida:'6 × M3 × 12',not:'Uçlarına 100 nF'},
  {id:'M3',ad:'Motor ön sağ',m:'_motor_on_sag',p:[110,-58,80],g:'Alt gövde',yer:'Ön sağ',tut:'Motor yuvası',vida:'6 × M3 × 12',not:'Ters bağlı; uçlarına 100 nF'},
  {id:'M4',ad:'Motor arka sağ',m:'_motor_arka_sag',p:[-110,-58,80],g:'Alt gövde',yer:'Arka sağ',tut:'Motor yuvası',vida:'6 × M3 × 12',not:'Ters bağlı; uçlarına 100 nF'},
  {id:'LK1',ad:'Lojik kart (5V · GND · EN)',m:null,p:[-60,68,52],g:'Alt gövde',yer:'Alt gövde, sol arka; LM2596\'nın solunda, sol sürücünün arkasında',tut:'—',vida:'Çift taraflı köpük bant',not:'Delikli kart ~30 × 20, üç sıra erkek pin. Batarya ölçüm bölücüsü de burada'},
  {id:'SK1',ad:'Sensör kartı',m:null,p:[145,-40,90],g:'Alt gövde',yer:'Ön duvarın iç yüzü, sağ (sensör deliğinin yanında, dik)',tut:'—',vida:'Çift taraflı köpük bant',not:'Delikli kart ~40 × 20. Sensörler buraya lehimli, STM32\'ye tek şerit kablo',yeni:1},
  {id:'A1',ad:'STM32F407 Discovery',m:'_stm32',p:[70,-10,170],g:'Kabin',yer:'Kabin, ön',tut:'yuva_stm32',vida:'Yuva 4 × M3 × 8, somun kapağın altında',not:'Jumperlar alttaki uzun pinlere; önce jumperları tak, sonra kartı bastır'},
  {id:'A3',ad:'Raspberry Pi 5',m:'_pi5',p:[-46,4,177],g:'Kabin',yer:'Kabin, arka yarı',tut:'yuva_pi5',vida:'Yuva 4 × M3 × 8 + somun; kart mandalla',not:'USB ve Ethernet öne, USB-C sağa, 40 pin sola'},
  {id:'RB',ad:'10 kΩ kartı (5 pull-down)',m:'_direnc_karti',p:[106.5,58,143],g:'Kabin',yer:'Kabin, sol ön; IMU\'nun önü',tut:'direnc_tutucu',vida:'2 × M3 × 12, kart + tutucu + kapak, somun altta',not:'4 PWM hattı ve EN hattı, her biri 10 kΩ ile GND\'ye'},
  {id:'IMU',ad:'IMU GY-87',m:'_imu',p:[70,58,138],g:'Kabin',yer:'Kabin, STM32\'nin solu',tut:'imu_tutucu',vida:'Tutucu 2 × M3 × 8 + somun; kart çift taraflı bantla',not:'Tutucudaki ok öne bakmalı'},
  {id:'LA',ad:'LiDAR USB adaptörü',m:null,p:[-30,72,178],g:'Kabin',yer:'Kabin içi, sol duvar',tut:'—',vida:'Çift taraflı köpük bant',not:'C1\'in paketinden çıkar',yeni:1},
  {id:'A2',ad:'ESP32 DevKit V1',m:'_esp32',p:[-121.5,22,160],g:'Kapak üstü',yer:'Kabinin arkasında, kapağın üstünde',tut:'yuva_esp32 + esp32_kapagi',vida:'Yuva 2 × M3, kapak 2 × M3',not:'Anten acil stopa, USB sola. Teller altındaki açıklıktan gövdeye iner'},
  {id:'LID',ad:'RPLIDAR C1',m:'_lidar',p:[-45,0,270],g:'Tavan',yer:'Direğin tepesi',tut:'lidar_diregi',vida:'4 × M2.5 × 10, alttan',not:'Kablo direğin içinden kabine iner'},
  {id:'CAM',ad:'Camera Module 3 NoIR',m:'_kamera',p:[82,0,236],g:'Tavan',yer:'Tavanın önü, eğik plakada',tut:'kamera_tabani + kamera_plakasi',vida:'Kart 4 × M2 × 6; eksen M3 × 40 + fiberli somun',not:'Ters takılı; görüntüyü yazılımda 180° çevir'},
  {id:'T1',ad:'VL53L1X sol köşe (45°)',m:'_tof_kose_sol',p:[164,70,78],g:'Ön tampon',yer:'Ön tampon, sol köşe kapsülü',tut:'tampon_on',vida:'2 × M2 × 6',not:'XSHUT → PE11'},
  {id:'T2',ad:'VL53L1X sol (30°)',m:'_tof_sol',p:[165,28,80],g:'Ön tampon',yer:'Ön tampon, sol',tut:'tampon_on',vida:'2 × M2 × 6',not:'XSHUT → PE10'},
  {id:'T3',ad:'VL53L1X orta (0°)',m:'_tof_orta',p:[163,0,80],g:'Ön tampon',yer:'Ön tampon, orta',tut:'tampon_on',vida:'2 × M2 × 6',not:'XSHUT → PE9'},
  {id:'T4',ad:'VL53L1X sağ (30°)',m:'_tof_sag',p:[165,-28,80],g:'Ön tampon',yer:'Ön tampon, sağ',tut:'tampon_on',vida:'2 × M2 × 6',not:'XSHUT → PE8'},
  {id:'T5',ad:'VL53L1X sağ köşe (45°)',m:'_tof_kose_sag',p:[164,-70,78],g:'Ön tampon',yer:'Ön tampon, sağ köşe kapsülü',tut:'tampon_on',vida:'2 × M2 × 6',not:'XSHUT → PE7'},
  {id:'QTR',ad:'QTR-8RC çizgi sensörü',m:'_qtr8rc',p:[166,0,14],g:'Ön tampon',yer:'Ön tamponun altı, yerden ~5 mm',tut:'cizgi_sensoru_tutucu',vida:'2 × M2 × 6',not:'3,3 V ile beslenir: kartın 3,3 V köprüsünü lehimle kapat. Yalnız 1, 3, 6 ve 8. gözler bağlı. LEDON boşta, LED\'ler hep açık'},
  {id:'Z1',ad:'FC-51 zemin sensörü, sol',m:'_zemin_sol',p:[170,130,70],g:'Ön tampon',yer:'Sol ön tekerleğin önü, yere bakıyor',tut:'zemin_kolu_sol',vida:'Kol tampon tabanına 2 × M3 × 10',not:'3,3 V ile beslenir. OUT → PE13. Vidasıyla ayarla: zeminde ışığı yansın, 3 cm yükselince sönsün'},
  {id:'Z2',ad:'FC-51 zemin sensörü, sağ',m:'_zemin_sag',p:[170,-130,70],g:'Ön tampon',yer:'Sağ ön tekerleğin önü, yere bakıyor',tut:'zemin_kolu_sag',vida:'Kol tampon tabanına 2 × M3 × 10',not:'3,3 V ile beslenir. OUT → PE12'}
];

// Wires. p: conductor classes; r: route (list of polylines, mm). kap: passes the lid. n: conductors in a bundle
const W = [
  {k:'K01',cat:'guc',p:['g12'],f:'J1',t:'F1',ft:'J1 + (XT60\'ın kırmızısı)',tt:'F1 giriş',mat:'16 AWG silikon, kırmızı',uc:'XT60 kablosuna lehim + makaron; F1\'e lehim',gec:'Güç kanalı: bataryanın sol yanı, regülatörlerin arası',not:'K04 ile birlikte bük',r:[[[80,3,104],[64,31,100],[62,31,48],[-22,31,48],[-34,14,60],[-90,14,60],[-96,3,64],[-97,2,92],[-102,-20,104]]]},
  {k:'K02',cat:'guc',p:['g12'],f:'F1',t:'S1',ft:'F1 çıkış',tt:'S1 (iki kutup paralel)',mat:'16 AWG silikon, kırmızı',uc:'İki uç lehim + makaron',gec:'Arka yüzün içi',not:'S1\'in iki kutbunu kısa bir köprüyle paralel bağla',r:[[[-102,-20,104],[-106,-16,112],[-118,8,114],[-128,22,106]]]},
  {k:'K03',cat:'guc',p:['g12'],f:'S1',t:'DP',ft:'S1 çıkış',tt:'DP +12 V Wago',mat:'16 AWG silikon, kırmızı',uc:'S1\'e lehim; Wago\'ya 11 mm soyulmuş',gec:'Arka yüzün içinden aşağı',not:'',r:[[[-128,28,100],[-122,18,74],[-114,6,54],[-110,4,46]]]},
  {k:'K04',cat:'guc',p:['gnd'],f:'J1',t:'DP',ft:'J1 − (XT60\'ın siyahı)',tt:'DP GND Wago (yıldız noktası)',mat:'16 AWG silikon, siyah',uc:'XT60 kablosuna lehim + makaron; Wago',gec:'Güç kanalı, K01\'in yanında',not:'Bütün GND\'lerin buluştuğu tek nokta',r:[[[80,-3,104],[64,28,100],[62,28,46],[-22,28,46],[-34,11,58],[-90,11,58],[-100,-2,50],[-108,-4,46]]]},
  {k:'K05',cat:'guc',p:['g12','gnd'],f:'DP',t:'U3',ft:'DP + / −',tt:'U3 B+ / B−',mat:'16 AWG çift',uc:'Wago; sürücü klemensine 1,5 mm² yüksük',gec:'Regülatörlerin arası',not:'',r:[[[-108,3,47],[-94,6,60],[-88,16,62],[-40,16,62],[-30,38,60],[-21,52,66]]]},
  {k:'K06',cat:'guc',p:['g12','gnd'],f:'DP',t:'U4',ft:'DP + / −',tt:'U4 B+ / B−',mat:'16 AWG çift',uc:'Wago; yüksük',gec:'Regülatörlerin arası, XL4016 ile batarya arasındaki 20 mm',not:'',r:[[[-108,-3,47],[-92,8,58],[-40,12,60],[-31,0,56],[-31,-40,56],[-21,-52,66]]]},
  {k:'K07',cat:'guc',p:['g12','gnd'],f:'DP',t:'U1',ft:'DP + / −',tt:'U1 IN+ / IN−',mat:'16 AWG çift',uc:'Wago; LM2596 lehim noktası ya da klemens',gec:'Arka motorların arasından öne',not:'',r:[[[-108,5,48],[-95,7,60],[-92,20,64],[-87,33,66]]]},
  {k:'K08',cat:'guc',p:['g12','gnd'],f:'DP',t:'U2',ft:'DP + / −',tt:'U2 IN+ / IN−',mat:'16 AWG çift',uc:'Wago; XL4016 klemensine yüksük',gec:'Arka motorların arası',not:'',r:[[[-108,0,48],[-96,1,64],[-86,2,78],[-80,3,80]]]},
  {k:'K09',cat:'lojik',p:['v5','gnd'],f:'U2',t:'A3',ft:'U2 OUT+ / OUT− (5,1 V)',tt:'Pi 5 USB-C',mat:'Ucu açık USB-C güç kablosu, ≥ 20 AWG, 5 A',uc:'Açık uç XL4016 klemensine; USB-C Pi\'ye',gec:'H3: kapağın sağ arkasındaki 6 × 24 delik',not:'Bağlamadan önce 5,1 V ölç. yuva_pi5\'teki iki yarıktan kablo bağıyla sabitle',kap:1,r:[[[-72,-58,80],[-82,-58,94],[-93.8,-49,116],[-93.8,-49,132],[-93.8,-50,142],[-84,-54,149],[-77,-53,149]]]},
  {k:'K10',cat:'motor',p:['mot','mot2'],f:'U3',t:'M1',ft:'U3 M+ / M−',tt:'M1 ön sol + / −',mat:'16 AWG çift, bükülü',uc:'Motora lehim + 100 nF; klemense yüksük (K11 ile aynı yüksüğe)',gec:'Güç kanalı, tabanda',not:'',r:[[[-21,66,66],[-27,48,60],[-27,31,48],[62,33,46],[92,6,50],[108,9,57]]]},
  {k:'K11',cat:'motor',p:['mot','mot2'],f:'U3',t:'M2',ft:'U3 M+ / M− (K10 ile aynı klemens)',tt:'M2 arka sol + / −',mat:'16 AWG çift, bükülü',uc:'Motora lehim + 100 nF; K10\'un telleriyle birlikte büküp kalayla',gec:'Regülatörlerin arası',not:'',r:[[[-21,66,66],[-27,48,62],[-34,17,63],[-88,15,63],[-96,6,58],[-110,9,57]]]},
  {k:'K12',cat:'motor',p:['mot','mot2'],f:'U4',t:'M3',ft:'U4 M+ / M−',tt:'M3 ön sağ − / + (ters)',mat:'16 AWG çift, bükülü',uc:'Motora lehim + 100 nF; yüksük',gec:'Güç kanalı, tabanda',not:'Ters bağlı: sürücünün M+\'sı motorun −\'sine',r:[[[-21,-66,66],[-27,-48,60],[-27,-31,48],[62,-31,46],[92,-6,50],[108,-9,57]]]},
  {k:'K13',cat:'motor',p:['mot','mot2'],f:'U4',t:'M4',ft:'U4 M+ / M− (K12 ile aynı klemens)',tt:'M4 arka sağ − / + (ters)',mat:'16 AWG çift, bükülü',uc:'Motora lehim + 100 nF; K12 ile aynı yüksük',gec:'Regülatörlerin arası',not:'Ters bağlı',r:[[[-21,-66,66],[-31,-45,60],[-31,8,62],[-88,10,62],[-96,-4,58],[-110,-9,57]]]},
  {k:'K14',cat:'lojik',p:['v5','gnd'],f:'U1',t:'LK1',ft:'U1 OUT+ / OUT−',tt:'LK1 5V / GND sırası',mat:'22 AWG kırmızı + siyah',uc:'İki uç lehim',gec:'Alt gövde',not:'Önce LM2596\'yı 5,0 V\'a ayarla',r:[[[-49,35,66],[-52,48,56],[-58,62,47]]]},
  {k:'K15',cat:'lojik',p:['v5','gnd'],f:'LK1',t:'U3',ft:'LK1 5V / GND',tt:'U3 VCC / GND',mat:'Dişi-dişi jumper, 20 cm',uc:'Dupont',gec:'Sol duvar boyunca',not:'',r:[[[-56,70,50],[-32,86,62],[18,86,72],[21,66,72]]]},
  {k:'K16',cat:'lojik',p:['v5','gnd'],f:'LK1',t:'U4',ft:'LK1 5V / GND',tt:'U4 VCC / GND',mat:'Dişi-dişi jumper, 30 cm (ya da iki jumper uç uca)',uc:'Dupont',gec:'Regülatörlerin arası, bataryanın arkası, sağ kanal',not:'Güç kanalını bir yerde dik keser',r:[[[-56,66,50],[-44,52,58],[-36,20,62],[-31,2,58],[-31,-31,50],[14,-31,50],[22,-46,68],[21,-58,72]]]},
  {k:'K17',cat:'lojik',p:['v5','gnd'],f:'LK1',t:'A1',ft:'LK1 5V / GND',tt:'A1 5V / GND',mat:'Dişi-dişi jumper, 2 × 30 cm',uc:'Dupont',gec:'H1: kapağın ortasındaki 40 × 14 delik',not:'3V pinine değil, 5V pinine',kap:1,r:[[[-58,66,52],[-44,52,64],[-36,22,92],[-24,10,121],[10,2,125],[20,0,128],[20,0,136],[40,-5,142]]]},
  {k:'K18',cat:'lojik',p:['v5','gnd'],f:'LK1',t:'A2',ft:'LK1 5V / GND',tt:'A2 VIN / GND',mat:'Dişi-dişi jumper, 2 × 30 cm',uc:'Dupont',gec:'H4: ESP32\'nin altındaki açıklık',not:'',kap:1,r:[[[-62,70,50],[-80,58,100],[-112,30,118],[-121.5,22,128],[-121.5,22,138],[-121,22,143]]]},
  {k:'K19',cat:'en',p:['v5','en'],f:'LK1',t:'S2',ft:'LK1 5V (K19) · LK1 EN (K20)',tt:'S2 kontak 1 · kontak 2',mat:'22 AWG, iki tel (K19 ve K20 birlikte)',uc:'S2\'ye lehim; araya JST-XH 2P soket; LK1\'e lehim',gec:'Kapağın hemen altından',not:'Kapak çıkarken ayrılsın diye arada 2 pinli soket. 5 V → NC kontak → EN',r:[[[-62,66,50],[-72,40,100],[-100,-18,118],[-118,-48,112],[-122,-55,104]]]},
  {k:'K21',cat:'en',p:['en'],n:2,f:'LK1',t:'U3',t2:'U4',ft:'LK1 EN',tt:'U3 ve U4: R_EN + L_EN',mat:'Dişi-dişi jumper, 2 tel + her sürücüde kısa köprü',uc:'Dupont; R_EN ile L_EN\'i sürücünün üstünde jumperla birleştir',gec:'K15 ve K16 ile aynı yoldan',not:'Acil stop basılınca dört EN de 0 V olur, sürücüler durur',r:[[[-55,71,52],[-31,87,64],[19,87,74],[22,63,74]],[[-55,65,52],[-43,51,60],[-35,21,64],[-30,3,60],[-30,-30,52],[15,-30,52],[23,-45,70],[22,-56,74]]]},
  {k:'K22',cat:'en',p:['en'],f:'LK1',t:'RB',t2:'A1',ft:'LK1 EN',tt:'RB EN → A1 PD1',mat:'Dişi-dişi jumper 30 cm + RB → A1 10 cm',uc:'Dupont',gec:'H1, sonra STM32 yuvasının altından',not:'10 kΩ pull-down RB\'de. PD1 HIGH = acil stop serbest, LOW = basılı (PD1 5 V\'a dayanıklı)',kap:1,r:[[[-57,65,54],[-43,51,66],[-35,21,94],[-23,9,122],[10,3,126],[21,1,128],[21,1,135],[35,10,136],[90,38,136],[104,48,138]],[[104,48,138],[98,30,141]]]},
  {k:'K23',cat:'pwm',p:['pwm'],n:2,f:'A1',t:'RB',t2:'U3',ft:'A1 PC6 / PB5',tt:'RB → U3 RPWM / LPWM',mat:'Dişi-dişi jumper: A1 → RB 10 cm, RB → U3 40 cm',uc:'Dupont',gec:'Kabin sol duvarı, H2 (kapak sol 8 × 24)',not:'PC6 ileri, PB5 geri (sol taraf)',kap:1,r:[[[97,26,141],[104,48,138],[104,74,134],[20,74,134],[17,48,133],[17,44,126],[18,47,100],[21,56,73]]]},
  {k:'K24',cat:'pwm',p:['pwm'],n:2,f:'A1',t:'RB',t2:'U4',ft:'A1 PB0 / PB1',tt:'RB → U4 RPWM / LPWM',mat:'Dişi-dişi jumper: A1 → RB 10 cm, RB → U4 40 cm',uc:'Dupont',gec:'STM32 yuvasının altı, H1, bataryanın üstündeki 4 mm',not:'PB0 ileri, PB1 geri (sağ taraf)',kap:1,r:[[[97,18,141],[104,48,138],[92,36,135],[35,4,135],[20,-2,134],[20,-2,128],[21,-29,125],[24,-34,110],[22,-50,74]]]},
  {k:'K25',cat:'guc',p:['g12','gnd'],opt:1,f:'F1',t:'J2',ft:'F1 çıkışı / DP GND',tt:'J2 şarj girişi (arka erişim deliği)',mat:'16 AWG çift + panel XT60 ya da DC jak',uc:'Lehim',gec:'Arka erişim deliği 20 × 28',not:'İsteğe bağlı. Yalnız BMS ortak portluysa (şarj ve deşarj aynı uç)',r:[[[-102,-20,104],[-120,-8,88],[-140,0,70],[-149,0,67]]]},
  {k:'K26',cat:'uart',p:['uart'],n:3,f:'A1',t:'A2',ft:'A1 PA2 (TX) · PA3 (RX) · GND',tt:'A2 GPIO16 (RX2) · GPIO17 (TX2) · GND',mat:'Dişi-dişi jumper, 3 × 50 cm (ikisi uç uca)',uc:'Dupont',gec:'H1, kapağın altı, H4',not:'TX → RX, RX ← TX çapraz. İki kart da 3,3 V',kap:1,r:[[[42,-14,141],[21,-3,135],[21,-3,128],[10,-1,125],[-22,3,124],[-30,7,119],[-110,19,119],[-121,21,128],[-121,20,141]]]},
  {k:'K27',cat:'uart',p:['uart'],n:3,f:'A1',t:'A3',ft:'A1 PD8 (TX) · PD9 (RX) · GND',tt:'Pi pin 10 GPIO15 (RXD) · pin 8 GPIO14 (TXD) · pin 6 GND',mat:'Dişi-dişi jumper, 3 × 20 cm',uc:'Dupont',gec:'Kabin içi',not:'Pi\'de UART0\'ı aç (config.txt: dtparam=uart0=on); /dev/ttyAMA0',r:[[[-77,29,157],[-60,42,150],[20,42,139],[38,30,140],[43,20,141]]]},
  {k:'K28',cat:'veri',p:['dat'],f:'LID',t:'LA',ft:'LiDAR kablosu (XH2.54-5P)',tt:'LiDAR USB adaptörü',mat:'LiDAR\'ın kendi kablosu',uc:'XH2.54-5P soket',gec:'Direğin içindeki 8 × 17 geçiş, plakanın üstündeki oluk',not:'Önce soketi plakanın ortasından aşağı geçir, sonra LiDAR\'ı vidala',r:[[[-62,0,233],[-50,0,228],[-45,0,222],[-45,0,186],[-40,30,176],[-31,66,170]]]},
  {k:'K29',cat:'veri',p:['dat'],f:'LA',t:'A3',ft:'LiDAR USB adaptörü',tt:'Pi 5 USB-A (ön)',mat:'Kısa USB kablosu, ~25 cm (adaptörün soketine göre)',uc:'USB',gec:'Kabin içi',not:'',r:[[[-31,66,164],[-12,44,156],[0,18,152]]]},
  {k:'K30',cat:'veri',p:['dat'],f:'CAM',t:'A3',ft:'Kamera (15 pin)',tt:'Pi 5 CAM1 (22 pin)',mat:'Pi 5 kamera kablosu 22-15 pin, 200 mm',uc:'FPC kilitli soket',gec:'Tavandaki 4 × 20 yarık',not:'Kamera ters takılı: rpicam --rotation 180',r:[[[80,0,214],[72,0,196],[72,0,184],[40,0,176],[0,-8,166],[-22,-10,152]]]},
  {k:'K31',cat:'lojik',p:['v5','gnd'],f:'LK1',t:'SK1',ft:'LK1 5V / GND',tt:'SK1 5V / GND',mat:'22 AWG kırmızı + siyah',uc:'İki uç lehim',gec:'Sol duvar, ön motorun üstü',not:'Beş ToF\'u besler (VIN 5 V). QTR ve FC-51 3,3 V\'u K32\'deki 3V telinden alır',r:[[[-58,70,48],[-30,88,62],[60,88,84],[124,44,92],[138,-14,90],[145,-32,82]]]},
  {k:'K32',cat:'sensor',p:['sen'],n:15,f:'A1',t:'SK1',ft:'A1: PA8, PC9, PE7–PE11, PE2, PE4, PE5, PE6, PE12, PE13, 3V, GND',tt:'SK1 sıraları',mat:'20\'lik dişi uçlu gökkuşağı şerit (15 damar kullanılır)',uc:'A1 tarafı Dupont; SK1 tarafı erkek pin başlığına',gec:'H2: kapak sol 8 × 24, sol sürücünün üstü',not:'Kapak sökülürken STM32 ucundan çıkarılır',kap:1,r:[[[145,-40,84],[134,-18,100],[108,30,110],[60,33,112],[20,40,116],[17,44,128],[17,44,136],[32,32,140],[48,0,141]]]},
  {k:'K33',cat:'sensor',p:['sen'],n:5,f:'SK1',t:'T1',t2:'T5',ft:'SK1',tt:'T1–T5: VIN, GND, SDA, SCL, XSHUT',mat:'Her sensöre 5 damarlı ince kablo (26 AWG), 5 × ~20 cm',uc:'İki uç lehim (VL53L1X başlıksız gelir)',gec:'Gövde ön duvarındaki 10 × 36 delik',not:'Sensör tarafında kabloyu kartın arkasından çıkar, tampon içinde yer dar',r:[[[146,-36,80],[150,-6,81],[157,-2,80],[160,0,72]],[[146,-34,82],[150,4,82],[157,22,80],[161,28,73]],[[146,-38,80],[150,-10,81],[157,-24,80],[161,-28,73]],[[146,-32,83],[150,10,83],[156,58,84],[160,68,72]],[[146,-40,80],[150,-14,82],[156,-58,84],[160,-68,72]]]},
  {k:'K34',cat:'sensor',p:['sen'],n:6,f:'SK1',t:'QTR',ft:'SK1 (3V3 sırası)',tt:'QTR-8RC: VCC (3,3 V), GND, göz 1, 3, 6, 8',mat:'6 damarlı ince kablo (26 AWG), ~25 cm',uc:'QTR\'ye lehim; SK1\'e lehim',gec:'Ön duvar deliği, tampon tabanındaki 8 × 20 delik, tutucunun yarığı',not:'QTR\'nin 3,3 V köprüsünü kapat. Diğer dört göz boşta',r:[[[146,-42,76],[150,-4,79],[158,-3,70],[160,-3,48],[161,-3,30],[163,-3,10]]]},
  {k:'K35',cat:'sensor',p:['sen'],n:3,f:'SK1',t:'Z1',t2:'Z2',ft:'SK1',tt:'Z1 / Z2: VCC (3,3 V), GND, OUT',mat:'3 damarlı kablo, 2 × ~35 cm',uc:'FC-51 tarafı dişi Dupont; SK1\'e lehim',gec:'Tampon tabanındaki delik, kolun üstünden kablo bağıyla',not:'Kablo bağını kolun iki vidasının arasına at',r:[[[146,-44,76],[151,2,78],[158,4,68],[160,6,46],[162,60,44],[165,110,48],[169,128,58]],[[146,-46,76],[151,-6,78],[158,-6,68],[160,-8,46],[162,-60,44],[165,-110,48],[169,-128,58]]]},
  {k:'K36',cat:'sensor',p:['sen'],n:4,f:'A1',t:'IMU',ft:'A1 PB8 (SCL) · PB7 (SDA) · 5V · GND',tt:'GY-87 SCL · SDA · VCC_IN · GND',mat:'Dişi-dişi jumper, 4 × 10 cm',uc:'Dupont (GY-87\'nin başlığı lehimlenir)',gec:'Kabin içi, IMU tutucusunun açık kenarından',not:'400 kHz, kısa kablo. Kendi hattı: ToF kablosundaki bir sorun jiroskobu etkilemez',r:[[[70,49,135],[60,42,138],[45,30,141]]]},
  {k:'K37',cat:'lojik',p:['v5'],opt:1,f:'LK1',t:'A1',ft:'LK1: 4 × 10 kΩ seri + 10 kΩ (bölücü)',tt:'A1 PC1 (ADC)',mat:'Dişi-dişi jumper, 30 cm',uc:'Dupont',gec:'H1',not:'12,6 V → 2,5 V. Bölücünün üstü U1\'in IN+ ucundan. Bölücü yoksa program voltajı göstermez',kap:1,r:[[[-59,64,54],[-45,50,68],[-37,23,96],[-25,11,122],[9,4,126],[19,2,128],[19,2,137],[42,-2,142]]]}
];

const PINS = [
  ['PC6','TIM3_CH1 · PWM 20 kHz','RB → U3 RPWM (sol ileri)','K23',''],
  ['PB5','TIM3_CH2 · PWM','RB → U3 LPWM (sol geri)','K23',''],
  ['PB0','TIM3_CH3 · PWM','RB → U4 RPWM (sağ ileri)','K24',''],
  ['PB1','TIM3_CH4 · PWM','RB → U4 LPWM (sağ geri)','K24',''],
  ['PD1','Giriş','EN hattı (RB üzerinden): HIGH = acil stop serbest','K22','5 V\'a dayanıklı; RB\'de 10 kΩ GND\'ye'],
  ['PA2','USART2_TX','ESP32 GPIO16 (RX2)','K26','115200'],
  ['PA3','USART2_RX','ESP32 GPIO17 (TX2)','K26','115200'],
  ['PD8','USART3_TX','Pi pin 10, GPIO15 (RXD)','K27','115200, 3,3 V; Pi\'de /dev/ttyAMA0'],
  ['PD9','USART3_RX','Pi pin 8, GPIO14 (TXD)','K27','115200'],
  ['PB8','I2C1_SCL','GY-87 SCL','K36','400 kHz'],
  ['PB7','I2C1_SDA','GY-87 SDA','K36','400 kHz'],
  ['PA8','I2C3_SCL','SK1 → 5 × VL53L1X SCL','K32','100 kHz, açık-drain'],
  ['PC9','I2C3_SDA','SK1 → 5 × VL53L1X SDA','K32','100 kHz, açık-drain'],
  ['PE7','XSHUT','T5 sağ köşe (−45°)','K32','Açık-drain; yalnız GND\'ye çeker'],
  ['PE8','XSHUT','T4 sağ (−30°)','K32','Açık-drain'],
  ['PE9','XSHUT','T3 orta (0°)','K32','Açık-drain'],
  ['PE10','XSHUT','T2 sol (30°)','K32','Açık-drain'],
  ['PE11','XSHUT','T1 sol köşe (45°)','K32','Açık-drain'],
  ['PE2','QTR göz 1','QTR-8RC 1. göz','K32','RC zamanlama, iki yönlü'],
  ['PE4','QTR göz 3','QTR-8RC 3. göz','K32',''],
  ['PE5','QTR göz 6','QTR-8RC 6. göz','K32',''],
  ['PE6','QTR göz 8','QTR-8RC 8. göz','K32',''],
  ['PE12','Giriş, iç pull-up','Z2 FC-51 sağ, OUT','K32','LOW = zemin var; tel koparsa "zemin yok"'],
  ['PE13','Giriş, iç pull-up','Z1 FC-51 sol, OUT','K32','LOW = zemin var'],
  ['PC1','ADC1_IN11','Batarya bölücüsü (4 × 10 kΩ + 10 kΩ)','K37','Beşte bir'],
  ['3V','3,3 V çıkış','SK1 3V3 → QTR VCC, FC-51 VCC','K32',''],
  ['5V · GND','Besleme','LK1','K17','Kart buradan beslenir'],
  ['PD12–15','Karttaki LED\'ler','Yeşil bağlantı, turuncu otonom, kırmızı durdu, mavi Pi','—','Kablo yok']
];

const HOLES = [
  ['H1','Kapak, orta (x = 20); STM32 yuvasının arka penceresinin altı','40 × 14',['K17','K22','K24','K26','K37']],
  ['H2','Kapak, sol (x = 17, y = 44); sol sürücünün üstü','8 × 24',['K23','K32']],
  ['H3','Kapak, sağ arka; XL4016\'nın üstü','6 × 24',['K09']],
  ['H4','ESP32\'nin altındaki açıklık (havalandırma da)','24 × 36',['K18','K26']],
  ['H5','Acil stop deliği (kontak bloğu gövdeye sarkar)','Ø22,5',['K19']],
  ['H6','Gövde ön duvarı, tamponun arkası','10 × 36',['K33','K34','K35']],
  ['H7','Ön tamponun tabanı, QTR tutucusunun üstü','8 × 20',['K34','K35']],
  ['H8','Kabin tavanı, kameranın arkası','4 × 20',['K30']],
  ['H9','LiDAR direğinin içi','8 × 17',['K28']],
  ['H10','Arka yüz, tamponun arkası (erişim deliği)','20 × 28',['K25']]
];

const NEW = [
  '<b>SK1 sensör kartı.</b> Beş ToF, QTR ve iki FC-51 alt gövdenin önündeki küçük bir karta lehimleniyor. STM32\'ye 30\'dan fazla ayrı jumper yerine tek bir 15 damarlı şerit kablo (K32) gidiyor.',
  '<b>Dağıtım noktası iki Wago 221-415.</b> +12 V\'a ve GND\'ye beşer giriş: biri gelen, dördü giden çift.',
  '<b>EN pull-down kabine taşındı.</b> Önceki PDF\'te LK1\'deydi; artık RB kartında, PWM pull-down\'larıyla birlikte.',
  '<b>Pi gücü klemens değil USB-C.</b> Pi artık kitsiz; XL4016\'dan ucu açık USB-C kablosuyla.'
];

const MATS = [
  ['16 AWG silikon kablo, kırmızı','{r16}','K01–K13, K25','Elde var'],
  ['16 AWG silikon kablo, siyah','{k16}','K04–K13, K25','Elde var'],
  ['22 AWG kablo, kırmızı + siyah + bir renk','{a22}','K14, K19/K20, K31','Al'],
  ['Dişi-dişi jumper, 20–30 cm','~30 adet','K15–K18, K21–K24, K26, K27, K36, K37','Elde var'],
  ['20\'lik dişi uçlu gökkuşağı şerit kablo, 50 cm','1','K32','Al (40\'lık şeritten ayrılabilir)'],
  ['İnce çok damarlı kablo 26 AWG','~3 m','K33, K34, K35','Al'],
  ['Wago 221-415 (5\'li kollu klemens)','2','DP','Al'],
  ['Delikli pertinaks','2 parça (~30 × 20, ~40 × 20)','LK1, SK1 (RB\'ninki BOM\'da)','Al'],
  ['Erkek pin başlığı, 40\'lık şerit','2','LK1, RB, SK1','Al'],
  ['JST-XH 2P erkek + dişi','1 takım','K19/K20 acil stop soketi','Al'],
  ['100 nF seramik kondansatör','4','Motor uçları','Al'],
  ['10 kΩ direnç','10','RB (5), bölücü (5)','BOM\'da'],
  ['Kablo yüksüğü 1,5 mm²','~20','Sürücü ve XL4016 klemensleri','Al'],
  ['Ucu açık USB-C güç kablosu','1','K09','BOM\'da'],
  ['Pi 5 kamera kablosu 22-15, 200 mm','1','K30','Elde var'],
  ['Kısa USB kablosu (LiDAR adaptörüne göre)','1','K29','Pakete bak'],
  ['Isıyla daralan makaron, kablo bağı','1 set','Her yer','BOM\'da'],
  ['Çift taraflı köpük bant','1','LK1, SK1, DP, LiDAR adaptörü, IMU','Al']
];

/* ------------------------------------------------------------------ helpers */
const $ = s => document.querySelector(s);
const paint = root => { for (const e of root.querySelectorAll('[data-c]')) e.style.background = `var(${e.dataset.c})`;
  for (const e of root.querySelectorAll('[data-a]')) { e.style.setProperty('--a', `var(${e.dataset.a})`); e.style.setProperty('--b', `var(${e.dataset.b})`); } };
const esc = s => String(s).replace(/[&<>"']/g, c => ({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));
const probe = document.createElement('i'); probe.style.display = 'none'; document.body.appendChild(probe);
const css = v => { probe.style.color = 'var(' + v + ')'; return getComputedStyle(probe).color; };
const PBY = Object.fromEntries(PARTS.map(p => [p.id, p]));
const WBY = Object.fromEntries(W.map(w => [w.k, w]));
const plen = pl => pl.reduce((s, p, i) => i ? s + Math.hypot(p[0]-pl[i-1][0], p[1]-pl[i-1][1], p[2]-pl[i-1][2]) : 0, 0);
for (const w of W) {
  const branches = w.r.map(plen);
  w.mm = Math.max(...branches);
  w.cut = Math.ceil((w.mm * 1.15 + 50 + (w.kap ? 150 : 0)) / 50) * 5;      // cm, rounded up to 5
  w.cuts = branches.map(b => Math.ceil((b * 1.15 + 50 + (w.kap ? 150 : 0)) / 50) * 5);
  w.total = w.cuts.reduce((a, b) => a + b, 0);
  w.cutTxt = w.cuts.length === 1 ? `${w.cuts[0]} cm` : w.cuts.every(c => c === w.cuts[0]) ? `${w.cuts.length} × ${w.cuts[0]} cm` : w.cuts.join(' + ') + ' cm';
}
const nameOf = id => PBY[id] ? PBY[id].ad : id;
const wtitle = w => `${w.f} → ${w.t2 ? w.t + ' → ' + w.t2 : w.t}`;
const connOf = id => W.filter(w => w.f === id || w.t === id || w.t2 === id).map(w => w.k);

/* facts */
{
  const cond = W.reduce((s, w) => s + (w.n || w.p.length) * w.r.length, 0);
  $('#facts').innerHTML = [[W.length,'kablo grubu'],[PARTS.length,'parça'],[cond,'tel'],[HOLES.length,'geçiş deliği']]
    .map(([n, t]) => `<div><b class="big">${n}</b><span>${t}</span></div>`).join('');
}

/* ------------------------------------------------------------------ selection hub */
let sel = null;                     // {type:'w'|'p', id}
const listeners = [];
function select(type, id, from) {
  sel = (sel && sel.type === type && sel.id === id) ? null : {type, id};
  listeners.forEach(f => f(sel, from));
}
listeners.push(renderInfo, markTables);

function renderInfo(s) {
  const el = $('#info');
  if (!s) { el.innerHTML = '<h3>Seçili</h3><p class="note">Bir kabloya ya da parçaya tıkla. Kablo listesindeki bir satır ya da şemadaki bir kablo da seçer.</p>'; return; }
  if (s.type === 'w') {
    const w = WBY[s.id];
    el.innerHTML = `<h3><span class="k">${w.k}</span> ${esc(wtitle(w))}${w.opt ? '<span class="opt-tag">isteğe bağlı</span>' : ''}</h3>
      <dl><dt>Nereden</dt><dd>${esc(w.ft)}</dd><dt>Nereye</dt><dd>${esc(w.tt)}</dd>
      <dt>Kablo</dt><dd>${esc(w.mat)}</dd><dt>Uçlar</dt><dd>${esc(w.uc)}</dd>
      <dt>Kesim</dt><dd>${w.cutTxt}${w.r.length > 1 ? ` · toplam ${w.total} cm` : ''}${w.p.length > 1 ? ' · çift' : ''}${w.n ? ` · ${w.n} damar` : ''}</dd>
      <dt>Geçiş</dt><dd>${esc(w.gec)}</dd>${w.not ? `<dt>Not</dt><dd>${esc(w.not)}</dd>` : ''}</dl>
      <div class="links">${[w.f, w.t, w.t2].filter(Boolean).map(id => `<button data-p="${id}">${id}</button>`).join('')}</div>`;
  } else {
    const p = PBY[s.id];
    el.innerHTML = `<h3><span class="k">${p.id}</span> ${esc(p.ad)}${p.yeni ? '<span class="new-tag">yeni</span>' : ''}</h3>
      <dl><dt>Yer</dt><dd>${esc(p.yer)}</dd><dt>Tutucu</dt><dd>${esc(p.tut)}</dd><dt>Sabitleme</dt><dd>${esc(p.vida)}</dd>${p.not ? `<dt>Not</dt><dd>${esc(p.not)}</dd>` : ''}
      <dt>Kablolar</dt><dd><div class="links">${connOf(p.id).map(k => `<button data-w="${k}">${k}</button>`).join('') || '—'}</div></dd></dl>`;
  }
  el.querySelectorAll('[data-p]').forEach(b => b.onclick = () => select('p', b.dataset.p, 'info'));
  el.querySelectorAll('[data-w]').forEach(b => b.onclick = () => select('w', b.dataset.w, 'info'));
}

/* ------------------------------------------------------------------ tables */
{
  const groups = [['guc','Güç · 16 AWG'],['motor','Motor · 16 AWG'],['lojik','5 V besleme'],['en','Acil stop · EN'],['pwm','PWM'],['uart','UART'],['sensor','Sensörler'],['veri','USB · kamera · LiDAR']];
  $('#wireTable tbody').innerHTML = groups.map(([c, t]) => `<tr class="grp"><td colspan="6">${t}</td></tr>` +
    W.filter(w => w.cat === c).map(w => `<tr class="row" tabindex="0" data-w="${w.k}"><td class="code">${w.k}</td>
      <td><b>${esc(wtitle(w))}</b><br><span class="note">${esc(w.ft)} → ${esc(w.tt)}</span>${w.opt ? '<span class="opt-tag">isteğe bağlı</span>' : ''}</td>
      <td>${esc(w.mat)}<br><span class="note">${esc(w.uc)}</span></td>
      <td class="len">${w.cutTxt}${w.p.length > 1 ? '<br><span class="note">çift</span>' : ''}</td>
      <td>${esc(w.gec)}</td><td>${esc(w.not)}</td></tr>`).join('')).join('');
  $('#pinTable tbody').innerHTML = PINS.map(r => `<tr class="row" tabindex="0" data-w="${r[3] === '—' ? '' : r[3]}"><td class="code">${r[0]}</td><td>${r[1]}</td><td>${esc(r[2])}</td><td class="code">${r[3]}</td><td>${esc(r[4])}</td></tr>`).join('');
  $('#partTable tbody').innerHTML = ['Alt gövde','Kapak üstü','Kabin','Tavan','Ön tampon'].map(g => `<tr class="grp"><td colspan="6">${g}</td></tr>` +
    PARTS.filter(p => p.g === g).map(p => `<tr class="row" tabindex="0" data-p="${p.id}"><td class="code">${p.id}</td><td><b>${esc(p.ad)}</b>${p.yeni ? '<span class="new-tag">yeni</span>' : ''}</td><td>${esc(p.yer)}</td><td>${esc(p.tut)}</td><td>${esc(p.vida)}</td><td>${esc(p.not)}</td></tr>`).join('')).join('');
  $('#holeTable tbody').innerHTML = HOLES.map(h => `<tr><td class="code">${h[0]}</td><td>${esc(h[1])}</td><td class="len">${h[2]}</td><td>${h[3].map(k => `<button class="chip kchip" data-w="${k}">${k}</button>`).join('')}</td></tr>`).join('');
  const sum = f => W.filter(f).reduce((s, w) => s + w.total, 0);
  const r16 = sum(w => w.p.includes('g12') || w.cat === 'motor'), k16 = sum(w => (w.p.includes('gnd') && w.cat === 'guc') || w.cat === 'motor');
  const a22 = sum(w => ['K14','K19','K31'].includes(w.k)) * 2;
  $('#matTable tbody').innerHTML = MATS.map(m => `<tr><td><b>${esc(m[0])}</b></td><td class="len">${m[1].replace('{r16}', `≈ ${(r16 / 100 * 1.1).toFixed(1)} m`).replace('{k16}', `≈ ${(k16 / 100 * 1.1).toFixed(1)} m`).replace('{a22}', `≈ ${Math.ceil(a22 / 100 * 1.1)} m toplam`)}</td><td>${esc(m[2])}</td><td>${esc(m[3])}</td></tr>`).join('');
  $('#newList').innerHTML = NEW.map(t => `<li>${t}</li>`).join('');
  document.querySelectorAll('tr.row, #holeTable [data-w]').forEach(el => {
    const go = () => el.dataset.w ? select('w', el.dataset.w, 'table') : el.dataset.p ? select('p', el.dataset.p, 'table') : null;
    el.addEventListener('click', go);
    el.addEventListener('keydown', e => { if (e.key === 'Enter' || e.key === ' ') { e.preventDefault(); go(); } });
  });
}
function markTables(s, from) {
  document.querySelectorAll('tr.row').forEach(r => r.classList.toggle('on', !!s && ((s.type === 'w' && r.dataset.w === s.id) || (s.type === 'p' && r.dataset.p === s.id))));
  if (s && from === 'table') document.getElementById('uc-boyut').scrollIntoView({behavior: matchMedia('(prefers-reduced-motion: reduce)').matches ? 'auto' : 'smooth', block: 'start'});
}

/* ------------------------------------------------------------------ 2D schematic */
{
  const svg = $('#schem');
  const B = {};
  const blk = (id, x, y, w, h, t, s, o = {}) => B[id] = {id, x, y, w, h, t, s, ...o};
  // top band: power and motors
  blk('BT1', 30, 40, 130, 100, 'BT1 Batarya', '3S2P 18650 + BMS');
  blk('J1', 200, 40, 46, 100, 'J1', 'XT60');
  blk('F1', 280, 60, 90, 40, 'F1 · 10 A', '');
  blk('S1', 404, 60, 100, 40, 'S1 · anahtar', '');
  blk('DP', 540, 40, 170, 100, 'DP dağıtım', '2 × Wago 221-415');
  blk('U1', 40, 220, 130, 80, 'U1 LM2596', '12 V → 5,0 V');
  blk('U2', 1200, 220, 130, 80, 'U2 XL4016', '12 V → 5,1 V');
  blk('U3', 560, 220, 200, 130, 'U3 BTS7960 sol', 'alt gövde, sol');
  blk('U4', 920, 220, 200, 130, 'U4 BTS7960 sağ', 'alt gövde, sağ');
  blk('M1', 400, 246, 110, 32, 'M1 ön sol', '');
  blk('M2', 400, 296, 110, 32, 'M2 arka sol', '');
  blk('M3', 780, 246, 110, 32, 'M3 ön sağ', '');
  blk('M4', 780, 296, 110, 32, 'M4 arka sağ', '');
  blk('LK1', 40, 360, 330, 110, 'LK1 lojik kart', '');
  blk('S2', 60, 520, 150, 56, 'S2 acil stop', '1NC · mantar kapakta');
  // control band
  blk('RB', 540, 600, 580, 70, '', '');
  blk('A2', 290, 630, 190, 90, 'A2 ESP32', 'VIN, GND ← LK1', {left: 1});
  blk('A3', 1250, 600, 320, 140, 'A3 Raspberry Pi 5', 'kabin');
  blk('CAM', 1360, 150, 110, 56, 'Kamera', 'tavan');
  blk('LID', 1480, 150, 100, 56, 'LiDAR C1', 'direk');
  blk('LA', 1480, 300, 100, 50, 'USB adaptör', 'kabin');
  blk('A1', 520, 740, 640, 280, 'A1 STM32F407 Discovery', 'kabin · 5V, GND ← LK1 (K17)');
  blk('IMU', 1250, 800, 170, 64, 'IMU GY-87', 'kabin · 5V, GND ← A1');
  blk('SK1', 540, 1090, 580, 64, 'SK1 sensör kartı', 'alt gövde, ön duvarın içi · 5V, GND ← LK1 (K31)');
  const tofs = [['T1','sol köşe 45°'],['T2','sol 30°'],['T3','orta 0°'],['T4','sağ 30°'],['T5','sağ köşe 45°']];
  tofs.forEach(([id, s], i) => blk(id, 520 + i * 125, 1220, 110, 58, id + ' VL53L1X', s));
  blk('QTR', 1145, 1220, 130, 58, 'QTR-8RC', 'tampon altı · 3,3 V');
  blk('Z1', 1290, 1220, 120, 58, 'Z1 FC-51', 'sol · 3,3 V');
  blk('Z2', 1425, 1220, 120, 58, 'Z2 FC-51', 'sağ · 3,3 V');

  // conductor colour per class
  const col = c => `var(${CLS[c].v})`;
  // orthogonal polyline offset to the left by d
  function off(pts, d) {
    const n = pts.length, seg = [];
    for (let i = 0; i < n - 1; i++) {
      const dx = Math.sign(pts[i+1][0] - pts[i][0]), dy = Math.sign(pts[i+1][1] - pts[i][1]);
      seg.push([dy * d, -dx * d]);                    // left normal (SVG y down): (dy, -dx)
    }
    return pts.map((p, i) => {
      const a = seg[i - 1], b = seg[i];
      if (!a) return [p[0] + b[0], p[1] + b[1]];
      if (!b) return [p[0] + a[0], p[1] + a[1]];
      return [p[0] + (a[0] || b[0]), p[1] + (a[1] || b[1])];
    });
  }
  const d = pts => 'M' + pts.map(p => p.join(' ')).join('L');
  // schematic wires: k, classes, list of polylines, label [x,y]
  const S = [
    ['K01',['g12'],[[[246,80],[280,80]]],[263,72]],
    ['K02',['g12'],[[[370,80],[404,80]]],[387,72]],
    ['K03',['g12'],[[[504,80],[540,80]]],[522,72]],
    ['K04',['gnd'],[[[246,120],[540,120]]],[400,113]],
    ['K07',['g12','gnd'],[[[560,140],[560,172],[105,172],[105,220]]],[330,165]],
    ['K05',['g12','gnd'],[[[600,140],[600,220]]],[620,182]],
    ['K08',['g12','gnd'],[[[710,95],[1265,95],[1265,220]]],[1000,88]],
    ['K06',['g12','gnd'],[[[710,115],[960,115],[960,220]]],[835,108]],
    ['K10',['mot','mot2'],[[[560,300],[536,300],[536,262],[510,262]]],[548,255]],
    ['K11',['mot','mot2'],[[[536,300],[536,312],[510,312]]],[548,330]],
    ['K12',['mot','mot2'],[[[920,300],[906,300],[906,262],[890,262]]],[908,255]],
    ['K13',['mot','mot2'],[[[906,300],[906,312],[890,312]]],[908,330]],
    ['K14',['v5','gnd'],[[[105,300],[105,360]]],[128,332]],
    ['K09',['v5','gnd'],[[[1265,300],[1265,600]]],[1290,450]],
    ['K19',['v5'],[[[110,470],[110,520]]],[86,498]],
    ['K20',['en'],[[[150,520],[150,470]]],[174,498],'K19'],
    ['K37',['v5'],[[[300,470],[300,500],[250,500],[250,940],[520,940]]],[274,620]],
    ['K23',['pwm'],[[[580,350],[580,600]],[[602,350],[602,600]],[[580,670],[580,740]],[[602,670],[602,740]]],[591,560]],
    ['K24',['pwm'],[[[940,350],[940,600]],[[962,350],[962,600]],[[940,670],[940,740]],[[962,670],[962,740]]],[951,560]],
    ['K22',['en'],[[[556,670],[556,740]]],[536,705]],
    ['K26',['uart'],[[[520,780],[500,780],[500,660],[480,660]],[[520,800],[490,800],[490,680],[480,680]]],[506,730]],
    ['K27',['uart'],[[[1160,780],[1200,780],[1200,700],[1250,700]],[[1160,800],[1215,800],[1215,720],[1250,720]]],[1232,690]],
    ['K36',['sen'],[[[1160,830],[1205,830],[1205,822],[1250,822]],[[1160,850],[1220,850],[1220,842],[1250,842]]],[1232,870]],
    ['K30',['dat'],[[[1415,206],[1415,600]]],[1438,420]],
    ['K28',['dat'],[[[1530,206],[1530,300]]],[1555,255]],
    ['K29',['dat'],[[[1530,350],[1530,600]]],[1555,470]],
    ['K32',['sen'],Array.from({length:15}, (_, i) => [[560 + i * 30, 1020],[560 + i * 30, 1090]]),[1020,1058]],
    ['K33',['sen'],tofs.map((_, i) => [[575 + i * 125, 1154],[575 + i * 125, 1220]]),[770,1190]],
    ['K34',['sen'],[[[1120,1140],[1210,1140],[1210,1220]]],[1232,1182]],
    ['K35',['sen'],[[[1120,1125],[1350,1125],[1350,1220]],[[1120,1110],[1485,1110],[1485,1220]]],[1420,1102]]
  ];
  const bundle = {K32:1, K33:1, K34:1, K35:1};
  let h = '';
  // zones
  h += `<rect class="zone" x="14" y="14" width="1326" height="560" rx="8"/><text class="zl" x="26" y="32">ALT GÖVDE · GÜÇ VE MOTORLAR</text>`;
  h += `<rect class="zone" x="1348" y="14" width="242" height="560" rx="8"/><text class="zl" x="1360" y="32">TAVAN · KAMERA, LIDAR</text>`;
  h += `<rect class="zone" x="14" y="588" width="1576" height="470" rx="8"/><text class="zl" x="26" y="606">KABİN VE KAPAK ÜSTÜ · KARTLAR</text>`;
  h += `<rect class="zone" x="14" y="1072" width="1576" height="226" rx="8"/><text class="zl" x="26" y="1090">ÖN TAMPON VE ÖN DUVAR · SENSÖRLER</text>`;
  // wires first (under blocks)
  for (const [k, cls, lines, lab, alias] of S) {
    const w = WBY[k];
    const dash = w && w.opt ? ' stroke-dasharray="7 5"' : '';
    let g = `<g class="w" data-k="${alias || k}" tabindex="0" role="button" aria-label="${k}: ${esc(w ? wtitle(w) : k)}">`;
    for (const ln of lines) {
      g += `<path class="hit" d="${d(ln)}"/>`;
      if (cls.length === 2) {
        g += `<path d="${d(off(ln, 2.6))}" stroke="${col(cls[0])}" stroke-width="2.2" fill="none"${dash}/>`;
        g += `<path d="${d(off(ln, -2.6))}" stroke="${col(cls[1])}" stroke-width="2.2" fill="none"${dash}/>`;
      } else {
        g += `<path d="${d(ln)}" stroke="${col(cls[0])}" stroke-width="${bundle[k] ? 2.6 : 2}" fill="none"${dash}/>`;
      }
    }
    g += `<text class="kl" x="${lab[0]}" y="${lab[1]}" text-anchor="middle">${k}</text></g>`;
    h += g;
  }
  // battery leads (part of the pack)
  h += `<path d="M160 80H200" stroke="${col('g12')}" stroke-width="2.2"/><path d="M160 120H200" stroke="${col('gnd')}" stroke-width="2.2"/>`;
  // junction dots
  for (const [x, y] of [[536,300],[906,300]]) h += `<circle cx="${x}" cy="${y}" r="3.4" fill="${col('mot')}"/>`;
  // blocks
  for (const b of Object.values(B)) {
    const isPart = !!PBY[b.id];
    h += `<g class="b"${isPart ? ` data-p="${b.id}" tabindex="0" role="button" aria-label="${esc(nameOf(b.id))}"` : ''}><rect class="blk${b.id === 'RB' ? '' : ''}" x="${b.x}" y="${b.y}" width="${b.w}" height="${b.h}" rx="4"/>`;
    if (b.t) {
      const small = b.h < 50;
      if (small) h += `<text class="bt" x="${b.x + b.w / 2}" y="${b.y + b.h / 2 + 5}" text-anchor="middle">${esc(b.t)}</text>`;
      else {
        const cx = b.left ? b.x + 12 : b.id === 'IMU' ? b.x + 100 : b.x + b.w / 2, an = b.left ? 'start' : 'middle', ty = ['U3','U4'].includes(b.id) ? b.y + 46 : (b.id === 'A1' ? b.y + 130 : b.id === 'LK1' ? b.y + 22 : b.id === 'SK1' ? b.y + 40 : b.y + b.h / 2 - (b.s ? 3 : -5));
        h += `<text class="bt" x="${cx}" y="${ty}" text-anchor="${an}">${esc(b.t)}</text>`;
        if (b.s) h += `<text class="bs" x="${cx}" y="${ty + 17}" text-anchor="${an}">${esc(b.s)}</text>`;
      }
    }
    h += `</g>`;
  }
  // pin labels
  const pl = (x, y, t, a = 'start', rot = 0) => `<text class="pn" x="${x}" y="${y}" text-anchor="${a}"${rot ? ` transform="rotate(${rot} ${x} ${y})"` : ''}>${esc(t)}</text>`;
  h += pl(180, 74, 'P+', 'middle') + pl(180, 114, 'P−', 'middle');
  h += pl(548, 84, '+12') + pl(548, 124, 'GND');
  for (const [u, x0] of [['U3', 560], ['U4', 920]]) {
    const hdr = ['RPWM','LPWM','R_EN','L_EN','VCC','GND','R_IS','L_IS'];
    hdr.forEach((t, i) => h += pl(x0 + 20 + i * 22 + 3, 343, t, 'start', -90));
    h += pl(x0 + 40, 236, 'B+ B−', 'middle') + pl(x0 + 8, 304, 'M±');
    // stubs to the LK1 note: R_EN+L_EN bridge, VCC, GND; IS pins unused
    const yb = 350;
    h += `<path d="M${x0+64} ${yb}v10M${x0+86} ${yb}v10M${x0+64} ${yb+10}H${x0+86}" stroke="${col('en')}" stroke-width="2" fill="none"/>`;
    h += `<path d="M${x0+108} ${yb}v10" stroke="${col('v5')}" stroke-width="2"/><path d="M${x0+130} ${yb}v10" stroke="${col('gnd')}" stroke-width="2"/>`;
    h += `<text class="pn" x="${x0+152}" y="${yb+12}" text-anchor="middle">×</text><text class="pn" x="${x0+174}" y="${yb+12}" text-anchor="middle">×</text>`;
    h += `<text class="bs" x="${x0+98}" y="${yb+28}" text-anchor="middle">EN · 5V · GND ← LK1 (K21, ${u === 'U3' ? 'K15' : 'K16'}) · × boşta</text>`;
  }
  // LK1 rows
  const rows = [['5V','v5','→ U3, U4, A1, A2, SK1, S2'],['GND','gnd','→ aynı kartlar'],['EN','en','S2 → U3, U4, RB']];
  rows.forEach(([t, c, s], i) => {
    const y = 400 + i * 22;
    h += `<text class="pn" x="54" y="${y + 4}">${t}</text><path d="M86 ${y}H180" stroke="${col(c)}" stroke-width="4" stroke-linecap="round"/><text class="bs" x="188" y="${y + 4}">${esc(s)}</text>`;
  });
  h += pl(110, 466, '5V', 'middle') + pl(150, 466, 'EN', 'middle') + pl(300, 466, 'ADC', 'middle');
  // RB: through lines, resistors to GND bar
  h += `<text class="bt" x="760" y="628" text-anchor="middle">RB 10 kΩ kartı</text><text class="bs" x="760" y="645" text-anchor="middle">kabin · her hat 10 kΩ ile GND'ye</text>`;
  for (const [x, c] of [[556,'en'],[580,'pwm'],[602,'pwm'],[940,'pwm'],[962,'pwm']]) {
    h += `<path d="M${x} 600V670" stroke="${col(c)}" stroke-width="2"/><path d="M${x} 628h6" stroke="var(--ink)" stroke-width="1.2"/>`;
    h += `<rect x="${x + 3}" y="630" width="6" height="16" fill="var(--bg)" stroke="var(--ink)" stroke-width="1.2"/><path d="M${x + 6} 646V658" stroke="var(--ink)" stroke-width="1.2"/>`;
  }
  h += `<path d="M562 658H1100" stroke="${col('gnd')}" stroke-width="2"/><text class="pn" x="1104" y="662">GND</text>`;
  h += `<path d="M556 600V586" stroke="${col('en')}" stroke-width="2"/><text class="pn" x="548" y="592" text-anchor="end">EN ← LK1 (K22)</text>`;
  // A1 pins
  [['PD1',556],['PC6',580],['PB5',602],['PB0',940],['PB1',962]].forEach(([t, x]) => h += pl(x + 3, 748, t, 'end', -90));
  h += pl(528, 784, 'PA2 TX') + pl(528, 804, 'PA3 RX') + pl(528, 944, 'PC1 ADC');
  h += pl(1152, 784, 'PD8 TX', 'end') + pl(1152, 804, 'PD9 RX', 'end') + pl(1152, 834, 'PB8 SCL1', 'end') + pl(1152, 854, 'PB7 SDA1', 'end');
  const bot = ['PA8 SCL3','PC9 SDA3','PE7 XS T5','PE8 XS T4','PE9 XS T3','PE10 XS T2','PE11 XS T1','PE2 Q1','PE4 Q3','PE5 Q6','PE6 Q8','PE13 Z1','PE12 Z2','3V','GND'];
  bot.forEach((t, i) => h += pl(560 + i * 30 + 3, 1012, t, 'start', -90));
  // ESP32 / Pi / IMU pins
  h += pl(472, 664, 'RX2 16', 'end') + pl(472, 684, 'TX2 17', 'end');
  h += pl(1258, 704, 'pin 10 RXD') + pl(1258, 724, 'pin 8 TXD');
  h += pl(1265, 614, 'USB-C', 'middle') + pl(1415, 614, 'CAM1', 'middle') + pl(1530, 614, 'USB', 'middle');
  h += pl(1258, 826, 'SCL') + pl(1258, 846, 'SDA');
  // SK1 groups
  const grp = [[560,590,'I²C'],[620,740,'XSHUT'],[770,860,'QTR'],[890,920,'Z1 Z2'],[950,980,'3V3 GND']];
  grp.forEach(([a, b, t]) => h += `<path d="M${a} 1098H${b}" stroke="var(--grey)" stroke-width="1"/><text class="pn" x="${(a + b) / 2}" y="1110" text-anchor="middle">${t}</text>`);
  // pi kicker
  h += `<text class="bs" x="1470" y="728" text-anchor="middle">GND: pin 6 ↔ A1 GND (K27)</text>`;
  svg.innerHTML = h;

  // legend
  const sw = c => `<span class="sw" data-c="${CLS[c].v}"></span>`;
  const swp = (a, b) => `<span class="sw pair" data-a="${CLS[a].v}" data-b="${CLS[b].v}"></span>`;
  $('#legend').innerHTML = [[swp('g12','gnd'),'+12 V / GND çifti'],[sw('g12'),'+12 V'],[sw('gnd'),'GND'],[swp('mot','mot2'),'motor'],[swp('v5','gnd'),'5 V / GND'],[sw('en'),'EN · acil stop'],[sw('pwm'),'PWM'],[sw('uart'),'UART'],[sw('sen'),'sensör · I²C'],[sw('dat'),'USB · kamera · LiDAR'],['<span class="sw dash"></span>','isteğe bağlı']]
    .map(([s, t]) => `<span>${s}${t}</span>`).join('');
  paint($('#legend'));

  // interaction
  svg.querySelectorAll('g.w').forEach(g => {
    const go = () => select('w', g.dataset.k, 'schem');
    g.addEventListener('click', go);
    g.addEventListener('keydown', e => { if (e.key === 'Enter' || e.key === ' ') { e.preventDefault(); go(); } });
  });
  svg.querySelectorAll('g.b[data-p]').forEach(g => {
    const go = () => select('p', g.dataset.p, 'schem');
    g.addEventListener('click', go);
    g.addEventListener('keydown', e => { if (e.key === 'Enter' || e.key === ' ') { e.preventDefault(); go(); } });
  });
  listeners.push(s => {
    const si = $('#schemInfo');
    if (!s) si.textContent = 'Bir kabloya ya da kutuya tıkla.';
    else {
      const w = WBY[s.id];
      si.innerHTML = (s.type === 'w'
        ? `<b>${s.id}</b> ${esc(wtitle(w))}: ${esc(w.mat)}, ${w.cutTxt}, ${esc(w.gec)}.`
        : `<b>${s.id}</b> ${esc(nameOf(s.id))}: ${esc(PBY[s.id].yer)}.`) + ' <a href="#uc-boyut">3D’de gör</a>';
    }
    svg.classList.toggle('has-sel', !!s && s.type === 'w');
    svg.querySelectorAll('g.w').forEach(g => g.classList.toggle('on', !!s && s.type === 'w' && (g.dataset.k === s.id || (s.id === 'K19' && g.dataset.k === 'K19'))));
    svg.querySelectorAll('g.b').forEach(g => g.classList.toggle('on', !!s && ((s.type === 'p' && g.dataset.p === s.id) || (s.type === 'w' && [WBY[s.id].f, WBY[s.id].t, WBY[s.id].t2].includes(g.dataset.p)))));
  });
  // zoom
  let z = 1;
  const setZ = v => { z = Math.max(.6, Math.min(2.4, v)); svg.style.minWidth = (1180 * z) + 'px'; svg.style.width = z === 1 ? '100%' : (1600 * z * .82) + 'px'; };
  const fit = () => { z = 1; svg.style.minWidth = '0'; svg.style.width = '100%'; };
  $('#zin').onclick = () => setZ(z * 1.25); $('#zout').onclick = () => setZ(z / 1.25); $('#zfit').onclick = fit;
}

/* ------------------------------------------------------------------ 3D */
const GROUPS = [
  {id:'govde',ad:'Alt gövde',m:/^(govde_on|govde_arka|alt_kapak)$/,def:1},
  {id:'kapak',ad:'Kapak',m:/^kapak_(on|arka)$/,def:1},
  {id:'kabin',ad:'Kabin, direk',m:/^(kabin|cam_|kamera_tabani|kamera_plakasi|lidar_diregi|tavan_rafi)/,def:1},
  {id:'tampon',ad:'Tamponlar',m:/^(tampon_|cizgi_sensoru|zemin_kolu|_lamba)/,def:1},
  {id:'teker',ad:'Tekerlek, çamurluk',m:/^(jant_|lastik_|kilit_halkasi|_gobek|camurluk)/,def:1},
  {id:'yuva',ad:'Kart yuvaları',m:/^(yuva_|esp32_kapagi|imu_tutucu|direnc_tutucu|tabla_)/,def:0},
  {id:'ust',ad:'Kabin ve tavan kartları',parts:['Kabin','Tavan','Kapak üstü'],def:0}
];
const UPPER = new Set(PARTS.filter(p => ['Kabin','Tavan','Kapak üstü'].includes(p.g)).map(p => p.id));
const MODES = ['Opak','Şeffaf','Gizli'];
const PARTCOL = {BT1:'#3d5a80',J1:'#e7b416',F1:'#202020',S1:'#202020',S2:'#c8302a',U1:'#1f5fa8',U2:'#1f5fa8',U3:'#b3322b',U4:'#b3322b',
  M1:'#9aa0a6',M2:'#9aa0a6',M3:'#9aa0a6',M4:'#9aa0a6',A1:'#e8e8e8',A3:'#2f7d55',RB:'#c9a227',IMU:'#2e6db4',A2:'#262626',LID:'#2a2a2a',CAM:'#2f7d55',
  T1:'#2f7d55',T2:'#2f7d55',T3:'#2f7d55',T4:'#2f7d55',T5:'#2f7d55',QTR:'#2f7d55',Z1:'#1f5fa8',Z2:'#1f5fa8',LK1:'#c9a227',SK1:'#c9a227',DP:'#f28c28',LA:'#2f7d55'};
const MESH2PART = Object.fromEntries(PARTS.filter(p => p.m).map(p => [p.m, p.id]));
MESH2PART['_pi5_fisi'] = 'A3';
const EXTRA_BOX = {LK1:[[-60,68,42],[30,20,4]],SK1:[[145.5,-40,74],[1.6,40,20]],LA:[[-30,74,170],[30,2,20]],DP:[[-110,5,44],[12,8,14],[-110,-5,44],[12,8,14]]};

if (!window.THREE || !THREE.OrbitControls) {
  $('#loading').textContent = '3D kitaplığı yüklenemedi. Aşağıdaki şema ve tablolar yine kullanılabilir.';
} else start3d();

function start3d() {
  const stage = $('#stage'), labelsEl = $('#labels'), tip = $('#tip');
  const renderer = new THREE.WebGLRenderer({antialias: true});
  renderer.setPixelRatio(Math.min(devicePixelRatio, 2));
  stage.prepend(renderer.domElement);
  renderer.domElement.setAttribute('aria-label', 'Rover\'ın döndürülebilir 3D modeli: kartlar ve kablo güzergâhları');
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
  ground.position.z = -.5; scene.add(ground);

  const groupMeshes = Object.fromEntries(GROUPS.map(g => [g.id, []]));
  const groupMode = Object.fromEntries(GROUPS.map(g => [g.id, g.def]));
  const partMeshes = {};               // id -> [mesh]
  const wireMeshes = {};               // k -> [mesh]
  const pickables = [];
  let needs = true;
  const req = () => { needs = true; };

  function theme() {
    const dark = matchMedia('(prefers-color-scheme: dark)').matches && document.documentElement.dataset.theme !== 'light' || document.documentElement.dataset.theme === 'dark';
    scene.background = new THREE.Color(dark ? 0x17191b : 0xf1f2f3);
    ground.material.color.set(dark ? 0xffffff : 0x000000);
    for (const g of GROUPS) if (!g.parts) for (const m of groupMeshes[g.id]) m.material.color.set(m.userData.base(dark));
    for (const k in wireMeshes) for (const m of wireMeshes[k]) m.material.color.set(css(m.userData.v) || '#888');
    req();
  }

  // views
  const VIEWS = [
    {ad:'Genel', pos:[520,430,420], tgt:[0,0,100], modes:{govde:1,kapak:1,kabin:1,tampon:1,teker:0,yuva:0,ust:0}},
    {ad:'Alt gövde', pos:[120,40,640], tgt:[0,0,60], modes:{govde:1,kapak:2,kabin:2,tampon:1,teker:1,yuva:1,ust:2}},
    {ad:'Kabin', pos:[300,260,420], tgt:[10,0,150], modes:{govde:1,kapak:1,kabin:1,tampon:1,teker:1,yuva:1,ust:0}},
    {ad:'Ön tampon', pos:[470,170,170], tgt:[150,0,60], modes:{govde:1,kapak:1,kabin:1,tampon:1,teker:1,yuva:0,ust:0}},
    {ad:'Arka', pos:[-480,-260,260], tgt:[-110,0,100], modes:{govde:1,kapak:1,kabin:1,tampon:1,teker:1,yuva:0,ust:0}},
    {ad:'Üstten', pos:[0.1,0,820], tgt:[0,0,60], modes:{govde:1,kapak:2,kabin:2,tampon:1,teker:1,yuva:1,ust:1}}
  ];
  $('#views').innerHTML = VIEWS.map((v, i) => `<button data-v="${i}" aria-pressed="${i === 0}">${v.ad}</button>`).join('');
  $('#views').querySelectorAll('button').forEach(b => b.onclick = () => { setView(+b.dataset.v); });
  function setView(i, instant) {
    const v = VIEWS[i];
    $('#views').querySelectorAll('button').forEach(b => b.setAttribute('aria-pressed', +b.dataset.v === i));
    Object.assign(groupMode, v.modes); applyModes(); renderLayers();
    const from = camera.position.clone(), to = new THREE.Vector3(...v.pos), t0 = controls.target.clone(), t1 = new THREE.Vector3(...v.tgt);
    if (instant || matchMedia('(prefers-reduced-motion: reduce)').matches) { camera.position.copy(to); controls.target.copy(t1); controls.update(); req(); return; }
    const T = performance.now();
    const step = now => { const a = Math.min(1, (now - T) / 600), e = a < .5 ? 2 * a * a : 1 - (-2 * a + 2) ** 2 / 2;
      camera.position.lerpVectors(from, to, e); controls.target.lerpVectors(t0, t1, e); controls.update(); req(); if (a < 1) requestAnimationFrame(step); };
    requestAnimationFrame(step);
  }
  function renderLayers() {
    $('#layers').innerHTML = GROUPS.map(g => `<span>${g.ad}</span><button data-g="${g.id}" aria-label="${g.ad}: ${MODES[groupMode[g.id]]}">${MODES[groupMode[g.id]]}</button>`).join('');
    $('#layers').querySelectorAll('button').forEach(b => b.onclick = () => { groupMode[b.dataset.g] = (groupMode[b.dataset.g] + 1) % 3; applyModes(); renderLayers(); });
  }
  function applyModes() {
    for (const g of GROUPS) if (!g.parts) for (const m of groupMeshes[g.id]) {
      const md = groupMode[g.id];
      m.visible = md !== 2;
      m.material.transparent = md === 1; m.material.opacity = md === 1 ? (g.id === 'teker' ? .35 : g.id === 'ust' ? .3 : .16) : 1;
      m.material.depthWrite = md !== 1;
    }
    if (typeof highlight === "function") highlight(sel); req();
  }
  renderLayers();

  // filters
  const catOn = Object.fromEntries(CATS.map(c => [c.id, true]));
  $('#filters').innerHTML = CATS.map(c => `<button data-c="${c.id}" aria-pressed="true">${c.b ? `<span class="sw pair" data-a="${CLS[c.a].v}" data-b="${CLS[c.b].v}"></span>` : `<span class="sw" data-c="${CLS[c.a].v}"></span>`}${c.ad}</button>`).join('');
  paint($('#filters'));
  $('#filters').querySelectorAll('button').forEach(b => b.onclick = () => { catOn[b.dataset.c] = !catOn[b.dataset.c]; b.setAttribute('aria-pressed', catOn[b.dataset.c]); wireVis(); });
  $('#showOpt').onchange = wireVis;
  function wireVis() {
    for (const w of W) for (const m of wireMeshes[w.k] || []) m.visible = catOn[w.cat] && (!w.opt || $('#showOpt').checked);
    req();
  }

  // wires
  function tube(pts, r, v, k) {
    const path = new THREE.CurvePath();
    const P = pts.map(p => new THREE.Vector3(...p));
    for (let i = 1; i < P.length; i++) path.add(new THREE.LineCurve3(P[i - 1], P[i]));
    const len = plen(pts);
    const geo = new THREE.TubeGeometry(path, Math.max(8, Math.round(len / 4)), r, 8, false);
    const mat = new THREE.MeshStandardMaterial({color: css(v) || '#888', roughness: .5, metalness: 0, transparent: true, opacity: 1});
    const m = new THREE.Mesh(geo, mat);
    m.userData = {k, v, kind: 'w'};
    return m;
  }
  const offs = [[.85,.85,.85],[-.85,-.85,-.85]];
  for (const w of W) {
    const arr = wireMeshes[w.k] = [];
    const r = w.n && w.n > 6 ? 2.4 : w.n ? 1.3 : (w.cat === 'guc' || w.cat === 'motor') ? 1.5 : w.cat === 'veri' ? 1.4 : 1.0;
    for (const pl of w.r) {
      if (w.p.length === 2) w.p.forEach((c, i) => arr.push(tube(pl.map(p => p.map((x, j) => x + offs[i][j] * (r + .3))), r, CLS[c].v, w.k)));
      else arr.push(tube(pl, r, CLS[w.p[0]].v, w.k));
    }
    if (w.opt) arr.forEach(m => { m.material.opacity = .55; });
    arr.forEach(m => { scene.add(m); pickables.push(m); });
  }
  // endpoints: small spheres at the start and end of each branch
  // extra boxes for parts without a mesh
  for (const [id, spec] of Object.entries(EXTRA_BOX)) {
    for (let i = 0; i < spec.length; i += 2) {
      const [c, s] = [spec[i], spec[i + 1]];
      const m = new THREE.Mesh(new THREE.BoxGeometry(...s), new THREE.MeshStandardMaterial({color: PARTCOL[id], roughness: .6}));
      m.position.set(...c); m.userData = {p: id, kind: 'p', col: PARTCOL[id]};
      scene.add(m); pickables.push(m); (partMeshes[id] = partMeshes[id] || []).push(m);
    }
  }

  // labels
  const labelEls = PARTS.map(p => {
    const el = document.createElement('div');
    el.className = 'lbl'; el.innerHTML = `<b>${p.id}</b>`; el.title = p.ad; el.dataset.full = p.ad;
    el.tabIndex = 0; el.setAttribute('role', 'button');
    el.onclick = () => select('p', p.id, '3d');
    el.onkeydown = e => { if (e.key === 'Enter' || e.key === ' ') { e.preventDefault(); select('p', p.id, '3d'); } };
    labelsEl.appendChild(el);
    return [p, el];
  });
  $('#showLabels').onchange = () => { labelsEl.style.display = $('#showLabels').checked ? '' : 'none'; req(); };
  const v3 = new THREE.Vector3();
  function placeLabels() {
    if (!$('#showLabels').checked) return;
    const w = stage.clientWidth, h = stage.clientHeight;
    for (const [p, el] of labelEls) {
      v3.set(...p.p).project(camera);
      const show = !(UPPER.has(p.id) && groupMode.ust === 2) && v3.z < 1 && Math.abs(v3.x) < 1.05 && Math.abs(v3.y) < 1.05 && (!sel || sel.type !== 'w' || [WBY[sel.id].f, WBY[sel.id].t, WBY[sel.id].t2].includes(p.id) || false);
      const dim = sel && sel.type === 'p' && sel.id !== p.id;
      el.style.display = show ? '' : 'none';
      el.style.opacity = dim ? .35 : 1;
      el.style.left = ((v3.x + 1) / 2 * w) + 'px'; el.style.top = ((1 - v3.y) / 2 * h) + 'px';
      const isSel = !!sel && ((sel.type === 'p' && sel.id === p.id) || (sel.type === 'w' && [WBY[sel.id].f, WBY[sel.id].t, WBY[sel.id].t2].includes(p.id)));
      el.innerHTML = isSel ? `<b>${p.id}</b> ${esc(p.ad)}` : `<b>${p.id}</b>`;
      el.classList.toggle('sel', !!sel && ((sel.type === 'p' && sel.id === p.id) || (sel.type === 'w' && [WBY[sel.id].f, WBY[sel.id].t, WBY[sel.id].t2].includes(p.id))));
    }
  }

  // highlight
  function highlight(s) {
    const wk = s && s.type === 'w' ? s.id : null;
    const pid = s && s.type === 'p' ? s.id : null;
    const ends = wk ? [WBY[wk].f, WBY[wk].t, WBY[wk].t2] : [];
    const pw = pid ? connOf(pid) : [];
    for (const w of W) for (const m of wireMeshes[w.k]) {
      const on = !s || w.k === wk || pw.includes(w.k);
      m.material.opacity = on ? (w.opt ? .55 : 1) : .12;
      m.material.emissive = new THREE.Color(w.k === wk ? 0x333333 : 0x000000);
      m.material.depthWrite = on;
    }
    for (const [id, ms] of Object.entries(partMeshes)) for (const m of ms) {
      const hit = id === pid || ends.includes(id);
      const ghost = UPPER.has(id) && groupMode.ust === 1;
      const op = s && !hit ? .2 : ghost ? .3 : 1;
      m.material.transparent = op < 1; m.material.opacity = op; m.material.depthWrite = op === 1;
      m.material.emissive = new THREE.Color(hit ? 0xffffff : 0x000000);
      m.material.emissiveIntensity = hit ? .22 : 0;
      if (UPPER.has(id)) m.visible = groupMode.ust !== 2 || hit;
    }
    req();
  }
  listeners.push(s => highlight(s));

  // picking
  const ray = new THREE.Raycaster(), ndc = new THREE.Vector2();
  function pick(e) {
    const r = renderer.domElement.getBoundingClientRect();
    ndc.set((e.clientX - r.left) / r.width * 2 - 1, -((e.clientY - r.top) / r.height) * 2 + 1);
    ray.setFromCamera(ndc, camera);
    const hits = ray.intersectObjects(pickables.filter(m => m.visible), false);
    return hits.length ? hits[0].object : null;
  }
  let down = null;
  renderer.domElement.addEventListener('pointerdown', e => { down = [e.clientX, e.clientY]; });
  renderer.domElement.addEventListener('pointerup', e => {
    if (!down || Math.hypot(e.clientX - down[0], e.clientY - down[1]) > 5) return;
    const o = pick(e);
    if (!o) { if (sel) select(sel.type, sel.id, '3d'); return; }
    if (o.userData.kind === 'w') select('w', o.userData.k, '3d'); else select('p', o.userData.p, '3d');
  });
  renderer.domElement.addEventListener('pointermove', e => {
    if (e.buttons) { tip.style.display = 'none'; return; }
    const o = pick(e);
    if (!o) { tip.style.display = 'none'; renderer.domElement.style.cursor = ''; return; }
    const r = stage.getBoundingClientRect();
    tip.textContent = o.userData.kind === 'w' ? `${o.userData.k} · ${wtitle(WBY[o.userData.k])}` : `${o.userData.p} · ${nameOf(o.userData.p)}`;
    tip.style.display = 'block'; tip.style.left = (e.clientX - r.left + 14) + 'px'; tip.style.top = (e.clientY - r.top + 10) + 'px';
    renderer.domElement.style.cursor = 'pointer';
  });
  renderer.domElement.addEventListener('pointerleave', () => { tip.style.display = 'none'; });

  // resize and loop
  const ro = new ResizeObserver(() => { const w = stage.clientWidth, h = stage.clientHeight; renderer.setSize(w, h, false); camera.aspect = w / h; camera.updateProjectionMatrix(); req(); });
  ro.observe(stage);
  controls.addEventListener('change', req);
  (function loop() { requestAnimationFrame(loop); if (controls.update() || needs) { renderer.render(scene, camera); placeLabels(); needs = false; } })();
  const mo = new MutationObserver(theme); mo.observe(document.documentElement, {attributes: true, attributeFilter: ['data-theme']});
  matchMedia('(prefers-color-scheme: dark)').addEventListener('change', theme);
  setView(0, true);

  // model
  (async () => {
    const lo = $('#loading');
    try {
      const meta = await (await fetch('files/baglanti-model.json')).json();
      const res = await fetch('files/baglanti-model.bin');
      const total = +res.headers.get('Content-Length') || 0, reader = res.body.getReader(), chunks = [];
      let got = 0;
      for (;;) { const {done, value} = await reader.read(); if (done) break; chunks.push(value); got += value.length;
        lo.textContent = `3D model yükleniyor… ${(got / 1e6).toFixed(1)}${total ? ' / ' + (total / 1e6).toFixed(1) : ''} MB`; }
      const buf = new Uint8Array(got); let o = 0; for (const c of chunks) { buf.set(c, o); o += c.length; }
      const ab = buf.buffer;
      const dark = () => document.documentElement.dataset.theme === 'dark' || (document.documentElement.dataset.theme !== 'light' && matchMedia('(prefers-color-scheme: dark)').matches);
      for (const e of meta) {
        const pos = new Int16Array(ab, e.p, e.v * 3), f = new Float32Array(e.v * 3);
        for (let i = 0; i < f.length; i++) f[i] = pos[i] / 100;
        const idx = e.b ? new Uint32Array(ab, e.i, e.t * 3) : new Uint16Array(ab, e.i, e.t * 3);
        let geo = new THREE.BufferGeometry();
        geo.setAttribute('position', new THREE.BufferAttribute(f, 3)); geo.setIndex(new THREE.BufferAttribute(idx, 1));
        geo = geo.toNonIndexed(); geo.computeVertexNormals();
        const pid = MESH2PART[e.n];
        const grp = pid ? null : GROUPS.find(g => g.m.test(e.n));
        let colFn;
        if (pid) colFn = () => PARTCOL[pid];
        else if (/^lastik_/.test(e.n)) colFn = d => d ? '#3a3a3a' : '#2b2b2b';
        else if (/^cam_/.test(e.n)) colFn = () => '#9cc7e6';
        else if (/^_lamba/.test(e.n)) colFn = () => '#f2eedc';
        else if (grp && grp.id === 'yuva') colFn = d => d ? '#6d7680' : '#7d868f';
        else if (grp && grp.id === 'teker') colFn = d => d ? '#5d646b' : '#8b939b';
        else colFn = d => d ? '#a7b0b8' : '#9aa3ab';
        const mat = new THREE.MeshStandardMaterial({color: colFn(dark()), roughness: .75, metalness: 0, side: THREE.DoubleSide, flatShading: false});
        const m = new THREE.Mesh(geo, mat);
        m.userData = {n: e.n, base: colFn};
        if (pid) { m.userData.kind = 'p'; m.userData.p = pid; pickables.push(m); (partMeshes[pid] = partMeshes[pid] || []).push(m); }
        else if (grp) groupMeshes[grp.id].push(m);
        scene.add(m);
      }
      applyModes(); theme(); highlight(sel);
      lo.remove();
    } catch (err) {
      lo.textContent = '3D model yüklenemedi (' + err.message + '). Kablolar yine de görünüyor; aşağıdaki şema ve tablolar tam.';
      theme();
    }
  })();
}
}
