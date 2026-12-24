# Rover — STM32 yazılımı

STM32F407 Discovery'de çalışır. Motorları sürer ve kimin sürebileceğine karar verir. Kurallar
[`docs/kumanda.md`](../../docs/kumanda.md)'dekiler; tek cümleyle: **her durmadan sonra rover kendiliğinden kalkmaz.**

Durum: yazıldı, bilgisayarda ve emülatörde sınandı. **Karta yüklenmedi, motorla denenmedi.**

## Klasörler

| Klasör | İçinde ne var |
|---|---|
| `logic/` | paketler, öncelik, bağlantı bekçisi, karışım, rampa. Donanım yok, bilgisayarda test edilir |
| `board/` | pinler, saat, PWM, seri portlar, donanım bekçisi (IWDG) |
| `test/` | kural testleri, hata ekleme testi, emülatör denemesi |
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
| PD8 / PD9 | Raspberry Pi, TX / RX, 115200, 3,3 V |
| PD1 | sürücülerin EN hattı (acil stopun arkasından okunur) |
| PD12–15 | karttaki LED'ler: yeşil bağlantı, turuncu otonom, kırmızı durdu, mavi Pi |

Motor ve radyo pinleri prototip 01 ile aynı.

- **EN hattı düşükse acil stop basılı sayılır.** PD1 boştayken ya da kablo kopukken güvenilir bir değer okunmaz;
  yalnız kartla denerken PD1'i 3,3 V'a bağla, yoksa rover ACİL STOP'ta kalabilir.
- **Dört PWM hattına GND'ye 10 kΩ koy.** STM32 açılırken, sıfırlanırken ve programlanırken pinleri kısa süre
  boşta kalır; bu dirençler o sırada sürücü girişlerini düşük tutar.

## İlk deneme (tekerlekler havada)

1. Batarya bağlı değilken kartı yükle. Kırmızı LED yanıp sönmeli (bekliyor).
2. USB-seri adaptörü bağla (3,3 V; TX–RX çapraz, GND ortak) ve sürücüler enerjisizken dene:
   `python3 tools/send.py /dev/ttyUSB0 --throttle 300 --seconds 2`
3. Tekerlekleri havaya kaldır, bataryayı bağla, aynı komutu ver. İki taraf da ileri dönmeli; dönmeyen tarafın
   motor uçlarını değiştir.
4. `--drop` ekle: gönderme kesilince tekerlekler yarım saniye içinde durmalı.
5. Dönerken acil stopa bas: tekerlekler hemen durmalı ve bıraktıktan sonra kendiliğinden dönmemeli.
6. Kartın reset düğmesine sürerken bas: motorlar durmalı, çubuklar bırakılmadan geri gelmemeli.

## Emülatörün göstermedikleri

Saat ayarı, PWM dalga biçimi, donanım bekçisi, acil stop pini ve motor gürültüsü. Bunlar ancak kartta görülür.
