# LiDAR denemesi: araç bitmeden evin haritası

Yalnız RPLIDAR C1 ve bir bilgisayar gerekir. LiDAR'ı evde gezdirirsin, harita ekranda büyür. Sonunda iki şey öğreniriz:
LiDAR evin duvarlarını doğru görüyor mu, ve araç odaların hepsine sığıyor mu.

Durum: yalnız simülatörde denendi (13–17 metrelik dairelerde konum hatası en çok 25 cm). Gerçek LiDAR'la ve Windows'ta
denenmedi.

## Hazırlık (Windows)

1. [Kodu indir](https://github.com/MetehanQF/rc-car-stm32-fpga/archive/refs/heads/rover-software.zip) ve aç.
2. [Python](https://www.python.org/downloads/) kur. Kurarken **Add python.exe to PATH** kutusunu işaretle.
3. PowerShell'de: `pip install numpy scipy pyserial`
4. LiDAR'ı kendi USB kartıyla bilgisayara tak. **Aygıt Yöneticisi → Bağlantı Noktaları**'nda "CP210x … (COM5)" gibi bir
   satır çıkmalı; numarası sende başka olabilir. Çıkmıyorsa Silicon Labs'in CP210x sürücüsünü kur.

Önce LiDAR'sız dene: `C-Rover\software` klasöründe `python walk.py --virtual`. Tarayıcı açılır, uydurma bir daire gezilir.

## LiDAR'ı yerleştir

- **Yerden yaklaşık 25 cm yukarıda** ve düz dursun; araçta da orada olacak. Elde tutma: tekerlekli bir kutuya, oyuncak arabaya
  ya da alçak bir sehpaya bantla.
- Üstündeki **üçgen ileri** baksın.
- **Sen arkasında yürü.** Program arkadaki 1,3 metreyi yok sayar, önünde durursan seni duvar sanabilir.

## Gez

```
python walk.py COM5
```

Linux'ta `python3 walk.py /dev/ttyUSB0`. Port "izin yok" derse: `sudo usermod -aG dialout $USER`, sonra oturumu kapatıp aç.

- Yavaş yürü, köşelerde ağır dön. Kapıları açık bırak, evde başkası dolaşmasın.
- Bütün odalara gir, başladığın yere geri dön.
- **Yerini kaybetti** yazarsa dur ve bekle. Bulamazsa az önce geçtiğin bir yere dön.
- Bitince **Bitir ve kaydet**. `harita` klasöründe iki dosya oluşur.

## Haritaya bak

| Gördüğün | Anlamı |
|---|---|
| Yeşil zemin | araç buralara gidebilir |
| Kahverengi zemin | sığmaz ya da yol yok (araç 32 cm, en az 37 cm açıklık ister) |
| Haritada olmayan cam duvar ya da boy aynası | LiDAR onu görmüyor. Araçta orayı **yasak bölge** çiz |
| Çift ya da kaymış duvar | konum kaymış; daha yavaş bir daha gez, sürerse `tarama-….npz`'yi bana gönder |
| Merdiven boşluğu düz zemin gibi | beklenen bu: LiDAR boşluğu göremez. Önünü kapat |

## Araca ver

`ev-….rover` dosyasını sakla. Araç bitince panelde **Araç → Yedeği yükle** ile ver: araç evi baştan tanır, yerini kendisi bulur.
Eşyaların yeri biraz değişmişse sorun olmaz.
