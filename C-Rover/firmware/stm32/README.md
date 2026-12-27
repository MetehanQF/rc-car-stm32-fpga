# Rover — STM32 yazılımı

STM32F407 Discovery'de çalışır. Motorları sürer ve kimin sürebileceğine karar verir. Kurallar
[`docs/kumanda.md`](../../docs/kumanda.md)'dekiler; tek cümleyle: **her durmadan sonra rover kendiliğinden kalkmaz.**

Durum: yazıldı, bilgisayarda ve emülatörde sınandı. **Karta yüklenmedi, motorla denenmedi.**

## Klasörler

| Klasör | İçinde ne var |
|---|---|
| `logic/` | paketler, öncelik, bağlantı bekçisi, karışım, rampa, sensör okuma, ana döngü. Donanım yok, bilgisayarda test edilir |
| `board/` | pinler, saat, PWM, seri portlar, I2C, batarya ölçümü, donanım bekçisi (IWDG) |
| `test/` | kural testleri, sahte sensörlerle bütün program (`bench.c`), hata ekleme testi, emülatör denemesi |
| `vendor/` | ST'nin I2C sürücüsü (HAL 1.8.5, değiştirilmedi) |
| `tools/send.py` | kumanda yokken tezgâhta denemek için, USB-seri adaptörle paket gönderir |

ST ve ARM kütüphaneleri `A-STM32/firmware/stm32`'den alınır, burada kopyası yok.

## Derleme ve test

```
make            # build/rover.elf ve rover.bin
make test       # kurallar, bilgisayarda
python3 test/mutate.py    # koda bilerek hata koyar, testler yakalıyor mu bakar
make emulate    # derlenen programı QEMU'da çalıştırır
make flash      # karta yazar (st-flash)
```

`arm-none-eabi-gcc` yolda değilse: `make PREFIX=/yol/bin/arm-none-eabi-`

## Bağlantılar

| Pin | Bağlantı |
|---|---|
| PC6 / PB5 | sol BTS7960 RPWM / LPWM (ileri / geri), 20 kHz |
| PB0 / PB1 | sağ BTS7960 RPWM / LPWM |
| PA2 / PA3 | ESP32 radyo köprüsü, TX / RX, 115200 |
| PD8 / PD9 | Raspberry Pi 5, TX → GPIO15 (pin 10) / RX ← GPIO14 (pin 8), 115200, 3,3 V; GND ortak |
| PD1 | sürücülerin EN hattı (acil stopun arkasından okunur) |
| PB8 / PB7 | GY-87 SCL / SDA |
| PA8 / PC9 | beş VL53L1X, ortak SCL / SDA |
| PE7, PE8, PE9, PE10, PE11 | VL53L1X XSHUT: −45° (sağ), −30°, 0°, 30°, 45° (sol); P1 başlığında yan yana |
| PE12 / PE13 | sağ / sol ön köşenin altındaki zemin anahtarı (FC-51), OUT; zemin varken düşük |
| PE2, PE4, PE5, PE6 | QTR-8RC'nin 1, 3, 6 ve 8. gözü (orta); **1. göz aracın sağında** |
| PD2, PD3, PD6, PD7 | QTR-8RC'nin 2, 4, 5 ve 7. gözü |
| PC1 | batarya, beşte birine bölünmüş: artı uçtan 4 × 10 kΩ, GND'ye 1 × 10 kΩ |
| PD12–15 | karttaki LED'ler: yeşil bağlantı, turuncu otonom, kırmızı durdu, mavi Pi |

Motor ve radyo pinleri prototip 01 ile aynı.

- **EN hattı düşükse acil stop basılı sayılır.** PD1 boştayken ya da kablo kopukken güvenilir bir değer okunmaz;
  yalnız kartla denerken PD1'i 3,3 V'a bağla, yoksa rover ACİL STOP'ta kalabilir.
- **Dört PWM hattına GND'ye 10 kΩ koy.** STM32 açılırken, sıfırlanırken ve programlanırken pinleri kısa süre
  boşta kalır; bu dirençler o sırada sürücü girişlerini düşük tutar.
- **Sensör kartlarını 5 V ile besle** (LM2596'dan, VIN / VCC_IN). Discovery'nin 3 V çıkışı beş VL53L1X'e yetmeyebilir.
  Kartlar regülatörlü, SCL ve SDA pinleri 5 V'a dayanır.
- **XSHUT'a dışarıdan voltaj verme.** Kartta 2,8 V'a çekili; STM32 onu yalnız GND'ye çeker.
- **Zemin sensörlerini 3,3 V ile besle** (QTR-8RC'nin 3,3 V köprüsünü kapat). PE12 ve PE13 içeriden yukarı çekili: teli kopan
  anahtar "zemin yok" okunur.
- **Sensör takılı değilse** elle sürüş etkilenmez, YARDIMLI ileri gitmez, otonomi durur. Batarya bölücüsü yoksa voltaj
  gösterilmez.

## İlk deneme (tekerlekler havada)

Gövde hazır değilse önce [masa denemesi](../../docs/masa-denemesi.md): telefonla, USB-seri adaptör gerekmeden.

1. Batarya bağlı değilken kartı yükle. Kırmızı LED yanıp sönmeli (bekliyor).
2. USB-seri adaptörü bağla (3,3 V; TX–RX çapraz, GND ortak) ve sürücüler enerjisizken dene:
   `python3 tools/send.py /dev/ttyUSB0 --throttle 300 --seconds 2`
3. Tekerlekleri havaya kaldır, bataryayı bağla, aynı komutu ver. İki taraf da ileri dönmeli; dönmeyen tarafın
   motor uçlarını değiştir.
4. `--drop` ekle: gönderme kesilince tekerlekler yarım saniye içinde durmalı.
5. Dönerken acil stopa bas: tekerlekler hemen durmalı ve bıraktıktan sonra kendiliğinden dönmemeli.
6. Kartın reset düğmesine sürerken bas: motorlar durmalı, çubuklar bırakılmadan geri gelmemeli.

### Sensörler (motorsuz da olur)

1. Pi'de [`software`](../../software/) klasöründe `python3 -m rover.stm32 /dev/ttyAMA0 --sensors` (Pi bağlantısı aşağıda). Sağdan sola beş
   mesafeyi, dönüş hızını ve bataryayı yazar; `?` çalışmayan sensördür.
2. Elini sırayla her sensörün önüne tut: doğru sütun değişmeli. Yanlışsa XSHUT telleri karışmıştır.
3. Aracı elle sola çevir: dönüş hızı artı olmalı. Eksiyse GY-87 ters takılmıştır.
4. Bir sensörün telini çek: yalnız o `?` olmalı; takınca birkaç saniyede geri gelmeli.
5. Bataryayı multimetreyle ölç, yazılanla karşılaştır.

### Zemin sensörleri (merdiven)

Ön tamponun altında üç yer aşağı bakar: iki köşe (FC-51) ve orta (QTR-8RC). Biri zemini kaybederse iki motor da **o anda**, rampasız
durur; yalnız geri gidilebilir. Kural OTONOM, YARDIMLI ve telefon sürüşünde geçerlidir, **MANUEL'de değildir**.
Bir yer, açılıştan sonra 0,2 saniye zemin görmeden sayılmaz; böylece sensör takılı değilken ya da araç sehpadayken motorlar çalışır.

1. Araç yerdeyken panelde **Araç → Zemin sensörleri** "Üçü de zemini görüyor" yazmalı. FC-51'in vidasıyla ayarla: zeminde ışığı
   yansın, 3 cm yükselince sönsün.
2. Aracı kaldır: üç yer de "zemin yok" olmalı. Olmayan varsa kablosu kopuk ya da ayarı fazla uzundur.
3. **Evdeki en koyu halıda dene.** Kızılötesi ışığı yutan simsiyah halı boşluk gibi görünür; araç orada durur.
4. Masa kenarında, elin altında, YARDIMLI ve Yavaş'ta dene: ön tekerlekler kenardan inmeden durmalı. Sonra çapraz yaklaş.
5. Bunlar geçse de merdivenin önünü kapalı tut.

### Çizgi sensörü

Sekiz gözün hepsi bağlanmalı: 19 mm'lik bant, yalnız dört göz bağlıyken ortadaki ikisinin arasında kaybolur. STM32 yalnız okur;
direksiyonu Pi tutar ([`software`](../../software/README.md)), kimin süreceğine yine buradaki kurallar karar verir.

1. Yere siyah elektrik bandı yapıştır, aracı üstüne koy. Panelde **Sürüş → Yerdeki çizgi** altındaki sekiz kutudan bandın üstündekiler
   kararmalı.
2. Bandı elinle aracın **soluna** kaydır: karanlık kutular da sola kaymalı. Sağa kayıyorsa gözler ters sırada bağlıdır (1 ile 8, 2 ile 7,
   3 ile 6, 4 ile 5 yer değiştirir). Bunu düzeltmeden çizgiyi izletme; araç çizgiden kaçar.
3. Kutular bant yokken de karışıksa sensörü zemine yaklaştır (3–9,5 mm).

### Raspberry Pi bağlantısı (yukarıdakiler bittikten sonra, yine tekerlekler havada)

1. Pi'de `/boot/firmware/config.txt`'ye `dtparam=uart0=on` ekle ve yeniden başlat; `/dev/ttyAMA0` görünmeli.
2. Pi'de [`software`](../../software/) klasöründe `python3 -m rover.stm32 /dev/ttyAMA0`: STM32'nin durumunu yazmalı, mavi LED yanmalı.
3. Aynı komuta `--left 0.2 --right 0.2` ekle. Tekerlekler **dönmemeli**: otonomi anahtarı açık değil.
4. İkinci pencerede kumandanın yerine `python3 tools/send.py /dev/ttyUSB0 --auto --seconds 10`: şimdi dönmeli.
5. Dönerken ilk programı Ctrl-C ile kapat: tekerlekler yarım saniye içinde durmalı, program yeniden açılınca
   kendiliğinden dönmemeli.

## Emülatörün göstermedikleri

Saat ayarı, PWM dalga biçimi, donanım bekçisi, acil stop pini, I2C ve batarya ölçümü, motor gürültüsü. Sensörler
bilgisayarda sahteleriyle denendi; sahte VL53L1X, ST'nin belgesindeki sırayla kurulmazsa ölçüm vermez. Bunlar ancak kartta görülür.
