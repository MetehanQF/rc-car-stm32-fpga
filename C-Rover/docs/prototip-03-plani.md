# Prototip 03 — yük modülleri (plan)

Durum: sadece plan. Çizim, sipariş ya da kod yok. Prototip 02 bittiğinde
cevaplar değişeceği için kararlar "Açık sorular"da bekliyor.

## Cevaplayacağı soru

Rover, gövdesi yeniden tasarlanmadan göreve göre değişen modülleri
taşıyabilir, besleyebilir ve kullanabilir mi?

Prototip 02 "araç kendi başına dolaşabiliyor mu" sorusunu cevaplıyor.
Prototip 03 "dolaşırken bir iş yapabiliyor mu" sorusunu cevaplıyor. Işık, ortam
ölçümü ve çift yönlü ses bu işlerin ilk üçü. Asıl çıktı tek tek modüller
değil, hepsinin taktığı **ortak yük bağlantısı**. Sonraki modüller de
gövdeye dokunmadan bu bağlantıya takılacak.

## Ön koşul

- Prototip 02'nin 1–4. aşamaları çalışıyor: Pi takılı, beslemesi ve kamerası
  çalışıyor. Ses ve ortam ölçümü Pi'ye bağlanıyor.
- Ortam haritası için 5. aşama (LiDAR ile konum) gerekiyor. Bu yoksa ölçümler
  sadece zamanla kaydedilir.
- Motor torku ölçülmüş olmalı ([yapilacaklar.md](yapilacaklar.md), "Dönüş").
  Yük modüllerinin ağırlık sınırı buna bağlı.

## Aşamalar

Rover'daki gibi her aşama çalışan bir aracın üzerine eklenecek.

| Aşama | Ekler | Bağlandığı yer | Aday parçalar |
|---|---|---|---|
| 0 — yük bağlantısı | tavan rafına mekanik bağlantı, sigortalı güç, veri | Pi (I²C, USB), batarya | konnektör, sigorta, raf adaptörü |
| 1 — ışık | far, stop, sinyal, dörtlü flaşör; gece kamera için IR aydınlatma | STM32 | 5 mm beyaz, kırmızı, sarı ve 850 nm IR LED, ULN2003A |
| 2 — ortam ölçümü | sıcaklık, nem, basınç, hava kalitesi; LiDAR konumuyla ortam haritası | Pi (I²C) | BME280 ya da BME680, SCD40 (CO₂) |
| 3 — çift yönlü ses | telefondan konuşma ve dinleme, kamera görüntüsüyle birlikte | Pi (USB ya da I²S) | USB ses kartı + mikrofon, MAX98357A + hoparlör |

Sıra en basitten en karmaşığa doğru. Işık yazılım tarafında neredeyse hiç iş
getirmiyor ve FPGA sürümünde zaten yapıldı. Ses ise araca uzaktan
bağlanmayı gerektiriyor, bu en büyük yazılım işi.

### 0 — Yük bağlantısı

Diğer bütün aşamalar buna dayanıyor. Bu yüzden ilk o yapılacak.

- **Mekanik:** modüller tavan rafının raylarına oturan bir adaptör plakasıyla
  bağlanıyor. Plaka gövdeye değil rafa vidalanıyor; raf değişmiyor.
- **Elektrik:** tek konnektörde 12 V (anahtardan sonra), 5 V, GND, I²C (SDA,
  SCL). Yük hattının kendi küçük sigortası var (tahmini 2 A); bir modül kısa
  devre yaparsa motorlar ve Pi etkilenmiyor.
- **Veri:** I²C ve USB doğrudan Pi'ye gidiyor. Işıklar yük bağlantısından
  geçmiyor: tamponlarda duruyor ve STM32'nin altı pininden sürülüyor.
  Böylece acil stop basılınca da dörtlü flaşör yanabiliyor.
- **Sınırlar:**
  - Modüller LiDAR'ın tarama düzleminin altında kalmalı. LiDAR'ın üstü
    yaklaşık 265 mm'de ve 360° görüşü kapanmamalı.
  - Modüller kameranın görüş alanına girmemeli.
  - Ağırlık sınırı motor torku ölçülünce belirlenecek.

### 1 — Işık

- **Yuvalar hazır:** tamponların her köşesinde 4 × 5 mm LED deliği var
  (prototip 02'yle birlikte basılıyor). Dıştan içe ön: sarı sinyal, beyaz,
  beyaz, 850 nm IR; arka: sarı sinyal, kırmızı, kırmızı, beyaz geri vites.
  FPGA sürümündeki gibi tek tek 5 mm LED ve seri direnç.
- **Kanallar:** sol sinyal, sağ sinyal, stop/arka lamba (PWM ile kısık arka
  lamba, tam parlak stop), geri vites, far, IR — 6 kanal. ULN2003A'nın 7
  kanalı yetiyor; STM32 pinleri LED'leri doğrudan sürmüyor.
- **Sinyal ve dörtlü flaşör:** FPGA sürümündeki lamba mantığı STM32'ye
  taşınacak. Bağlantı koparsa ya da acil stop basılırsa dörtlüler yanacak.
- **IR aydınlatma:** Camera Module 3 NoIR, IR ışığı görebiliyor. 850 nm LED
  ile karanlıkta da çizgi ve şerit takibi yapılabilir. Bu ışık insan gözüne
  görünmez.
- **Güç:** 5 V hattından (LM2596), ULN2003A ile anahtarlanıyor ve PWM ile
  kısılabiliyor. 16 LED hepsi yanınca ~0,3–0,5 A; LM2596'nın payı ölçülüp
  doğrulanacak.

### 2 — Ortam ölçümü

- Sensör modülü, motorlardan ve Pi'nin soğutucusundan uzakta, tavan rafında
  duruyor. Bu ikisinin ısısı sıcaklık ölçümünü bozar.
- GY-87'deki BMP180 da basınç ölçüyor, ama kabinin içinde ve ısınan
  kartların yanında. Ortam ölçümü için ayrı bir sensör gerekiyor.
- Her ölçüm, LiDAR haritasındaki konumla birlikte kaydedilecek. Çıktı, sıcaklık
  ve CO₂ gibi değerlerin harita üstünde renkli katmanı.

### 3 — Çift yönlü ses

- Telefonun tarayıcısından bağlanılıyor. Kamera görüntüsü, mikrofon ve
  hoparlör aynı sayfada çalışıyor. Bu, FPGA sürümündeki telefon sayfasının
  Pi üzerinde çalışan büyük hali.
- Pi 5'te analog ses çıkışı yok. Seçenekler: USB ses kartı (en kolay) ya da
  I²S yükselteç (MAX98357A) ve I²S mikrofon (daha az kablo, daha çok ayar).
- **Motor gürültüsü:** mikrofon motorlardan ve tekerleklerden uzakta olmalı
  ve titreşime karşı yumuşak bir şeye oturmalı. Araç sürerken konuşma
  anlaşılmayabilir; kabul edilebilir mi, denenecek.

## Güç bütçesi (tahmini)

| Yük | Güç | Hat |
|---|---|---|
| Işıklar (hepsi açık) | ~1,5–2,5 W | 5 V |
| IR aydınlatma (2 LED) | ~0,5 W | 5 V |
| Ortam sensörleri | < 0,5 W | 5 V |
| Ses (yükselteç + mikrofon) | ~1–3 W, konuşurken | 5 V (Pi'nin USB'si ya da XL4016) |

Toplam yaklaşık 3–6 W. Bu, Pi'nin ve motorların yanında küçük kalıyor ama
çalışma süresini kısaltıyor. Batarya kapasitesi ölçülünce süre hesaplanacak.

## Şimdi karar verilmesi gerekenler

Plan sadece kâğıt üzerinde. Ama iki karar prototip 02'nin baskısını
etkiliyor, bu yüzden beklememeli.

1. ~~**Tampon lamba yuvaları.**~~ Karar verildi (19.12.2026): her köşede
   4 × 5 mm LED deliği tampona çizildi, tamponlar onlarla basılacak.
2. **Yük hattının kablosu.** Kapak basılmadan önce, kabinden tavan rafına
   ikinci bir kablo geçişi gerekiyor mu? Kamera kablosunun geçtiği yarık
   yetiyor mu?

## Açık sorular

1. Yükler hep takılı mı kalacak, yoksa göreve göre mi takılıp çıkarılacak?
   Cevap bağlantının ne kadar sağlam ve ne kadar hızlı olacağını belirliyor.
2. Ses ne için kullanılacak: uzaktan biriyle konuşmak mı, sadece dinlemek mi?
   Sadece dinlemekse hoparlöre gerek yok.
3. Ortam ölçümünde hangi değerler önemli? Hava kalitesi sensörleri, sıcaklık
   ve nem sensörlerinden çok daha pahalı ve daha fazla güç çekiyor.
4. Dış mekân: palet kiti ([yapilacaklar.md](yapilacaklar.md), "Sonra")
   yapılırsa yükler toza ve suya karşı korunmalı mı?
