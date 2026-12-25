# Rover — ESP32 radyo köprüsü

Kumandayı (ESP-NOW) dinler ve telefona sürüş sayfasını açar; ikisinin komutunu STM32'ye, STM32'nin durumunu onlara
iletir. Sürüşle ilgili hiçbir karar vermez; kurallar STM32'de ([`docs/kumanda.md`](../../docs/kumanda.md)). Buradaki tek
kural: **gelen her mesaj bir kez iletilir, hiç tekrarlanmaz.** Gönderen susarsa köprü de susar ve STM32 aracı durdurur.

Durum: yazıldı, ESP32 için derlendi, bilgisayarda gerçek STM32 sürüş koduyla ve tarayıcıyla sınandı. **Karta
yüklenmedi, gerçek Wi-Fi'da denenmedi.** Kumandanın yazılımı [`firmware/controller`](../controller/)'da.

## Kurulum

1. Arduino IDE'de kart paketi **esp32** (Espressif; 4.0.0 ile derlendi), kütüphane **WebSockets** (Markus Sattler;
   2.7.2 ile derlendi).
2. `bridge/config.example.h` dosyasını aynı klasöre `config.h` adıyla kopyala, `WIFI_AP_PASSWORD`'e kendi parolanı
   yaz. Boş parolayla derlenmez. Kumandan varsa `RADIO_KEY`'e kumandadakiyle aynı 16 karakteri yaz; boşsa köprü
   kumanda dinlemez. `config.h` git'e girmez.
3. Kart: **ESP32 Dev Module**. `bridge/bridge.ino`'yu yükle.
4. Telefonu `C-Rover` ağına bağla, sayfa kendiliğinden açılmazsa `http://192.168.4.1`.

| ESP32 | STM32 |
|---|---|
| GPIO16 (RX) | PA2 |
| GPIO17 (TX) | PA3 |
| GND | GND |

## Sayfa

- Çubuk yukarı ileri, sağ sağa. Üç hız: tam hızın %30, %60 ve %100'ü; sayfa yavaşta açılır.
- **DUR** çubuk itiliyken bile durdurur ve kilitler; açınca çubuğu yeniden tutmak gerekir. Bu bir acil stop değildir,
  Wi-Fi'a bağlıdır. Acil stop araçtaki kırmızı düğmedir.
- SOL ve SAĞ, istenen değil, STM32'nin motorlara gerçekten verdiği hızdır.
- Aracın neden gitmediğini sağ üstte ve altta yazar: çubuğu bırak, kumanda sürüyor, STOP'ta, acil stop, STM32 susuyor.
- Aynı anda tek telefon sürer. Bir saniye susan telefon yerini yenisine bırakır.
- Sayfa arka plana geçince ya da ekran kilitlenince bağlantıyı kapatır, araç durur.

## Kartsız deneme

```
python3 tools/simulate.py            # http://localhost:8080
python3 tools/simulate.py --lan      # aynı ağdaki telefondan da açılır
python3 test/test.py                 # köprünün kuralları
python3 test/test.py --mutate        # köprüye bilerek hata koyar, testler yakalıyor mu bakar
python3 test/page.py                 # sayfa, gerçek tarayıcıda dokunarak (node, playwright-core ve CHROME gerekir)
```

Hepsi gerçek `bridge.ino`'yu ve gerçek STM32 sürüş kodunu bu bilgisayar için derler (`gcc`, `g++`). Yerlerine sahte
konanlar yalnız ESP32 kütüphaneleridir (`test/fake/`); Wi-Fi, seri hat ve kütüphanelerin kendisi ancak kartta denenir.

## İlk deneme (tekerlekler havada)

Adım adım, kabloları ve ölçümleriyle: [masa denemesi](../../docs/masa-denemesi.md).

Önce [`firmware/stm32`](../stm32/README.md)'deki ilk deneme adımlarını bitir.

1. ESP32'yi USB'den besle, seri monitörü aç (115200): `network C-Rover open` yazmalı.
2. Telefonla bağlan. STM32 bağlı değilken sayfa **STM32 susuyor** demeli.
3. STM32'yi bağla: yazı **Sürebilirsin** olmalı. Yavaşta her yönü dene.
4. Sürerken telefonun Wi-Fi'ını kapat: tekerlekler yarım saniye içinde durmalı.
5. Sürerken ekranı kilitle: yine durmalı.
6. Sürerken ESP32'nin fişini çek: yine durmalı.
