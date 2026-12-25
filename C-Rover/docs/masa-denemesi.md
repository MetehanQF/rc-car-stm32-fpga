# Masa denemesi

Gövde basılırken STM32, ESP32, motor sürücüler ve iki motorla yapılacak ilk gerçek deneme. Amaç: simülasyonda çalışan
yazılımın gerçek kartlarda da aynı davrandığını görmek. Yedi aşama var; **her aşamanın sonunda ne görmen gerektiği yazıyor.
Görmediysen sonrakine geçme.**

İlk dört aşama yalnız USB ile yapılır, batarya bağlanmaz. Yanlış bir şey yaparsan en fazla motor dönmez.

## Gerekenler

| Aşama | Parça |
|---|---|
| 1–4 | STM32F407 Discovery, ESP32 DevKit V1, iki USB kablosu (Discovery'ninki mini-USB), dişi-dişi jumper, multimetre, telefon |
| 5–7 | ayrıca LM2596, 2 BTS7960, 2 motor, batarya, KCD2 anahtar, 5 × 10 kΩ, **10 A sigorta ve yuvası**, acil stop |

- **Sigorta gelmediyse 4. aşamada dur.** Batarya kısa devrede çok yüksek akım verir; sigortasız bağlama.
- Acil stop gelmediyse onun yerine EN hattına **çekip çıkarabileceğin tek bir jumper** koy. Çekince motorlar durmalı.
- Beşinci 10 kΩ EN hattı için. Batarya ölçümü de istersen 5 tane daha gerekir (aşama 7'nin sonu).

## Hazırlık

1. Kodu indir: [rover-software.zip](https://github.com/MetehanQF/rc-car-stm32-fpga/archive/refs/heads/rover-software.zip). PR
   birleştirildiyse depodaki `main`'i indir.
2. Bilgisayara **STM32CubeProgrammer** (ST'nin sitesinden, ücretsiz) ve **Arduino IDE** kur.
3. Arduino IDE'de: kart yöneticisinden **esp32** (Espressif, 4.0.0), kütüphane yöneticisinden **WebSockets** (Markus Sattler, 2.7.2).

---

## Aşama 1 — STM32 tek başına

**Bağla:** Yalnız bir jumper: Discovery'de **PD1 → 3V**. Bu, "acil stop basılı değil" demek. Başka hiçbir şey bağlama.

**Yükle:**

1. Discovery'yi **CN1**'den (mini-USB) bilgisayara bağla.
2. STM32CubeProgrammer'da sağ üstte **ST-LINK** seç, **Connect**'e bas.
3. *Erasing & programming* sayfasında dosya olarak `rover.bin`'i, başlangıç adresi olarak `0x08000000`'ı ver.
4. *Verify programming* ve *Run after programming* işaretli olsun, **Start Programming**'e bas.

`rover.bin` sende yoksa `firmware/stm32` klasöründe `make` onu `build/` içine yazar.

**Görmen gereken:** Mavi ve siyah düğmelerin arasında artı biçiminde dizili dört LED'den **kırmızı olan yanıp söner**, diğer üçü söner.
(USB'nin yanındaki kırmızılar hep yanar, onlar kartın kendi ışıkları.)

| Dene | Kırmızı LED |
|---|---|
| PD1'i 3V'tan çıkarıp **GND**'ye tak | sürekli yanar (acil stop) |
| PD1'i yeniden **3V**'a tak | yanıp söner (bekliyor) |

Bu ikisi çalıştıysa saat, program ve acil stop okuması doğru.

## Aşama 2 — ESP32 tek başına

**Yükle:**

1. `firmware/esp32/bridge` klasöründe `config.example.h`'yi kopyala, kopyanın adını `config.h` yap.
2. İçinde `WIFI_AP_PASSWORD`'e en az 8 karakterlik kendi parolanı yaz. `RADIO_KEY` boş kalsın; o kumanda için.
3. Arduino IDE'de `bridge.ino`'yu aç, kart olarak **ESP32 Dev Module** seç, portu seç, yükle. "Connecting…" yazısında kalırsa
   karttaki **BOOT** düğmesini basılı tut.
4. Seri monitörü 115200'de aç, karttaki **EN** düğmesine bas.

**Görmen gereken:** Seri monitörde
`rover bridge: network C-Rover open, page http://192.168.4.1, controller none (no RADIO_KEY)`

Telefonu **C-Rover** ağına bağla; sayfa açılmazsa `http://192.168.4.1` yaz. Telefon "internet yok" diye ağdan ayrılmak
isterse "yine de kal" de. Sayfada **STM32 susuyor** yazmalı; daha bağlamadık, doğrusu bu.

## Aşama 3 — İkisi birlikte

**Bağla:** Önce iki USB'yi de çek.

| ESP32 | STM32 |
|---|---|
| GPIO16 (RX2) | PA2 |
| GPIO17 (TX2) | PA3 |
| GND | GND |

PD1 → 3V dursun. İki kartı da USB'ye tak. **5V ya da 3V hatlarını birbirine bağlama**, yalnız GND.

**Görmen gereken:** Telefonda bir iki saniye içinde **Sürebilirsin** yazmalı; STM32'de kırmızı LED
sönmeli, yeşil yanıp sönmeli.

| Dene | Sonuç |
|---|---|
| Çubuğu yukarı it | sayfada SOL ve SAĞ %30 |
| Sağa it | SOL %30, SAĞ −%30 |
| Bırak | ikisi hemen %0 |
| **DUR**'a dokun | *DUR kilitli*; çubuk işe yaramaz. Yeniden dokununca açılır |
| İterken telefonun Wi-Fi'ını kapat | yeşil LED yarım saniye içinde söner |
| İterken PD1'i GND'ye al | *Acil stop*, %0. 3V'a dönünce çubuğu bırakmadan hareket etmez |
| İterken Discovery'nin **siyah** düğmesine bas | %0; çubuğu bırakmadan geri gelmez |

## Aşama 4 — Motor sinyallerini ölç

Motor ve sürücü hâlâ yok. Multimetre DC voltta, siyah uç GND'de. Hız **Yavaş**'ta, çubuk sonuna kadar itili.

| Çubuk | PC6 | PB5 | PB0 | PB1 |
|---|---|---|---|---|
| ortada | 0 V | 0 V | 0 V | 0 V |
| yukarı | ~0,9 V | 0 V | ~0,9 V | 0 V |
| aşağı | 0 V | ~0,9 V | 0 V | ~0,9 V |
| sağa | ~0,9 V | 0 V | 0 V | ~0,9 V |

3 V'un %30'u olduğu için 0,9 V çıkar. *Hızlı*'da yaklaşık 3 V olur. **Bir tarafta iki pinde birden voltaj görürsen dur ve
bana yaz**; aynı anda ikisi hiç açık olmamalı.

---

## Aşama 5 — Besleme hattı

**Buradan sonra batarya var. Sigorta şart. İki USB kablosunu da çek; besleme LM2596'dan gelecek.**

1. **Batarya artı → sigorta → KCD2 anahtar → LM2596 IN+.** Batarya eksi → LM2596 IN−. LM2596'nın çıkışına henüz bir şey bağlama.
   Bataryayı en son tak.
2. Anahtarı aç, çıkışı ölç, vidasını çevirerek **5,0 V**'a ayarla. Ayarlamadan kart bağlama: ilk hâlinde 12 V'a yakın verebilir ve
   kartları yakar.
3. Anahtarı kapat. LM2596 OUT+ → Discovery **5V** ve ESP32 **VIN**; OUT− → ikisinin GND'si.
4. Anahtarı aç: 3. aşamadaki gibi telefonda **Sürebilirsin** yazmalı.

Bu aşamadan sonra USB takacaksan önce anahtarı kapat ve o kartın 5 V telini çıkar.

## Aşama 6 — Sürücüler, motorsuz

Anahtar kapalıyken bağla. İki BTS7960'a aynı şekilde:

| BTS7960 pini | Nereye |
|---|---|
| 1 RPWM | sol sürücü **PC6**, sağ sürücü **PB0** |
| 2 LPWM | sol sürücü **PB5**, sağ sürücü **PB1** |
| 3 R_EN ve 4 L_EN | iki sürücünün dört EN pini birbirine: **EN hattı** |
| 5 R_IS, 6 L_IS | boş |
| 7 VCC | LM2596 5 V |
| 8 GND | ortak GND |

**EN hattı:** LM2596 5 V → acil stopun NC kontağı (ya da tek jumper) → EN hattı. EN hattından GND'ye **10 kΩ**. EN hattından
STM32 **PD1**'e bir tel; önce PD1'deki 3V jumper'ını çıkar.

**Dört direnç daha:** PC6, PB5, PB0, PB1'in her birinden GND'ye 10 kΩ. STM32 açılırken ve yüklenirken pinler boşta kalır; bu
dirençler o sırada motorların kıpırdamasını önler.

**Motor beslemesi:** Anahtardan sonraki artı → iki sürücünün **B+**'sı, batarya eksi → **B−**. Motorları daha bağlama. 16 AWG kablo kullan.

Bağlamayı bitirince bir kez daha bak: **B+ ile B− ters olmamalı** (ters bağlantı sürücüyü anında yakar), 5 V hattı B+'ya değmemeli.

**Görmen gereken:** Anahtarı aç; telefonda **Sürebilirsin**. Acil stopa bas (ya da jumper'ı çek): **Acil stop** yazmalı. Hiçbir
parça ısınmamalı.

## Aşama 7 — Motorlar

1. Anahtarı kapat. Her sürücünün **M+ / M−** çıkışına bir motor bağla. Motorları mengeneyle ya da bantla masaya sabitle;
   miline tel, saç, kol değmesin.
2. Anahtarı aç, **Yavaş**'ta çubuğu hafifçe yukarı it.

**Görmen gereken:** İki motor da döner, *yukarı* ile *aşağı* ters yönler. Hangi yönün "ileri" olduğu motor gövdeye takılınca
belli olur; o zaman yanlış dönenin M+ ile M−'sini değiştirirsin.

Şimdi asıl denemeler. **Hepsi geçmeli:**

| Dönerken | Olması gereken |
|---|---|
| çubuğu bırak | hemen durur |
| **DUR** | hemen durur, kilitli kalır |
| telefonun Wi-Fi'ını kapat | yarım saniye içinde durur |
| ESP32'nin GND dışındaki iki telinden PA3'e gideni çek | yarım saniye içinde durur |
| Discovery'nin siyah düğmesine bas | durur; çubuk bırakılmadan dönmez |
| **acil stop** | anında durur; bırakınca **kendiliğinden dönmez** |

Sonra beş dakika *Orta* hızda çalıştır; sürücülere, motorlara ve LM2596'ya dokun. Elini tutamayacağın kadar ısınan varsa dur.

**Batarya göstergesi (isteğe bağlı):** Anahtardan sonraki artıdan PC1'e seri 4 × 10 kΩ, PC1'den GND'ye 1 × 10 kΩ. Önce orta
noktayı ölç: dolu bataryada **2,5 V civarı** olmalı, 3 V'u geçiyorsa bağlama. Doğruysa telefonda batarya voltajı çıkar.
Bölücüyü takmadan önce orada anlamsız bir voltaj görünebilir; PC1 boşta olduğu içindir, yok say.

---

## Olmazsa

| Belirti | Önce buna bak |
|---|---|
| CubeProgrammer kartı görmüyor | kablo yalnız şarj kablosu olabilir; CN1'e takılı mı; CN3'teki iki jumper yerinde mi |
| Kırmızı LED sürekli yanıyor | PD1 3V'ta mı (ya da EN hattında 5 V var mı) |
| Hiçbir kullanıcı LED'i yanmıyor | yükleme doğrulandı mı, adres `0x08000000` mı; siyah düğmeye bas |
| Sayfada *STM32 susuyor* | GPIO16–PA2 ve GPIO17–PA3; GND ortak mı; iki teli yer değiştir |
| *Çubuğu bırak* yazısı gitmiyor | GPIO17–PA3 teli: STM32 konuşuyor ama telefonu duymuyor |
| Motor bir yöne dönüyor, diğerine dönmüyor | o tarafın LPWM teli; dört EN pini de bağlı mı |
| Motor ötüyor ama dönmüyor | *Orta*'yı dene; yavaşta kalkmıyorsa not et, yazılımda ayarlarız |
| Motor kalkarken kart yeniden başlıyor | GND'leri tek noktada topla, motor kablolarını sinyal tellerinden ayır; batarya dolu mu |

## Bana ne yaz

Hangi aşamaya kadar geldiğini, geçmeyen satırı ve LED'lerin o andaki hâlini yaz. Bir de şunları not et, yazılımdaki
varsayımların yerine koyacağım:

- [ ] Motorların dönmeye başladığı en düşük hız (sayfadaki yüzde)
- [ ] Çubuk bırakılınca motorların durması ne kadar sürüyor
- [ ] Beş dakika sonunda ne ısındı
- [ ] İki motorun hızı gözle aynı mı

Kumanda, sensörler ve LiDAR gelince onların adımları kendi klasörlerinde: [`firmware/controller`](../firmware/controller/README.md),
[`firmware/stm32`](../firmware/stm32/README.md), [`software`](../software/README.md).
