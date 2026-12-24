# Yeni şase — gereksinimler ve ölçüler

Durum: kapandı. Tasarım bu gereksinimlerle çizildi ve bitti; açık soruların
cevapları en altta, "Verilen kararlar"da. Aşağıdaki metin çizimden önceki
haliyle duruyor; ölçülerin son hali `mechanical/rover.py`'de.

## Amaç

STM32 ile devam eden yeni araç için baştan tasarlanan, kapalı gövdeli,
göze hoş görünen bir şase. İlk aşamada mevcut motorlarla yürüyecek, ama
sonraki aşamaların (engelden kaçma, enkoder, çizgi/şerit, LiDAR) bütün
parçalarının yeri baştan ayrılmış olacak. Sonradan delik delmek ya da parça
yapıştırmak yok.

| Aşama | Gövdeye etkisi |
|---|---|
| 1 — yeni gövde | motorlar, sürücüler, batarya, STM32, ESP32, güç |
| 2 — engelden kaçma | ön tamponda mesafe sensörü yuvaları |
| 3 — enkoderli motor, IMU | daha uzun motor gövdesi, IMU yuvası |
| 4 — çizgi / şerit | altta önde çizgi sensörü dizisi, önde kamera |
| 5 — harita, hedefe gitme | Raspberry Pi bölmesi, en üstte LiDAR, ikinci 5 V regülatör |

## Gövdeye girecek parçalar

Ölçüler mm. "Ölçülecek" yazanlar elimizdeki parçadan kumpasla alınmalı;
internetteki değerler üreticiye göre birkaç mm değişiyor.

### Aşama 1 — şimdiden takılacaklar

| Parça | Adet | Yaklaşık ölçü | Not |
|---|---|---|---|
| STM32F407 Discovery | 1 | 97 × 66, iki yüzünde pin başlıkları | alt başlıklar yüzünden en az 12 mm yükseltme ayağı; delik yerleri **ölçülecek** |
| ESP32 DevKit V1 | 1 | 51 × 28 (30 pin) / 55 × 28 (38 pin) | **seçilen kart.** Hem Bluetooth Classic (mevcut joystick kodu) hem Wi-Fi (telefon sayfası) çalışır. Yuva ESP32-S3 kartını da (≤ 70 × 28) alacak genişlikte çizilecek. Anten metale değil plastiğe baksın |
| BTS7960B sürücü | 2 | ~50 × 50, soğutucuyla ~40 yükseklik | delik aralığı eski alt kat çiziminden (Fusion) alınacak; soğutucunun üstü hava almalı |
| LM2596 regülatör | 1 | 43 × 21 × 14 | ayar trimpotuna gövde açılmadan ulaşılabilmeli |
| 3S2P 18650 batarya + BMS | 1 | **tahmini 80 × 60 × 45** (6 hücre 3 × 2 yatık dizilim + BMS + yalıtım) | ölçü değiştirilebilir (parametrik) çizilecek; kayışla tutulur; şase sökülmeden çıkar; XT60'a erişim |
| DC redüktörlü motor | 2 | JGB37-520, 12 V 66 rpm, enkodersiz. Redüktör Ø37; mil 6 mm D tipi. Bu tipte genelde: toplam gövde boyu ~57–68, mil ~15, ön yüzde 6 × M3 delik | boy ve delik dairesi kumpasla doğrulanacak; yuva enkoderli sürüme (~+15–20 mm) göre çizilecek |
| Tekerlek | 4 | ölçüler Fusion'daki tekerlek çiziminden alınacak | çamurluk payı bırakılacak |
| Ana anahtar, sigorta, XT60 | 1 | — | anahtar dışarıdan erişilebilir |
| Acil durdurma butonu | 1 | 22 mm mantar buton | arkada üstte, kolay basılır yerde |

### Sonraki aşamalar — yeri şimdiden ayrılacaklar

| Parça | Aşama | Yaklaşık ölçü | Yer |
|---|---|---|---|
| VL53L1X ToF mesafe sensörü | 2 | kart ~13 × 18 | ön tamponda 5 yuva: −60°, −30°, 0°, +30°, +60° |
| Enkoderli motor (JGB37-520 gibi) | 3 | mevcut motordan ~15–20 daha uzun | motor yuvası bu uzunluğa göre çizilecek |
| IMU (MPU6050 ya da BNO085) | 3 | ~21 × 16 | tekerlek ekseninin ortasında, titreşimden uzak |
| Çizgi sensörü dizisi (QTR-8 gibi) | 4 | ~75 × 13 | ön altta, yerden 3–8 mm, yüksekliği ayarlanabilir |
| Raspberry Pi Camera Module 3 | 4 | 25 × 24 | önde üstte, öne ve aşağı eğim ayarlı |
| Raspberry Pi 5 + aktif soğutucu | 4–5 | 85 × 56 × ~25 | iç bölmede, hava kanalıyla |
| 5 V 5 A regülatör (Pi için) | 4–5 | ~60 × 40 | LM2596 Pi'yi beslemeye yetmez |
| 2D LiDAR (RPLIDAR C1 gibi) | 5 | ~56 × 56 × 41 | en üstte, 360° önü açık, gövdenin hiçbir yerine çarpmayan görüş |

## Tasarım kuralları

- **Katmanlar:** altta güç (batarya, sürücüler, regülatörler), ortada kontrol
  (STM32, ESP32, ileride Pi), en üstte kaporta ve LiDAR. Güç ve sinyal
  kabloları ayrı kanallardan geçer; motor kabloları sinyal kablolarıyla
  yan yana yürümez.
- **Bakım:** kaporta 4 vida ya da mıknatısla çıkar; batarya ve STM32'ye
  başka parça sökülmeden ulaşılır. Bütün kartlar ayaklar üstünde, M3 / M2.5
  ısıyla gömülen somunlarla (heat-set insert) tutulur.
- **Ağırlık:** ağırlık merkezi alçak ve tekerleklerin arasında; batarya en
  alta ve ortaya.
- **Yerden yükseklik:** en az 20 mm (çizgi sensörü ve küçük engeller için).
- **Hava:** sürücü soğutucularının ve Pi'nin üstünde havalandırma.
- **Baskı:** her parça yazıcı tablasına sığacak şekilde bölünür, desteksiz ya
  da az destekli basılır; parçalar vida ve kılavuz pimlerle birleşir.
- **Görünüş:** kapalı, köşeleri yuvarlatılmış gövde, tekerlek kemerleri, ön
  ve arka lamba yuvaları; kablolar dışarıdan görünmez.

## Hız

JGB37-520 66 rpm ile tekerlek çapı D (mm) iken en yüksek hız yaklaşık
66 / 60 × π × D / 1000 m/s: 85 mm tekerlekte ~0,29 m/s. Otonom sürüşün ilk
aşamaları için uygun; yavaş araç sensörlere tepki süresi bırakır.

## Açık sorular

1. **Boyut:** şimdiki gibi ~22 × 16 cm taban mı, yoksa daha büyük mü? Pi ve
   LiDAR'la birlikte biraz büyümek işi kolaylaştırır.
2. **Tarz:** kapalı araba gövdesi, köşeli keşif aracı, açık şaseli robot…
   Beğenilen bir örnek görsel?
3. **Yazıcı:** tabla ölçüsü ve kullanılan filament (PLA, PETG).
4. **Tekerlek düzeni:** şimdiki 4 tekerlek (2 motorlu, 2 serbest) yerinde
   dönerken ön tekerlekleri yere sürtüyor; otonom sürüşte bu, hareket
   ölçümünü bozar. Seçenekler: 2 motorlu teker + sarhoş teker (en iyi
   ölçüm), 4 motorlu (güçlü ama 2 motor daha), ya da şimdiki düzen.
5. **Lambalar:** FPGA sürümündeki gibi sinyal, fren ve far lambaları
   olacak mı?

## Verilen kararlar

1. **Boyut:** büyüdü. Tamponlar ve çamurluklarla 348 × 316 mm, LiDAR'ın
   üstüne kadar ~265 mm. Gövde tablaya sığsın diye iki parça (ön, arka).
2. **Tarz:** kapalı gövde, üstte kabin ve camlar, çamurluklu tekerlekler,
   kamera ve LiDAR için tavan rafı.
3. **Yazıcı:** Bambu Lab P2S, 256 mm tabla. Gövde ve jantlar PETG, lastikler
   TPU 95A.
4. **Tekerlek düzeni:** dört motorlu, kızaklı dönüş (skid steer); her tarafa
   bir BTS7960. Sarhoş teker yok, yerinde dönerken sürtünen serbest teker de yok.
5. **Lambalar:** evet. Tamponların her köşesinde 4 × 5 mm LED deliği (sinyal,
   far/stop, IR / geri vites); bağlantıları prototip 03'te
   ([prototip-03-plani.md](prototip-03-plani.md)).

Gereksinimden ayrılan yerler: ön tamponda 5 VL53L1X yuvası var ama
dıştakiler ±60° değil ±45° (±60°'de sensör kendi çamurluğunu görüyor); IMU olarak GY-87 (MPU6050 + HMC5883L) seçildi; Pi 5 tek kart
değil, Waveshare Pi5 Module BOX-C'nin kartlarıyla birlikte kabine giriyor.
