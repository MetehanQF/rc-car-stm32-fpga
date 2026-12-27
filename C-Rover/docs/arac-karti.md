# Araç kartı: aynı Pi 5, evde sunucu, araçta rover

Raspberry Pi 5 açılırken önce microSD karta, kart yoksa SSD'ye bakar (`BOOT_ORDER=0xf461`). Bu yüzden:

- **Evde**, Waveshare setinde ve kartsız: SSD'den açılır, bugünkü sunucudur.
- **Araçta**, setten çıkarılmış ve kart takılı: rover olarak açılır. Set ve SSD evde kalır.

SSD bağlı kalsa bile kart takılıyken bu sistem onu görmeyecek şekilde ayarlanır.

Araçtayken **car.metehantech.com açık kalır**, çünkü panel ve Cloudflare tüneli kartta da vardır. clan, status, cloud, ev
otomasyonu ve kameralar o sırada **kapalıdır**. Ana sayfa ve portfolyo GitHub'da durduğu için etkilenmez.

> Betikler boş bir Debian 13'te denendi. Gerçek bir kartta ve gerçek araçta henüz denenmedi.

## Gerekenler

- microSD kart, en az 16 GB (32 GB rahat eder), ve bilgisayar için kart okuyucu
- Setsiz Pi için resmî **Raspberry Pi Active Cooler** (fişi karttaki 4 pinli FAN girişine) ve masada kullanmak için USB-C
  güç adaptörü
- Araçta: XL4016'dan (5,1 V) Pi'nin **USB-C** girişine kısa ve kalın bir kablo. Set üzerindeki vidalı klemens artık yok

## 1. Kartı yaz (Windows'ta)

[Raspberry Pi Imager](https://www.raspberrypi.com/software/) ile:

1. Cihaz: **Raspberry Pi 5**
2. İşletim sistemi: **Raspberry Pi OS (other) → Raspberry Pi OS Lite (64-bit)**
3. Depolama: microSD kart. **Doğru diski seçtiğine bak, seçilen disk silinir.**
4. Ayarlar: bilgisayar adı `rover`; bir kullanıcı adı ve parola; evdeki Wi-Fi'nin adı ve parolası, ülke TR; **SSH açık**.

## 2. Tünelin anahtarını hazırla

Cloudflare panelinde tünelini (metehantech-pi) aç ve kurulum komutunu kopyala. İçinde `eyJ` ile başlayan uzun bir metin var;
komutun tamamını kopyalasan da olur.

- Bu anahtar **bütün** sitelerinin tüneline ait. Kimseye gönderme, sohbete yapıştırma.
- Yalnız Vaultwarden'a koyma: kurulum sırasında sunucu kapalı olacak, oradan açamazsın.

## 3. Sunucuyu kapat, kartı tak

```bash
sudo poweroff
```

Pi'nin ışığı kırmızıya dönüp sabit kalınca fişi çek. Pi'yi setten çıkar (SSD'nin yassı kablosunun önce kilidini aç, kabloyu
çekme), kartı tak, USB-C adaptöre bağla. **Fişi sunucu çalışırken çekme**;
veritabanları bozulabilir. Kurulum bitene kadar evdeki servisler kapalıdır.

## 4. Kur

Bir iki dakika sonra bilgisayardan bağlan (`KULLANICI`: 1. adımda yazdığın ad):

```bash
ssh KULLANICI@rover.local
```

```bash
sudo apt update && sudo apt install -y git
```

```bash
git clone --depth 1 -b rover-software https://github.com/MetehanQF/rc-car-stm32-fpga.git
```

(PR birleştirildiyse `-b rover-software` kısmını yazma.)

```bash
cd ~/rc-car-stm32-fpga/C-Rover/software && sudo deploy/setup.sh
```

Betik iki şey sorar: panel için bir **parola** ve tünelin **anahtarı**. İkisi de yazarken görünmez. Sonra:

```bash
sudo reboot
```

Betik, sistem microSD karttan açılmamışsa hiçbir şeye dokunmadan durur; yanlışlıkla sunucuda çalıştırırsan zarar vermez.

## 5. Denetle

Bir dakika sonra yeniden bağlan:

```bash
~/rc-car-stm32-fpga/C-Rover/software/deploy/check.sh
```

Hiçbir şeyi değiştirmez; yalnız `tamam` ya da `SORUN` yazar, sorunun yanında ne yapacağını söyler. Masada araca bağlı
değilken STM32, LiDAR ve kamera için `SORUN` yazması normaldir. Şu ikisi mutlaka `tamam` olmalı:

- Sistem microSD kartta
- Sunucu diski bu sistemden görünmüyor

car.metehantech.com'u aç. Sol üstte **"Gerçek araç"** yazmalı.

## 6. Telefonun internetini ekle (ev dışında sürmek için)

Telefonda internet paylaşımını aç, sonra:

```bash
sudo nmtui
```

"Activate a connection" ile telefonunun ağını seç. Pi iki ağı da hatırlar. Telefonda **5 GHz** seçeneği varsa onu kullan:
kumanda 2,4 GHz'te konuşuyor. İnternet yoksa araç yine sürer, yalnız panel açılmaz; durdurmak için kumanda ve acil stop
her zaman çalışır.

## Her seferinde

| Araca takarken | Sunucuya dönerken |
|---|---|
| 1. Sunucuda `sudo poweroff` | 1. Araçta `sudo poweroff` |
| 2. Işık sabit kırmızı olunca fişi çek | 2. Işık sabit kırmızı olunca araçtaki anahtarı kapat |
| 3. Pi'yi setten çıkar, **kartı şimdi tak** | 3. Kabini kaldır (4 vida), Pi'yi mandaldan çıkar |
| | 4. **Kartı çıkar**, Pi'yi sete ve SSD'ye yeniden bağla |
| 4. Kabini kaldır (4 vida), Pi'yi yuvasına mandalla: USB öne, kart arkaya | 5. Fişi tak, clan/status/cloud açılıyor mu bak |
| 5. USB-C, LiDAR, kamera ve STM32'nin üç telini tak (Pi pin 8 = TX, 10 = RX, 6 = GND), kabini kapat | |
| 6. Anahtarı aç, panelde "Gerçek araç" yazısını gör | |

SSD evde olduğu için kart okunmazsa Pi hiç açılmaz; sunucunun verisi tehlikeye girmez. SSD bağlıyken denersen ve panelde
**"Sanal araç"** yazarsa kart okunmamış, sunucu açılmış demektir: sürme, düzgün kapat.

Pi'yi setten her söküşte kablo ve yuvalar biraz yıpranır. Sık sürmeye başlayınca araca ayrı bir Pi 5 almak daha iyi.

## Güncellemek

```bash
cd ~/rc-car-stm32-fpga && git pull && sudo C-Rover/software/deploy/setup.sh && sudo systemctl restart rover
```

## Evi tanıtmak

İlk açılışta aracı kumandayla bütün odalarda yavaşça gezdir; harita sitede büyürken görürsün. Bir metre gittikten sonra
kendiliğinden kaydedilir. Sonraki açılışlarda aracı evin herhangi bir yerine koyabilirsin, birkaç saniyede nerede olduğunu
bulur. Yeni eve taşınırsan ya da harita bozulursa panelden "Haritayı sil" de ve yeniden gezdir.

Gezdirdikten sonra panelde **Ev** sekmesinden odalara ad ver ve girmesini istemediğin yerleri çiz. Her sürüşten önce **Araç**
sekmesindeki denetime bak.

## Aklında olsun

- **Kart kaybolursa** tünelin anahtarını Cloudflare'den yenile, yeni anahtarı sunucuya da koy.
- **Araca ileride ayrı bir Pi alırsan** aynı betik çalışır, ama ona **yeni bir tünel** aç. Aynı anahtarla iki bilgisayar aynı
  anda açık olursa Cloudflare ziyaretçileri rastgele ikisine dağıtır; sitelerin yarısı açılmaz.
- **Bataryayı sonuna kadar bitirme.** Kart da ani kesintide bozulabilir; bozulursa 1. adımdan yeniden yazılır, kaybolacak
  bir verisi yoktur.
