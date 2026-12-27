'use strict';
/* Everything the car's pages know about the car, in one place: the boards and where they sit (mm, x forward, y left, z up,
   from mechanical/cikti), every wire with its route, the STM32's pins (as firmware/stm32/board/board.c has them; uret.js
   --kontrol compares the two), the holes the wires pass. arac-3d.js draws it, the pages show it. */
const ARAC = {
CLS: {
  g12:{ad:'+12 V',v:'--c12'}, gnd:{ad:'GND',v:'--cgnd'}, mot:{ad:'Motor',v:'--cmot'}, mot2:{ad:'Motor −',v:'--cmot'},
  v5:{ad:'5 V',v:'--c5'}, en:{ad:'EN · acil stop',v:'--cen'}, pwm:{ad:'PWM',v:'--cpwm'}, uart:{ad:'UART',v:'--cuart'},
  sen:{ad:'Sensör · I²C',v:'--csen'}, dat:{ad:'USB · kamera · LiDAR',v:'--cdat'}
},
CATS: [
  {id:'guc',ad:'Güç 12 V',a:'g12',b:'gnd'},{id:'motor',ad:'Motor',a:'mot',b:'mot'},{id:'lojik',ad:'5 V besleme',a:'v5',b:'gnd'},
  {id:'en',ad:'Acil stop · EN',a:'en'},{id:'pwm',ad:'PWM',a:'pwm'},{id:'uart',ad:'UART',a:'uart'},{id:'sensor',ad:'Sensör',a:'sen'},{id:'veri',ad:'USB · kamera',a:'dat'}
],

// Components. p: anchor for the 3D label (mm, CAD axes: x forward, y left, z up)
PARTS: [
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
  {id:'A1',ad:'STM32F407 Discovery',m:'_stm32',p:[70,-10,170],g:'Kabin',yer:'Kabin, ön',tut:'yuva_stm32',vida:'Yuva 4 × M3 × 10, somun kapağın altında',not:'Jumperlar alttaki uzun pinlere; önce jumperları tak, sonra kartı bastır'},
  {id:'A3',ad:'Raspberry Pi 5',m:'_pi5',p:[-46,4,177],g:'Kabin',yer:'Kabin, arka yarı',tut:'yuva_pi5',vida:'Yuva 4 × M3 × 10 + somun; kart mandalla',not:'USB ve Ethernet öne, USB-C sağa, 40 pin sola'},
  {id:'RB',ad:'10 kΩ kartı (5 pull-down)',m:'_direnc_karti',p:[106.5,58,143],g:'Kabin',yer:'Kabin, sol ön; IMU\'nun önü',tut:'direnc_tutucu',vida:'2 × M3 × 12, kart + tutucu + kapak, somun altta',not:'4 PWM hattı ve EN hattı, her biri 10 kΩ ile GND\'ye'},
  {id:'IMU',ad:'IMU GY-87',m:'_imu',p:[70,58,138],g:'Kabin',yer:'Kabin, STM32\'nin solu',tut:'imu_tutucu',vida:'Tutucu 2 × M3 × 8 + somun; kart çift taraflı bantla',not:'Tutucudaki ok öne bakmalı'},
  {id:'LA',ad:'LiDAR USB adaptörü',m:null,p:[-30,72,178],g:'Kabin',yer:'Kabin içi, sol duvar',tut:'—',vida:'Çift taraflı köpük bant',not:'C1\'in paketinden çıkar',yeni:1},
  {id:'A2',ad:'ESP32 DevKit V1',m:'_esp32',p:[-121.5,22,160],g:'Kapak üstü',yer:'Kabinin arkasında, kapağın üstünde',tut:'yuva_esp32 + esp32_kapagi',vida:'Yuva 2 × M3 × 10 + somun; kapak 4 × M3 × 12, yuvaya diş açar',not:'Anten acil stopa, USB sola. Teller altındaki açıklıktan gövdeye iner'},
  {id:'LID',ad:'RPLIDAR C1',m:'_lidar',p:[-45,0,270],g:'Tavan',yer:'Direğin tepesi',tut:'lidar_diregi',vida:'4 × M2.5 × 10, alttan',not:'Kablo direğin içinden kabine iner'},
  {id:'CAM',ad:'Camera Module 3 NoIR',m:'_kamera',p:[82,0,236],g:'Tavan',yer:'Tavanın önü, eğik plakada',tut:'kamera_tabani + kamera_plakasi',vida:'Kart 4 × M2 × 6; taban 3 × M3 × 10; eksen M3 × 40 + fiberli somun',not:'Ters takılı; görüntüyü yazılımda 180° çevir'},
  {id:'T1',ad:'VL53L1X sol köşe (45°)',m:'_tof_kose_sol',p:[164,70,78],g:'Ön tampon',yer:'Ön tampon, sol köşe kapsülü',tut:'tampon_on',vida:'2 × M2 × 6',not:'XSHUT → PE11'},
  {id:'T2',ad:'VL53L1X sol (30°)',m:'_tof_sol',p:[165,28,80],g:'Ön tampon',yer:'Ön tampon, sol',tut:'tampon_on',vida:'2 × M2 × 6',not:'XSHUT → PE10'},
  {id:'T3',ad:'VL53L1X orta (0°)',m:'_tof_orta',p:[163,0,80],g:'Ön tampon',yer:'Ön tampon, orta',tut:'tampon_on',vida:'2 × M2 × 6',not:'XSHUT → PE9'},
  {id:'T4',ad:'VL53L1X sağ (30°)',m:'_tof_sag',p:[165,-28,80],g:'Ön tampon',yer:'Ön tampon, sağ',tut:'tampon_on',vida:'2 × M2 × 6',not:'XSHUT → PE8'},
  {id:'T5',ad:'VL53L1X sağ köşe (45°)',m:'_tof_kose_sag',p:[164,-70,78],g:'Ön tampon',yer:'Ön tampon, sağ köşe kapsülü',tut:'tampon_on',vida:'2 × M2 × 6',not:'XSHUT → PE7'},
  {id:'QTR',ad:'QTR-8RC çizgi sensörü',m:'_qtr8rc',p:[166,0,14],g:'Ön tampon',yer:'Ön tamponun altı, yerden ~5 mm',tut:'cizgi_sensoru_tutucu',vida:'2 × M2 × 6',not:'3,3 V ile beslenir: kartın 3,3 V köprüsünü lehimle kapat. Yalnız 1, 3, 6 ve 8. gözler bağlı. LEDON boşta, LED\'ler hep açık'},
  {id:'Z1',ad:'FC-51 zemin sensörü, sol',m:'_zemin_sol',p:[170,130,70],g:'Ön tampon',yer:'Sol ön tekerleğin önü, yere bakıyor',tut:'zemin_kolu_sol',vida:'Kol tampon tabanına 2 × M3 × 10',not:'3,3 V ile beslenir. OUT → PE13. Vidasıyla ayarla: zeminde ışığı yansın, 3 cm yükselince sönsün'},
  {id:'Z2',ad:'FC-51 zemin sensörü, sağ',m:'_zemin_sag',p:[170,-130,70],g:'Ön tampon',yer:'Sağ ön tekerleğin önü, yere bakıyor',tut:'zemin_kolu_sag',vida:'Kol tampon tabanına 2 × M3 × 10',not:'3,3 V ile beslenir. OUT → PE12'}
],

// Wires. p: conductor classes; r: route (list of polylines, mm). kap: passes the lid. n: conductors in a bundle
W: [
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
],

PINS: [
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
],

HOLES: [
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
],

NEW: [
  '<b>SK1 sensör kartı.</b> Beş ToF, QTR ve iki FC-51 alt gövdenin önündeki küçük bir karta lehimleniyor. STM32\'ye 30\'dan fazla ayrı jumper yerine tek bir 15 damarlı şerit kablo (K32) gidiyor.',
  '<b>Dağıtım noktası iki Wago 221-415.</b> +12 V\'a ve GND\'ye beşer giriş: biri gelen, dördü giden çift.',
  '<b>EN pull-down kabine taşındı.</b> Önceki PDF\'te LK1\'deydi; artık RB kartında, PWM pull-down\'larıyla birlikte.',
  '<b>Pi gücü klemens değil USB-C.</b> Pi artık kitsiz; XL4016\'dan ucu açık USB-C kablosuyla.'
],

MATS: [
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
],
GROUPS: [
  {id:'govde',ad:'Alt gövde',m:/^(govde_on|govde_arka|alt_kapak)$/,def:1},
  {id:'kapak',ad:'Kapak',m:/^kapak_(on|arka)$/,def:1},
  {id:'kabin',ad:'Kabin, direk',m:/^(kabin|cam_|kamera_tabani|kamera_plakasi|lidar_diregi|tavan_rafi)/,def:1},
  {id:'tampon',ad:'Tamponlar',m:/^(tampon_|cizgi_sensoru|zemin_kolu|_lamba)/,def:1},
  {id:'teker',ad:'Tekerlek, çamurluk',m:/^(jant_|lastik_|kilit_halkasi|_gobek|camurluk)/,def:1},
  {id:'yuva',ad:'Kart yuvaları',m:/^(yuva_|esp32_kapagi|imu_tutucu|direnc_tutucu|tabla_)/,def:0},
  {id:'ust',ad:'Kabin ve tavan kartları',parts:['Kabin','Tavan','Kapak üstü'],def:0}
],
MODES: ['Opak','Şeffaf','Gizli'],
PARTCOL: {BT1:'#3d5a80',J1:'#e7b416',F1:'#202020',S1:'#202020',S2:'#c8302a',U1:'#1f5fa8',U2:'#1f5fa8',U3:'#b3322b',U4:'#b3322b',
  M1:'#9aa0a6',M2:'#9aa0a6',M3:'#9aa0a6',M4:'#9aa0a6',A1:'#e8e8e8',A3:'#2f7d55',RB:'#c9a227',IMU:'#2e6db4',A2:'#262626',LID:'#2a2a2a',CAM:'#2f7d55',
  T1:'#2f7d55',T2:'#2f7d55',T3:'#2f7d55',T4:'#2f7d55',T5:'#2f7d55',QTR:'#2f7d55',Z1:'#1f5fa8',Z2:'#1f5fa8',LK1:'#c9a227',SK1:'#c9a227',DP:'#f28c28',LA:'#2f7d55'},
EXTRA_BOX: {LK1:[[-60,68,42],[30,20,4]],SK1:[[145.5,-40,74],[1.6,40,20]],LA:[[-30,74,170],[30,2,20]],DP:[[-110,5,44],[12,8,14],[-110,-5,44],[12,8,14]]},
VIEWS: [
  {ad:'Genel', pos:[520,430,420], tgt:[0,0,100], modes:{govde:1,kapak:1,kabin:1,tampon:1,teker:0,yuva:0,ust:0}},
  {ad:'Alt gövde', pos:[120,40,640], tgt:[0,0,60], modes:{govde:1,kapak:2,kabin:2,tampon:1,teker:1,yuva:1,ust:2}},
  {ad:'Kabin', pos:[300,260,420], tgt:[10,0,150], modes:{govde:1,kapak:1,kabin:1,tampon:1,teker:1,yuva:1,ust:0}},
  {ad:'Ön tampon', pos:[470,170,170], tgt:[150,0,60], modes:{govde:1,kapak:1,kabin:1,tampon:1,teker:1,yuva:0,ust:0}},
  {ad:'Arka', pos:[-480,-260,260], tgt:[-110,0,100], modes:{govde:1,kapak:1,kabin:1,tampon:1,teker:1,yuva:0,ust:0}},
  {ad:'Üstten', pos:[0.1,0,820], tgt:[0,0,60], modes:{govde:1,kapak:2,kabin:2,tampon:1,teker:1,yuva:1,ust:1}}
]
};
{
  const A = ARAC;
  A.UPPER = new Set(A.PARTS.filter(p => ['Kabin','Tavan','Kapak üstü'].includes(p.g)).map(p => p.id));
  A.MESH2PART = Object.fromEntries(A.PARTS.filter(p => p.m).map(p => [p.m, p.id]));
  A.MESH2PART['_pi5_fisi'] = 'A3';
  A.PBY = Object.fromEntries(A.PARTS.map(p => [p.id, p]));
  A.WBY = Object.fromEntries(A.W.map(w => [w.k, w]));
  A.plen = pl => pl.reduce((s, p, i) => i ? s + Math.hypot(p[0]-pl[i-1][0], p[1]-pl[i-1][1], p[2]-pl[i-1][2]) : 0, 0);
  for (const w of A.W) {                 // cut length: route + 15 %, 5 cm slack, 15 cm more through the lid; whole 5 cm up
    const branches = w.r.map(A.plen);
    w.mm = Math.max(...branches);
    w.cuts = branches.map(b => Math.ceil((b * 1.15 + 50 + (w.kap ? 150 : 0)) / 50) * 5);
    w.cut = Math.max(...w.cuts);
    w.total = w.cuts.reduce((a, b) => a + b, 0);
    w.cutTxt = w.cuts.length === 1 ? `${w.cuts[0]} cm` : w.cuts.every(c => c === w.cuts[0]) ? `${w.cuts.length} × ${w.cuts[0]} cm` : w.cuts.join(' + ') + ' cm';
  }
  A.nameOf = id => A.PBY[id] ? A.PBY[id].ad : id;
  A.wtitle = w => `${w.f} → ${w.t2 ? w.t + ' → ' + w.t2 : w.t}`;
  A.ends = k => { const w = A.WBY[k]; return w ? [w.f, w.t, w.t2].filter(Boolean) : []; };
  A.connOf = id => A.W.filter(w => w.f === id || w.t === id || w.t2 === id).map(w => w.k);
}
