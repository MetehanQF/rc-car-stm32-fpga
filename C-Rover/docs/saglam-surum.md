# Sağlam sürüm: insert somunlu, PETG

Deneme sürümü (PLA) bitince basılacak. Araç aynı araç: dış ölçüler, sensör yerleri ve kartlar değişmez. Fark, vidaların
plastiğe diş açmak yerine M3 insert somuna girmesi. Deneme sürümünün dosyaları olduğu gibi durur.

- Çizim: [`rover_saglam.py`](../mechanical/rover_saglam.py). Ölçüleri `rover.py`'den alır; orada yapılan düzeltme buraya da
  geçer, sonra bu dosyayı yeniden çalıştırıp Bambu projelerini yenilemek gerekir
- Baskı dosyaları: `mechanical/saglam/baski/`, her grubun klasöründe bir `.3mf`
- Ayar: PETG, 4 duvar, %25 gyroid, 0,20 mm katman

## Önce dene

`00_insert_deneme` (18 dk, 2 g): 4,2 / 4,4 / 4,6 mm delikli çubuk; delikler yandaki 1, 2, 3 noktayla işaretli. Modelde 4,4 var.
Düz giren, dönmeyen ve plastiği taşırmayan deliği seç; 4,4 değilse `rover_saglam.py`'deki `INSERT_D` değişir. Çubuğu, aracı
basacağın filamentle bas.

## Somunlar ve vidalar

M3, dış çap 5, boy 5 mm (RhinoLab RHN-500478, No4). Gereken 72, yedeklerle 80 adet.

| Yer | İnsert | Vida |
|---|---|---|
| Kart yuvaları → kapak: STM32 (4), Pi 5 (4), ESP32 (2) | 10 | M3 × 8 |
| IMU tutucusu → kapak | 2 | M3 × 8 |
| 10 kΩ kartı ve tutucusu → kapak | 2 | M3 × 10 |
| Kabin → kapak | 4 | M3 × 12 |
| Kapak → gövde | 8 | M3 × 12 |
| Batarya kapağı → gövde | 4 | M3 × 10 |
| Gövde birleşimi | 10 | M3 × 8 |
| BTS7960 → ayaklar | 8 | M3 × 10 |
| Regülatör tablaları → ayaklar | 8 | M3 × 10 |
| XL4016 → tablası | 4 | M3 × 8 |
| ESP32 kapağı → yuvası | 4 | M3 × 12 |
| Tavan rafı | 4 | M3 × 12 |
| LiDAR direği | 4 | M3 × 8 |

Kart yuvalarında M3 × 10 kullanma: vida ucu kapağın altından çıkar, batarya 4 mm aşağıda. Kapağın altında artık somun yok,
yuvalar kapak gövdeye takılıyken sökülür.

İnsert konmayan yerler: jantın kilit halkası (duvar 6 mm, sığmaz), LM2596'nın ayakları (yanında lehim noktaları var), M2 sensör
vidaları; tampon, çamurluk ve kamera vidaları (eskisi gibi normal somunlu). Tekerlekler zaten PETG ve TPU, yeniden basılmaz.

## Sıra

1. İnsert'leri parçalar ayrıyken bastır; PETG için havya 230–250 °C, üstü yüzeyle aynı hizada kalsın
2. Gövde birleşimindeki 10 insert arka gövdenin bindirme plakalarının **dış yüzüne** girer. İki gövde birleşince oraya ulaşılmaz
3. Batarya kapağının vidaları yer değiştirdi: köşeler yerine iki uzun kenarda. Eski alt kapak yeni gövdeye uymaz
4. Deneme sürümünün kapağı ya da gövdesi bu parçalarla karıştırılmaz: delikler 4,4 mm, insert'siz vida tutmaz

## Baskı süreleri

| Proje | Süre | PETG |
|---|---|---|
| `02_govde/govde.3mf` (2 tabla) | 16 sa 46 dk | 566 g |
| `04_camurluk_tampon/camurluk_tampon.3mf` (4 tabla) | 10 sa 41 dk | 337 g |
| `05_kapak/kapak.3mf` (3 tabla) | 7 sa 52 dk | 226 g |
| `06_kabin/kabin.3mf` (2 tabla) | 5 sa 15 dk | 183 g |
| `07_ust/ust.3mf` | 2 sa 54 dk | 73 g |
| `08_regulator_tablalari/regulator_tablalari.3mf` | 45 dk | 17 g |
| `09_zemin_sensoru/zemin_kollari.3mf` | 45 dk | 14 g |
| Toplam | 44 sa 58 dk | 1416 g |

Ön tamponu ve camları koyu filamentle bas (projede siyah); açık renk PETG mesafe sensörlerinin ışığını geçirebilir.
XL4016 gelince delik aralığını (54,6 × 34,1) ölçmeden o tablayı basma.
