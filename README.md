# Rover simülatörü

Prototip 02'nin (`rc-car-stm32-fpga/C-Rover`) otonom sürüş yazılımı ve onu araç bitmeden deneyebileceğin
sanal bir oda. Rover bilmediği bir odada haritayı kendisi çıkarır, konumunu bulur ve tıkladığın yere gider.

## Çalıştırma

```bash
python3 run.py
```

Sonra tarayıcıda <http://127.0.0.1:8090> adresini aç. `numpy` ve `scipy` gerekir (bu Pi'de kurulu).
Başka cihazdan açmak için `--host` ile Pi'nin adresini ver. Sayfada parola yoktur; o ağdaki herkes açabilir.

Hedef vermek için haritaya tıkla. Yol üstüne kutu koyarsan rover yolunu yeniden hesaplar.

## Klasörler

| Klasör | İçinde ne var | Araca gider mi |
|---|---|---|
| `rover/` | haritalama, konum bulma, rota, direksiyon | evet, olduğu gibi |
| `sim/` | oda, araç fiziği, sahte sensörler | hayır |
| `web/` | tarayıcı ekranı | hayır |

`rover/` simülatörden hiçbir şey kullanmaz; bunu bir test denetler. STM32 bağlantısı hazır (`rover/stm32.py`).
Gerçek araçta geriye, LiDAR, jiroskop ve ToF ölçümlerini `rover/interface.py`'deki fonksiyonlara veren sürücü kalıyor.

## STM32 bağlantısı

Pi, saniyede 50 kez sol ve sağ hızı seri hattan gönderir; STM32 durumunu 10 kez geri bildirir. **Son söz
STM32'nindir:** otonomi yalnız kumanda açık, MOD = OTONOM ve otonomi anahtarı açılmışken sürer.

- **Başkası sürerken** otonomi "dur" gönderir, hedefi saklar ve nerede olduğunu izlemeyi sürdürür. Sıra yine ona
  gelince (anahtar kapatılıp açılınca) kaldığı yerden devam eder.
- **Hız anahtarı** otonomiye bildirilir; rota baştan o hıza göre çizilir.
- **Pi programı takılırsa** hatta hiçbir şey gitmez, STM32 300 ms sonra durdurur.
- **LiDAR, jiroskop ya da ToF 0,3 saniye susarsa** otonomi durur, ölçümler gelince kendiliğinden sürdürür.

Bu bilgisayarda STM32'nin gerçek sürüş koduyla denenir. Kod `~/rc-car-stm32-fpga`'dan derlenir (`gcc` gerekir; yeri
başkaysa `STM32_LOGIC`). Durum satırında hız sınırı olmayan eski STM32 sürümüyle çalışmaz.

Kabloyla ilk deneme adımları orada, `C-Rover/firmware/stm32/README.md` içinde.

## Nasıl çalışıyor

1. **Konum:** Araçta enkoder yok. Yön jiroskoptan, hız verilen komuttan tahmin edilir. Her LiDAR turu haritayla
   eşleştirilip bu tahmin düzeltilir. Araç dönerken eğrilen tarama da burada düzeltilir.
2. **Harita:** 5 cm'lik hücreler. LiDAR'ın göremediği alçak engeller ayrı katmanda, ön ToF sensörlerinden gelir.
3. **Rota:** Hedefe en ucuz yol 0,6 saniyede bir yeniden hesaplanır. Bilinmeyen yerden geçmek pahalıdır ama serbesttir.
4. **Direksiyon:** Saniyede 10 kez kısa yaylar denenir, bir şeye değecek olanlar elenir, en iyisi seçilir.

## Ölçüler nereden geldi

- **CAD'den** (`C-Rover/mechanical/rover.py`): gövde 348 × 316 mm, iz 260 mm, LiDAR ve ToF sensörlerinin yeri.
- **Repo belgelerinden:** en yüksek hız 0,35 m/s, STM32'nin 300 ms'lik bağlantı bekçisi.
- **Veri sayfalarından:** LiDAR 5000 örnek/s ve 10 Hz, 0,05–12 m; ToF görüş açısı 27° (köşegen).
- **Varsayım:** sensör gürültüsü, tekerlek kayması, motor gecikmesi, batarya etkisi. Araç gelince ölçülmeli.
  Kayma ve batarya etkisi her odada rastgele değişir ve otonomiye söylenmez.

## Test

```bash
python3 test.py
```

```bash
python3 bench.py 60
```

`bench.py` rover'ı rastgele odalarda sürer. `--harsh` sensörleri ve zemini bilerek çok kötüleştirir, `--stm32`
araya gerçek STM32 sürüş kodunu koyar, `--slow` hız anahtarını en yavaşa alır.

Son ölçüm (24 Aralık 2026, ayar yapılırken kullanılmamış odalarda):

| Koşul | Hedefe değmeden ulaşan |
|---|---|
| Rastgele odalar | 100 / 100 |
| Sürüş sırasında rotaya alçak kutu konan odalar (`--drop`) | 100 / 100 |
| Kötüleştirilmiş sensör, zemin ve batarya (`--harsh`) | 39 / 40 (kalan oda 2 temasla ulaştı) |

STM32 kodu aradayken (25 Aralık 2026, yine kullanılmamış odalarda):

| Koşul | Hedefe değmeden ulaşan |
|---|---|
| Rastgele odalar | 60 / 60 |
| Rotaya alçak kutu (`--drop`) | 39 / 40 (kalan odada kutuya sürtündü) |
| En yavaş hız (`--slow`) | 20 / 20 |
| Kötüleştirilmiş (`--harsh`) | 20 / 20 |

Bu tablodaki sayılardan sonra ön ToF'ların yeri düzeltildi, köşe sensörleri eklendi ve araç artık bir şeyin dibinde
durunca dönmeden önce geri çekiliyor. Yeni hâliyle, yine kullanılmamış odalarda (26 Aralık 2026, sensörler de STM32'nin
gerçek programından geçerek): rastgele 30 / 30, `--drop` **60 / 60**.

Konum hatası sürüş sonunda ortanca 0,5 cm. LiDAR düzeltmesi olmadan 26 cm olurdu. Gerçek araçta hata daha
büyük çıkacaktır, çünkü gürültü değerleri varsayım.

Eskiden tamponun 15–20 cm önüne düşen alçak bir kutuya dönerken köşesini sürtüyordu (odalar 4133 ve 9108, `--drop`).
Köşeler burundan daha dışarıda olduğu için olduğu yerde dönmek yetmiyordu; şimdi önce geldiği yerden geri çekiliyor.

Geliştirme sırasında dar bir köşede (oda 3041, `--drop`) rover çarpmadan durup "sıkıştım" dedi.
Alçak engellerin arasındaki dar aralıklarda da (yaklaşık 50 cm) temkinli davranıp "yol yok" diyebilir.

## Tamponla ilgili bulgu: ön köşeler kör

LiDAR yerden 256 mm'de tarar, daha alçak hiçbir şeyi görmez. Üç ToF sensörü (−30°, 0°, 30°) ise burnun yanını
görmez. Rover dönerken köşesini oradaki alçak bir engele sürtebilir. `corner.py` tam bu durumu dener:

| | Temas |
|---|---|
| 3 sensör, düz sürüş | 13 / 60 |
| 3 sensör, bakılmamış zemine girmekten kaçınan sürüş (şu anki yazılım) | 0 / 60 |
| ±45° çifti eklenince, düz sürüş | 0 / 60 |
| ±50° çifti eklenince, düz sürüş | 2 / 60 |

±45° yuvaları `~/rc-car-stm32-fpga` kopyasındaki tampona çizildi. ±60° olmuyor: CAD'e göre sensör orada kendi
çamurluğunu görüyor. `rover/params.py` hâlâ üç sensöre göre; iki sensör daha takılınca `TOF` listesine
(±45°, x 0,163, y ±0,074) ve `autonomy.py`'deki `TOF_STOP`'a eklenmeli.

## Simülasyonun göstermediği şeyler

- Oda iki boyutlu. Eşik, halı, kablo ve masa tablası gibi şeyler yok.
- İnsan gibi kendi hareket eden engel yok; engeller sonradan eklenebilir ama yerinde durur.
- Cam, ayna ve LiDAR'ı yutan siyah yüzeyler yok.
- Kamera, çizgi takibi, pusula ve kumanda (elle müdahale, ölü adam anahtarı) yok.
- Alçak engeller yalnızca önden görülür. Rover bu yüzden yalnızca sıkışınca ve az önce geçtiği yerden geri gider.
