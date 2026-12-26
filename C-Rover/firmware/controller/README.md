# Rover — kumandanın yazılımı

ESP32-S3 N16R8'de çalışır. Çubukları ve anahtarları okur, saniyede 50 kez rover'a gönderir; rover'dan gelen durumu
ekranda, ışık çubuğunda, titreşimle ve sesle gösterir. Neyin ne yaptığı [`docs/kumanda.md`](../../docs/kumanda.md)'de.

Durum: yazıldı, ESP32-S3 için derlendi, bilgisayarda gerçek köprü ve STM32 koduyla sınandı. **Karta yüklenmedi;
kumandanın parçaları henüz alınmadı.**

![Ekran, bilgisayarda çizilmiş](gorseller/ekran.png)

## Klasörler

| Dosya | İçinde ne var |
|---|---|
| `controller/controller.ino` | pinler, radyo, ekran, kayıt. Karar vermez |
| `controller/input.h` | çubuk ayarı, anahtar okuma, arıza yakalama |
| `controller/app.h`, `alerts.h`, `screen.h` | neyin gönderileceği, ışık, titreşim, ses, ekran ve menü |
| `controller/radio.h` | rover'la konuşulan paketler; `esp32/bridge/radio.h` ile aynı dosya, test karşılaştırır |
| `controller/font.h` | harfler; `tools/font.py` yazar |
| `test/` | bilgisayarda deneme |

## Kurulum

1. `controller/config.example.h`'yi `config.h` adıyla kopyala. `RADIO_KEY`'e **16 karakterlik** kendi gizli anahtarını yaz.
2. Aynı anahtarı rover'daki köprünün `esp32/bridge/config.h` dosyasına da yaz. Eşleştirme budur; başka bir şey gerekmez.
3. Arduino IDE'de kart **ESP32S3 Dev Module**, flash 16 MB, PSRAM **OPI PSRAM**, USB CDC On Boot **Enabled**. Kütüphane gerekmez.
4. İlk açılışta ekran "Çubuklar ayarsız" der. Menü düğmesine bas, *Çubukları ayarla*'yı seç, yazanları yap.

## Güvenlik

- Paketler `RADIO_KEY` ile şifrelidir; anahtarı bilmeyen rover'ı süremez.
- **Çubuk teli koparsa, anahtar kartları susarsa ya da çubuklar ayarsızsa** kumanda STOP gönderir. Ayar sırasında da öyle.
- Kumanda kapanırsa ya da menzilden çıkarsa rover 300 ms sonra durur ve kendiliğinden kalkmaz (kural STM32'de).
- STOP düğmesi basınca kapanan türdense kablosunun koptuğunu kumanda fark etmez. Basınca açılan (NC) düğme takarsan
  `config.h`'de `STOP_OPENS_WHEN_PRESSED 1` yap; o zaman kopuk tel de STOP sayılır.

## Test

```
python3 test/test.py             # kurallar; ardından gerçek köprü ve STM32 programıyla sürüş
python3 test/test.py klasör      # ayrıca bütün ekranları PNG olarak yazar
```

Denenmeyenler: radyonun menzili ve gecikmesi, ekranın kendisi, ADC gürültüsü, pil ömrü. Bunlar parçalar gelince.
