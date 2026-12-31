# Kumanda

Rover'ın fiziksel kumandası. RC verici tarzında: iki endüstriyel joystick
(JH-D202X-R2), ortada 2,8" renkli ekran. Kontrolleri şunlar: uzun kollu metal
toggle anahtarlar, kapaklı bir otonom anahtarı, menü düğmesi, dört metal tuş ve
korumalı kırmızı stop butonu. Ayrıca sekiz LED'li RGB ışık çubuğu, iki titreşim
motoru ve buzzer var. Tutamakların her birinde bir 18650 pil duruyor.

Model: [`kumanda/kumanda.py`](../kumanda/kumanda.py). Baskı dosyaları
`kumanda/baski/`, görseller `kumanda/gorseller/` klasöründe.

Durum: tasarım. Joystick'ler geldi (29.12.2026), öbür parçalar alınmadı; basılmaya başlanıyor. Yazılım yazıldı ve bilgisayarda sınandı
([`firmware/controller`](../firmware/controller/)), kartta denenmedi.
Ekranın ölçüleri üreticinin çiziminden (LCDWIKI MSP2807_Size), ESP32-S3
kartınınki Espressif'in çiziminden alındı. Joystick'in panel deliği, vida
aralığı ve gövde ölçüsü satıcı sayfalarından. `kumanda.py`'de `!!` ile
işaretli birkaç değer hiçbir kaynakta yok; bunlar aşağıda "Bilinen sınırlar"da.

![Önden](../kumanda/gorseller/2_on_yakin.png)

## Kontroller

| Kontrol | Yer | Görev |
|---|---|---|
| Sol joystick | sol alt | gaz (ileri / geri); tank modunda sol palet |
| Sağ joystick | sağ alt | direksiyon; tank modunda sağ palet |
| HIZ (3 konum) | sol üst | yavaş / orta / hızlı: en yüksek hızın %30 / %60 / %100'ü |
| FAR (2 konum) | sol, ikinci | farlar (prototip 03 lambaları) |
| MOD (3 konum) | sağ üst | MANUEL / YARDIMLI / OTONOM |
| TANK (2 konum) | sağ, ikinci | karışım: araba (gaz + direksiyon) ya da tank (iki çubuk iki taraf) |
| OTONOM (kapaklı anahtar) | ekranın solu | otonomiyi kurar; kırmızı kapağı kaldırmadan açılmaz |
| Menü düğmesi (enkoder) | ekranın sağı | ekran menüsü: çevir, bas |
| 4 metal tuş | ekranın altı, soldan sağa | sol sinyal, dörtlü flaşör, korna, sağ sinyal |
| STOP (kırmızı, kalıcı) | ortada, altta, koruma halkasının içinde | rover'ı durdurur ve kilitler; tekrar basınca bırakılır |
| I/O (alt kenar) | sol alt kenar | kumandayı açar ve kapatır |
| USB (alt kenar) | sağ alt kenar | pil şarjı (USB-C) |

YARDIMLI mod: araç elle sürülür ama öndeki ToF sensörleri 20 cm'den yakın bir
engel görürse ileri gitmez (rover'da 2. aşama gerekir).

## Öncelik

Rover'a birden fazla kaynak komut verebilir. STM32 hangisini dinleyeceğine bu
sırayla karar verir; üstteki her zaman kazanır:

1. **Rover'daki acil stop (mantar buton).** Donanımda, sürücülerin EN hattını
   keser. Yazılım ne derse desin motorlar durur.
2. **Kumandadaki STOP.** Basılı olduğu sürece her pakette "dur" gider. STM32
   durur ve kilitlenir. Kilidi açmak için iki koşul gerekir: STOP çevrilip
   bırakılmış olmalı ve iki çubuk da ortada olmalı. Böylece araç, çubuk bir
   yöne itilmişken birden kalkmaz.
3. **Bağlantı bekçisi.** Kumandadan geçerli paket gelmezse rover durur;
   ayrıntısı aşağıda.
4. **Elle sürüş.** MOD = MANUEL ya da YARDIMLI iken çubuklar sürer. MOD =
   OTONOM iken bile çubuklardan biri %20'den fazla itilirse otonomi o anda
   bırakılır ve araç çubukları izler. Otonomiye dönmek için OTONOM anahtarı
   kapatılıp yeniden açılmalı. Elle müdahale her zaman bir hareketle mümkün.
5. **Otonom (Pi).** Ancak üç koşul birlikte sağlanınca çalışır: MOD = OTONOM,
   OTONOM anahtarı açık ve kumanda bağlı. Kumanda, otonom sürüşte de "ölü adam"
   görevi görüyor: kumanda giderse otonomi de durur. Pi'nin komutları 300
   ms'den eskiyse araç durur.
6. **Telefon sayfası.** Sadece kumanda kapalıyken (1 saniyeden uzun süredir
   paket gelmiyorsa) dinlenir. Kumanda açılınca söz hemen kumandaya geçer.

## Bağlantı koparsa

Seçim: **durur, kendiliğinden kalkmaz.** STM32 sürümü bağlantı kopunca son
komutu uygulamaya devam ediyordu. Bu, 4 kg'lık ve kendi başına dolaşan bir
araç için kabul edilemez. FPGA sürümündeki gibi davranılacak, birkaç eklemeyle:

- **Tespit:** kumanda saniyede 50 paket gönderir (20 ms'de bir). Rover 300 ms
  boyunca geçerli paket almazsa (yaklaşık 15 paket) bağlantıyı kopmuş sayar.
  Sıra numarası ilerlemeyen ya da sağlama toplamı tutmayan paket sayılmaz.
- **Rover:** motorlar 150 ms içinde rampayla sıfıra iner (0,35 m/s'de
  savrulmadan durur). Dörtlü flaşörler yanar. Durum BAĞLANTI YOK olur. Otonom
  moddaysa otonomi de bırakılır.
- **Kumanda:** ekran kırmızı "BAĞLANTI YOK" gösterir, ışık çubuğu kırmızı
  yanıp söner, iki titreşim motoru üç kısa darbe verir, buzzer iki kez bipler.
- **Geri gelince:** paketler yeniden gelmeye başlasa bile araç kalkmaz.
  Çubuklar 0,5 saniye boyunca ortada durmalı; ancak ondan sonra elle sürüş
  geri gelir. Otonomi kendiliğinden geri gelmez; OTONOM anahtarı kapatılıp
  yeniden açılmalı.
- **Açılışta:** rover, kumandadan çubuklar ortada, STOP bırakılmış ve MOD =
  MANUEL olan bir paket alana kadar hiç hareket etmez.
- **Kumanda pili:** 3,4 V'ta ekranda uyarı ve kısa titreşim. 3,2 V'ta "PİL
  BİTİYOR" uyarısı çıkar; bundan sonra pil biterse yukarıdaki bağlantı kopma
  kuralı devreye girer ve rover durur.

## Radyo ve protokol

- **ESP-NOW**, kumanda ile rover'daki ESP32 arasında. Bluetooth Classic'ten
  daha hızlı bağlanıyor, gecikmesi daha düşük, menzili daha uzun ve iki yönlü.
  Rover'daki ESP32 böylece kalıcı **radyo köprüsü** oluyor: sadece paketi
  denetleyip STM32'ye aktarıyor, motorlara karışmıyor. Bu, radyo ile gerçek
  zamanlı kontrolü ayırma ilkesiyle aynı. Kumandadaki ESP32-S3 N16R8'in anteni
  kartın üstünde. Kutu plastik olduğu için sinyal geçer, ama anten ucu metal
  bir şeye (ekranın arkası, piller) yakın durmamalı. Menzil yetmezse harici
  antenli (u.FL) bir kart ve üst kenara bir SMA anten eklenebilir.
- **Kumanda → rover (50 Hz):** sıra numarası, dört çubuk ekseni (−1000…1000),
  anahtar konumları, tuşlar, STOP, CRC-16. Rover'daki ESP32 bunu STM32'ye
  satır olarak iletir:
  `K,<sıra>,<sol_x>,<sol_y>,<sağ_x>,<sağ_y>,<anahtarlar>,<tuşlar>*<crc>\n`.
  Karışım (araba / tank) ve hız sınırı STM32'de yapılır, FPGA sürümündeki
  `diff_mixer` gibi. Satırların tam biçimi aşağıda.
- **Rover → kumanda (10 Hz):** batarya gerilimi, durum (MANUEL / YARDIMLI /
  OTONOM / DURDU / BAĞLANTI YOK / ACİL STOP), beş ToF mesafesi, Pi bağlı mı.
  Sinyal gücünü kumanda kendi ölçer.
- **Eşleştirme yok:** iki taraf da sabit bir adres kullanır ve paketleri ortak
  `RADIO_KEY` ile şifreler. Anahtar iki taraftaki `config.h`'ye elle yazılır.
- Eski `x,y` satırı yeni STM32 yazılımında yok.

### STM32'nin seri satırları

Yazılım: [`firmware/stm32`](../firmware/stm32/). Bütün satırlar `<harf>,<sayılar>*<crc>\n` biçiminde, 115200
baud. CRC-16/CCITT-FALSE, `*`'dan önceki her karakter üzerinden, dört büyük onaltılık hane. Bir alanı eksik,
fazla ya da sınır dışı olan satır tümüyle atılır.

| Satır | Yön | Alanlar |
|---|---|---|
| `K` | kumanda (ESP32) → STM32 | sıra, sol_x, sol_y, sağ_x, sağ_y (−1000…1000; sağ ve yukarı artı), anahtarlar, tuşlar |
| `T` | telefon sayfası (ESP32) → STM32 | sıra, gaz, direksiyon (−1000…1000), hız (0–2) |
| `P` | Raspberry Pi → STM32 | sıra, sol, sağ (−1000…1000, tam hızın binde biri) |
| `S` | STM32 → ESP32 ve Pi, 10 Hz | sıra, durum, sol, sağ, Pi bağlı mı (0/1), kumandanın hız sınırı (300, 600, 1000), batarya (mV; 0 = ölçülmüyor) |
| `D` | STM32 → Pi (20 Hz) ve ESP32 (10 Hz) | sıra, sonra sağdan sola beş mesafe (mm): −45°, −30°, 0°, 30°, 45°. 9999 = menzilde (yaklaşık 1,3 m) bir şey yok, **−1 = sensör çalışmıyor** |
| `F` | STM32 → Pi, 20 Hz ve değişince hemen | sıra, sağ köşe, orta, sol köşe: 1 = zemin var, **0 = zemin yok**, −1 = sensör yok ya da henüz zemin görmedi |
| `G` | STM32 → Pi, 50 Hz | sıra, dönüş hızı (binde bir rad/s, sola artı). Jiroskop susarsa satır da kesilir |

- **Anahtarlar:** bit 0–1 HIZ (0 yavaş, 1 orta, 2 hızlı), 2 FAR, 3–4 MOD (0 MANUEL, 1 YARDIMLI, 2 OTONOM),
  5 TANK, 6 OTONOM anahtarı, 7 STOP.
- **Tuşlar:** bit 0 sol sinyal, 1 dörtlü, 2 korna, 3 sağ sinyal. (Lambalar gelene kadar kullanılmıyor.)
- **Durum:** 0 bekliyor (çubukları bırak), 1 MANUEL, 2 YARDIMLI, 3 OTONOM, 4 telefon, 5 DURDU,
  6 BAĞLANTI YOK, 7 ACİL STOP.
- **Köprü bir satırı yalnızca bir kez iletir.** Aynı sıra numarası ikinci kez gelirse sayılmaz.

Yazarken netleştirilen kurallar (yukarıda açık kalan yerlerde güvenli taraf seçildi):

- **Kumanda kapanıp açılırsa** sıra numarası sıfırdan başlar. Bağlantı kopuk sayıldıktan sonra yeni numara
  kabul edilir, ama ilk paket sadece başlangıcı belirler; ikincisi ondan ileri olmalıdır.
- **STOP ve acil stop bırakılınca** da çubuklar 0,5 saniye ortada durmalı. "Ortada" ±60 demek (binde).
- **Otonomi, OTONOM anahtarı açıldığı anda** her şey hazırsa başlar: MOD = OTONOM, kilit yok, Pi komut
  gönderiyor. Biri eksikse anahtar kapatılıp yeniden açılmalı.
- **Pi susarsa** (300 ms) araç durur ve otonomi bırakılır. Pi geri gelse de kendiliğinden sürmez.
- **HIZ anahtarı otonomide üst sınırdır:** Pi'nin komutu sınırı aşarsa iki taraf aynı oranda küçülür.
- **Zemin biterse** (merdiven) OTONOM, YARDIMLI ve telefon sürüşünde hiçbir tekerlek ileri dönmez, geri gidilebilir. Duruş rampasızdır:
  sensörlerden ön tekerleğe 5 cm var. MANUEL'de bu koruma yoktur.
- **YARDIMLI modda** ileri bakan üç sensör (−30°, 0°, 30°) sayılır. Biri bile çalışmıyorsa araç ileri gitmez; olmayan
  korumayı varmış gibi göstermez.
- **Cevap vermeyen sensör** kapatılıp yeniden başlatılır, saniyede bir, düzelene kadar. Bu sırada sürüş kararları
  beklemez; ölçüsü "engel yok" değil "bilinmiyor" sayılır.
- **Telefon,** kumanda hiç açılmamışken de kullanılabilir, ama önce onun da 0,5 saniye bırakılması gerekir.
  Kumandadan STOP'a basılıp kumanda kapatıldıysa telefon sürmez; durum 6 değil 5 (DURDU) olur ki telefon nedenini
  gösterebilsin.

## Ekran, ışık, titreşim, ses

Ekranda (240 × 320, yatay):

- **Üst şerit:** mod, iki pil (rover ve kumanda), sinyal gücü.
- **Orta:** beş ToF sensörünün radar görünümü. Aracın önünde beş dilim var;
  her biri yeşilden kırmızıya renk değiştiriyor ve santimetre yazıyor. Araç
  sürülemiyorsa burada nedeni ve ne yapılacağı yazar.
- **Alt şerit:** hız seviyesi, karışım (araba / tank), lambalar.
- **Menü (düğmeye basınca):** çubuk kalibrasyonu, ekran parlaklığı, titreşim
  açık/kapalı, ses açık/kapalı.

| Olay | Işık çubuğu | Titreşim | Buzzer |
|---|---|---|---|
| Açılış, bağlanıyor | maviyle soldan sağa tarama | — | kısa melodi |
| Bağlandı | 1 s yeşil, sonra moda göre | bir kısa | bir bip |
| MANUEL / YARDIMLI / OTONOM | beyaz / camgöbeği / mor | — | — |
| Engel yaklaşıyor (< 40 cm) | turuncu | mesafe azaldıkça sıklaşan darbe | — |
| Engel çok yakın (< 20 cm) | kırmızı | sürekli | hızlı bip |
| Sinyal | sarı, o tarafta yanıp söner | — | tık tık |
| STOP basıldı | kırmızı, sabit | bir uzun | uzun bip |
| Bağlantı yok | kırmızı, yanıp söner | üç kısa | iki bip |
| Kumanda pili düşük | turuncu, yavaş nefes | — | — |

Işık çubuğunun parlaklığı yazılımda %20 ile sınırlı. Sekiz LED tam beyazda
0,5 A çekiyor; bu, pili boşuna tüketir ve karanlıkta göz alır.

## Elektronik

```
18650 x2 (paralel, tutamaklarda) ─ TP4056 USB-C (korumalı) ─ I/O anahtarı ─ MT3608 → 5 V
5 V ─┬─ ESP32-S3 N16R8 (5V pini) ── 3,3 V → 2 × PCF8574, enkoder, joystick'ler
     ├─ TFT (VCC), WS2812 çubuğu
     ├─ titreşim motorları (AO3400 ile, diyotlu)
     └─ buzzer (pasif, transistörle)
```

- İki hücre paralel bağlanacağı için **aynı model ve aynı şarj seviyesinde**
  olmalı. Birleştirmeden önce gerilimler 0,05 V içinde olmalı. Hücreler lehim
  tırnaklı alınacak, hücreye doğrudan lehim yapılmayacak.
- Tüm anahtarlar ve tuşlar iki PCF8574 modülüne bağlanıyor (aynı I²C hattı,
  adres 0x20 ve 0x21; adres köprüsünü ikincisinde değiştir). STOP butonu ise
  doğrudan ESP32'ye gidiyor: güvenlik sinyali araya başka bir çip girmeden
  okunmalı.
- STOP butonu (Robotistan'daki 16 mm kırmızı kalıcı buton) büyük ihtimalle NO
  kontaklı: basınca kapanır. ESP32 girişi dahili pull-up ile okur, LOW = dur.
  Bu durumda kablo koparsa kumanda bunu fark etmez; bağlantı bekçisi yine
  korur. Kablo kopmasını da yakalamak istersen NC kontaklı mantar buton al
  (Direnc.net Drn956, kafa 27 mm, koruma halkasına sığar).
- Joystick'ler 5 kΩ potansiyometre: orta bacak çıkış, kenar bacaklar 3,3 V ve
  GND. Ters dönüyorsa kenar bacakları yer değiştir ya da yazılımda çevir.
- Pil gerilimi 100 k / 100 k bölücüyle ölçülüyor.

Önerilen pin planı (ESP32-S3 N16R8; GPIO 35–37 sekiz hatlı PSRAM'de, 0/3/45/46
strapping, 19/20 USB, 43/44 UART0 olduğu için bunlar kullanılmıyor):

| GPIO | Bağlantı | GPIO | Bağlantı |
|---|---|---|---|
| 1 | sol joystick X (ADC1) | 11 | TFT MOSI |
| 2 | sol joystick Y (ADC1) | 12 | TFT SCK |
| 4 | sağ joystick X (ADC1) | 15 / 16 | I²C SDA / SCL (iki PCF8574) |
| 5 | sağ joystick Y (ADC1) | 17 / 18 / 21 | enkoder A / B / buton |
| 6 | pil gerilimi (ADC1) | 38 | STOP (NC, dahili pull-up) |
| 7 | TFT arka ışık (PWM) | 39 / 40 | titreşim sol / sağ |
| 8 | TFT RST | 41 | buzzer (PWM) |
| 9 | TFT DC | 42 | WS2812 veri |
| 10 | TFT CS | 13, 14, 47, 48 | boş (14: PCF8574 kesmesi için) |

PCF8574 0x20: P0–1 HIZ, P2 FAR, P3–4 MOD, P5 TANK, P6 OTONOM. PCF8574 0x21:
P0–3 dört tuş. Ekranın dokunmatik pinleri (T_*) bağlanmıyor; menü düğmeyle.

Kablo kablo liste (KM01–KM27, kablo kalınlığıyla) ve şema panelde: `/kumanda`, Bağlantı bölümü
([`software/panel/kumanda.js`](../software/panel/kumanda.js)). Titreşim motorları, buzzer ve pil ölçümü için
küçük bir dağıtım kartı öneriyor; değerleri oradadır.

## Mekanik

- **Boyut:** 209 × 203 mm. Gövde 44 mm kalın, tutamaklarla birlikte avuç
  hizasında 72 mm.
- **Ağırlık (tahmini):** yaklaşık 0,4 kg basılı parça (%15 dolgu ile daha
  az), yaklaşık 0,25 kg elektronik ve iki pil. Toplam 0,6–0,7 kg; bu, ticari
  RC vericilerle aynı aralık.
- **Parçalar:** ön kabuk (yüz, yan duvarlar, iç ayaklar), düz arka kapak, iki
  tutamak ve küçük parçalar. Küçük parçalar: stop koruma halkası, iki gimbal
  çerçevesi, enkoder düğmesi, ışık difüzörü.
- **Kapanış:** arka kapak altı M3 × 12 havşa başlı vidayla ön kabuğun
  ayaklarına vidalanır. Ön kabuğun kenarındaki 1 mm'lik dudak, kapaktaki
  kanala oturur.
- **Tutamaklar:** her biri arka kapağa içeriden üç M3 × 10 vidayla bağlanır.
  Pil, kapaktaki açıklıktan tutamağın içine girer ve iki eyere oturur; iki uçtaki
  alçak duraklar boyuna kaymasını önler, tırnaklardaki kablolar durakların üstünden
  açıklığa çıkar. Tutamaklar bu yüzden kapak
  ön kabuğa kapatılmadan takılmalı.
- **Ön yüz:** joystick'ler arkadan 41 mm'lik delikten takılır. Üstten kendi
  baskı halkası ve dört 2,5 mm vidası (pakette 5 vida var) onu sıkıştırır;
  turuncu çerçeve bu halkanın altına girer. Vidalar çerçeve yüzünden 2 mm
  kısa gelirse 2 mm daha uzun M2,5 kullan. Toggle'lar, OTONOM anahtarı,
  enkoder, dört metal tuş ve STOP kendi somunlarıyla tutulur; stop koruma
  halkası STOP'un somununun altına girer. Ekran dört ayağa M3 vidayla
  bağlanır.
- **İçeride:** ESP32 arka kapaktaki yastığa çift taraflı köpük bantla
  yapışır; USB-C'si üst kenardaki yarığa bakar, böylece kapak açılmadan
  programlanabilir. MT3608 kapaktaki tavaya, buzzer kapaktaki yuvaya oturur
  (ses delikleri kapakta). Şarj kartı ön kabuktaki dört ayağa, titreşim
  motorları ön kabuktaki U yataklara sıcak tutkalla tutturulur. İki PCF8574 modülü
  arka kapakta ESP32'nin sağına köpük bantla yapışır.
- **Işık çubuğu:** sekiz WS2812 8 mm LED, 9,5 mm arayla bir pertinaks şeride
  lehimlenir (DIN → DOUT zinciri). Şerit, ön yüzdeki çerçevenin içine
  difüzörün arkasına sıcak tutkalla yapıştırılır.

### Baskı

| Klasör | Parçalar | Renk | Destek |
|---|---|---|---|
| `01_on_kabuk` | ön kabuk, yüz tablada | koyu gri | yok |
| `02_arka_kapak` | arka kapak, dış yüz tablada | koyu gri | yok |
| `03_tutamaklar` | iki tutamak, taban tablada | turuncu | kubbenin içine ağaç destek (yalnız tepede) |
| `04_kucuk_parcalar` | stop koruma, gimbal çerçeveleri, enkoder düğmesi, difüzör | turuncu / gri / doğal | yok |

Bambu projesi hazır: `kumanda/baski/kumanda.3mf` (5 tabla, ev denemeleri için PLA).
Difüzör geniş yüzü tablada basılır. Ön kabuk en son: joystick ölçülmeden basma.

Ayarlar rover'la aynı: 3 duvar, %15 gyroid. Difüzör doğal (şeffaf) PETG ile,
%100 dolguyla basılmalı ki ışığı eşit dağıtsın.

## Bilinen sınırlar

- **Joystick ölçüldü (29.12.2026):** panelin altında 26 mm, üstünde 41 mm
  (`GIMBAL_DEPTH`, `GIMBAL_UP`); gövde 50 mm civarı, delikten geçen yuvarlak
  kısım 30 mm civarı. Arkada 10 mm pay kalıyor. Vida deliklerinin 32,5 mm'lik
  kare olduğu hâlâ satıcı sayfalarından; üstte 8 nokta görünüyor, hangi dördünün
  vida olduğu bakılmadı. Ön kabuk bu ölçüyle basılıyor; tutmazsa yalnız
  `GIMBAL_HOLE` değişir. Önce bir gimbal çerçevesi basıp gimbalin üstüne
  koymak en ucuz deneme: delikleri ön kabuktakilerle aynı.
- **ESP32-S3 klonlarının boyu değişebilir.** Model, Espressif'in DevKitC-1
  çizimindeki 62,74 × 25,4 mm'ye göre. Kartın 69 mm'ye kadar uzun olması
  sorun değil, yastık ortada kalıyor; USB-C'lerin üst yarıkla hizasını kontrol
  et.
- **Mini titreşim motoru ve PCF8574 modülünün ölçüsü satıcıda yok.** Motor
  için Ø7 × 15 mm (lastik kılıfıyla), modül için 16 × 40 mm yer ayrıldı.
- **Alt kenar yalnız ortada düz.** USB-C ve I/O anahtarı, STOP'un iki yanında,
  kenarın düz kısmında (x = 18 ve −16). İlk baskıda x = ±24'teydiler; orada
  kenar tutamağa doğru kıvrıldığı için şarj kartı yamuk oturuyordu (31.12.2026).
- **Mini toggle'ların boynu 1/4 inç (6,35 mm).** Satıcı "6 mm" yazıyor; 6,2 mm
  basılan delikler dar geldi, şimdi 6,6 mm. Eski baskıda 6,5 mm matkapla açılır.
- **Tutamak kubbelerinin tepesi destekle basılıyor.** Tepedeki çizgiler
  kaymaz desenle kısmen örtülüyor.
