# Rover: otonomi, kontrol paneli ve simülatör

Prototip 02'nin Raspberry Pi'sinde çalışacak yazılım ve onu araç bitmeden deneyen sanal
araç. Rover bilmediği bir odada haritayı kendisi çıkarır, konumunu bulur ve panelde gösterdiğin yere gider.

Durum: simülasyonda denendi, **araçta denenmedi.**

![Kontrol paneli, sanal araçla](gorseller/panel.png)

## Bilgisayarda dene

Linux gerekir. Bütün komutlar bu klasörde (`C-Rover/software`) çalışır.

```bash
python3 virtual.py
```

İki adres yazar:

- <http://127.0.0.1:8091>: **kontrol paneli**, araçtakinin aynısı. Harita, kamera, sensörler, hedef verme, DUR.
- <http://127.0.0.1:8092>: **sanal oda ve kumanda.** Aracın gerçek yeri, kumandanın anahtarları, önüne kutu bırakma,
  sensör ve kablo bozma.

Araçta çalışacak program (`drive.py`) burada **olduğu gibi** çalışır. Karşısında gerçek seri portlar gibi davranan sanal
bir araç vardır: STM32'nin gerçek programı, LiDAR'ın kendi protokolünü konuşan sahtesi, sahte sensörler ve kamera.

Tek oda yerine bütün bir daire için `python3 virtual.py --house 3`: haritası ve oda adları hazır gelir, araç açılınca
yerini bulur. `--data KLASÖR` haritayı, sürüş kayıtlarını ve fotoğrafları kapanınca da saklar.

`--people 2` daireye yürüyen iki kişi koyar.

Yalnız otonomiyi izlemek için eski sade ekran da duruyor: `python3 run.py`, sonra <http://127.0.0.1:8090>.

Yere bant yapıştırılmış bir oda için `--track bends`, `corners`, `gaps`, `crossing` ya da `lane`.

Gerekenler: `numpy`, `scipy`, `Pillow`; sanal araç için ayrıca `gcc`. STM32'nin programı `../firmware/stm32`'den
derlenir.

## Araçta çalıştır

Pi'yi baştan kurmak için hazır betik var: `sudo deploy/setup.sh`, sonra `deploy/check.sh`. Adımları
[`docs/arac-karti.md`](../docs/arac-karti.md)'de. Tek tek denemek için:

1. Seri hattı aç ve STM32'yi dene: [`firmware/stm32`](../firmware/stm32/README.md).
2. LiDAR'ı tek başına dene. Dört yöndeki en yakın mesafeleri yazar; önüne geçince `front` küçülmeli:
   `python3 -m rover.lidar /dev/ttyUSB0`
3. Panele parola ver: `python3 -m panel.access`. Parola yoksa program açılmaz.
4. `python3 drive.py --stm32 /dev/ttyAMA0 --lidar /dev/ttyUSB0`
5. Kendiliğinden açılması için `deploy/rover.service`; `setup.sh` yerine koyar.

Panel yalnız Pi'nin kendisini dinler (`127.0.0.1:8091`). Dışarıdan Cloudflare tüneliyle açılır.

### Panel neyi yapar, neyi yapamaz

- **Tek başına aracı süremez.** Hedef verilse de STM32, otonomiye ancak kumanda açık, MOD = OTONOM ve OTONOM anahtarı
  açıkken izin verir. Kumandayı tutan kişi her an çubukla ya da STOP'la araya girer.
- **DUR** hedefi iptal eder. Acil stopun yerini tutmaz: internet kesilirse çalışmaz.
- Beş dakika boyunca sürme izni verilmeyen hedef silinir; anahtar saatler sonra açılınca araç eski hedefe gitmez.
- İnternetten çubukla sürüş yoktur. Gecikme ve kopma yüzünden güvenli değil; elle sürüş kumandada ve telefon sayfasında.
- Kamera yalnız biri bakarken çalışır.
- Beş yanlış paroladan sonra o adres bir dakika bekler. Oturum yedi gün ya da program yeniden başlayana kadar sürer.

### Panelde ne nerede

- **Harita:** Dokununca hedef, sürükleyince gezme, iki parmakla ya da tekerlekle yakınlaştırma. Sağ alttaki düğmeler
  yakınlaştırır, aracı ortada tutar ve bütün haritayı gösterir. Adı olan odaların zemini ayrı renktedir. Duvarlar göze
  düzgün görünsün diye yumuşatılır; rota hesabı ham haritayı kullanır.
- **Sürüş:** Kamera ("Büyüt" haritayla yerini değiştirir), gideceği yol görüntünün üstünde, ön sensörler, hız ve ad
  verilmiş yerler. Kamera eğimi yanlış girilmişse çizilen yol zemine oturmaz.
- **Yerdeki çizgi** (Sürüş sekmesinde): “Çizgiyi izle” ve “Şeritte git”. Aşağıda anlatılıyor.
- **Ev:** Eve dön, yerlere ad verme, tur (sırayla birkaç yer, istenirse her birinde fotoğraf), yasak bölgeler, fotoğraflar.
- **Kayıtlar:** Son 100 sürüş haritada yeniden oynatılır. Bu sırada üstteki durum ve DUR canlı kalır.
- **Araç:** Sürüş öncesi denetim, bildirimler, ölçüler, evin yedeği (indir, yükle), haritayı silme.

**Kendiliğinden yaptıkları** (ikisi de sen istersen, Ev sekmesinde): batarya azalınca eve dönmek ve belli saatlerde tur atmak. İkisi için
de kumanda açık ve OTONOM'da olmalı. Planlı tur on dakika içinde başlayamazsa atlanır ve bildirim gelir.

**Yasak bölge** yalnız otonomiyi bağlar; kumandayla sürerken etkisi yoktur. Merdiven gibi tehlikeli bir yer için tek
başına güvenme, önünü kapat: konum birkaç santimetre, araç taşınınca birkaç saniye yanılabilir. Bir bölgenin içine
taşınan araç en kısa yoldan dışarı çıkar.

**Bildirim** tarayıcının kendi servisinden geçer (Google, Mozilla, Apple). O servise yalnız "haber var" gider; ne olduğunu
telefon doğrudan araçtan sorar. Araçta internet yoksa gelmez.

**Ölçüler** `~/.config/rover/measures.json` dosyasına yazılır ve program yeniden başlar (araç dururken). Batarya yüzdesi
voltajdan tahmindir, motorlar çekerken düşer.

Kayıtlar `~/.local/share/rover` altındadır: `map.npz`, `home.json` (yerler ve bölgeler), `drives/`, `photos/` (en yeni 200).

## Klasörler

| Klasör | İçinde ne var | Araca gider mi |
|---|---|---|
| `rover/` | haritalama, konum bulma, rota, direksiyon; STM32, LiDAR ve kamera bağlantıları | evet |
| `panel/` | kontrol paneli ve girişi | evet |
| `drive.py`, `deploy/` | araçtaki program ve servisi | evet |
| `sim/`, `virtual.py` | oda, araç fiziği, sahte sensörler, sanal araç | hayır |
| `walk.py` | yalnız LiDAR'la evin haritası ([rehber](../docs/lidar-denemesi.md)) | hayır, bilgisayarda çalışır |
| `web/`, `run.py` | sade simülatör ekranı, `walk.py`'nin sayfası | hayır |

`rover/` simülatörden hiçbir şey kullanmaz; bunu bir test denetler.

## STM32 bağlantısı

Pi, saniyede 50 kez sol ve sağ hızı seri hattan gönderir. STM32 durumunu, jiroskopu ve beş mesafeyi geri gönderir. **Son
söz STM32'nindir:** otonomi yalnız kumanda açık, MOD = OTONOM ve otonomi anahtarı açılmışken sürer.

- **Başkası sürerken** otonomi "dur" gönderir, hedefi saklar ve nerede olduğunu izlemeyi sürdürür. Sıra yine ona
  gelince (anahtar kapatılıp açılınca) kaldığı yerden devam eder.
- **Hız anahtarı** otonomiye bildirilir; rota baştan o hıza göre çizilir.
- **Pi programı takılırsa** hatta hiçbir şey gitmez, STM32 300 ms sonra durdurur.
- **LiDAR, jiroskop ya da bir mesafe sensörü 0,3 saniye susarsa** otonomi durur, ölçümler gelince kendiliğinden sürdürür.
- **Kablo ya da USB çıkarsa** port saniyede bir yeniden açılmaya çalışılır.

Kabloyla ilk deneme adımları [`firmware/stm32`](../firmware/stm32/README.md) içinde.

## Nasıl çalışıyor

1. **Konum:** Araçta enkoder yok. Yön jiroskoptan, hız verilen komuttan tahmin edilir. Her LiDAR turu haritayla
   eşleştirilip bu tahmin düzeltilir. Araç dönerken eğrilen tarama da burada düzeltilir.
2. **Harita:** 5 cm'lik hücreler. Araç ilerledikçe dörder metre büyür, en çok 80 × 80 m. LiDAR'ın göremediği alçak engeller ayrı katmanda, ön ToF sensörlerinden gelir.
3. **Rota:** Hedefe en ucuz yol 0,6 saniyede bir yeniden hesaplanır. Bilinmeyen yerden geçmek pahalıdır ama serbesttir.
4. **Direksiyon:** Saniyede 10 kez kısa yaylar denenir, bir şeye değecek olanlar elenir, en iyisi seçilir.

## Evin haritası

- **Kaydedilir:** 20 saniyede bir ve program kapanırken `~/.local/share/rover/map.npz` dosyasına (bir daire yaklaşık
  60 kB). Elektrik yazarken kesilirse bir önceki kayıt (`map.npz.before`) kalır. `--data ""` kaydetmeyi kapatır.
- **Açılışta:** Araç kayıtlı haritayı yükler ve gördüğünü evin her yeriyle, her yönde karşılaştırır; bu birkaç saniye
  sürer, araç o sırada kımıldamak zorunda değildir. Bulana kadar panelde "Yerini arıyor" yazar. İki yer birbirine
  benziyorsa seçmez; kumandayla biraz gezdirmek yeter. O arada geçici bir haritayla yine sürülebilir.
- **Kayıt korunur:** Araç yerini bulmadan ve bulduktan sonra bir metre gidip doğrulamadan dosyanın üstüne yazmaz. Başka
  bir evde açılırsa eski harita durur.
- **Elle taşınırsa:** Dururken gördüğü haritaya uymuyorsa çizmeyi bırakır ve yerini yeniden arar.
- **"Haritayı sil"** dosyayı silmez, `map.npz.old` adıyla kenara koyar ve yeni bir haritaya başlar. Yerler ve yasak
  bölgeler o haritaya ait olduğu için `home.json.old` olur.

`python3 house.py` bunu 13–17 metrelik, 4–6 odalı dairelerde dener: önce bütün odaları gezer, sonra çıkardığı haritayla
rastgele yerlerde yeniden açılır ve elle başka yere taşınır.

Simülatörde (26 Aralık 2026, ayar yapılırken kullanılmamış evler):

| Deneme | Sonuç |
|---|---|
| Hiç bilmediği 9 dairede oda oda gezme | 53 / 53 oda, temas yok, konum hatası en çok 4,8 cm |
| Kayıtlı haritayla açılış | 27 / 27, ortalama 4 saniye |
| Elle başka yere taşınma | 72 / 72 |
| Mobilyaların bir kısmı değişmiş ev, tek bakış | 346 denemede yanılma yok; ilk bakışta %96'sında bulur, kalanında biraz gezince |
| Harita daha eksikken kapanıp yeniden açılma | 60 denemede 57; kalanında gezince |
| Bambaşka bir ev | 336 denemenin hiçbirinde kendini eski evde sanmadı |

Gerçek evde denenmedi. Birbirinin aynısı odalar, büyük aynalar ve açık kapılar bunu zorlaştırabilir. Büyük bir dairede
rota hesabı bu Pi 5'te bir kerede 80 ms tutar; STM32 300 ms susunca durduğu için bu sınır izlenmeli.

## Evde yalnız değil: insan, kedi, cam, ayna, merdiven

`python3 lively.py` aracı yürüyen insanların, kedinin, cam duvarın ve boy aynasının olduğu dairelerde; `python3 stairs.py` aşağı inen
merdivenli odalarda dener. İnsanlar aracı görür ve önünde durur; dokunan varsa araç dokunmuştur.

Simülatörde (27 Aralık 2026, 12 daire, 24 hedef):

| Evde | Düzeltmeden önce | Şimdi |
|---|---|---|
| Yürüyen 2 kişi | 9 / 16 hedef, 3 temas, konum hatası 89 cm | 24 / 24, temas yok, 7 cm |
| Kedi | 23 / 24 | 24 / 24, temas yok |
| 2 kişi ve kedi, ayarda hiç kullanılmamış 12 daire | | 23 / 24, temas yok, 6 cm |
| 2 cam duvar | 21 / 24, 31 dokunuş | 24 / 24, 13 dokunuş |
| 2 boy aynası | 24 / 24, 5 dokunuş | değişmedi |

İnsanlı ilk ölçüm 8 dairedeydi ve insanlar araca biraz daha yakın yürüyordu; ikisi birebir aynı deneme değil.

Düzeltilenler: geçen bir bacak artık "alçak engel" diye haritada kalıp kapıyı kapatmıyor; önünde yürüyen kişinin bacakları konum
hesabına girmiyor; yolu kapanan araç yarım dakika bekliyor; bir cama iki kez dokununca aradaki bütün camı hatırlıyor.

**Cam ve ayna** yine de zayıf nokta: LiDAR camı ancak tam karşısından görür, araç bazen dokunarak öğrenir. Oraları panelde yasak
bölge olarak çiz.

**Merdiven** (24 oda, ikişer boşluk):

| Zemin sensörü | Düşen | Hedefe varan |
|---|---|---|
| yok | 4 / 24 | 20 |
| yalnız ortada QTR-8RC | 4 / 24 | 20 |
| ortada QTR-8RC, iki ön köşede FC-51 | 0 / 24 | 24 |

Ortadaki çizgi sensörü tek başına işe yaramıyor, çünkü araç kenara çoğu zaman çapraz yaklaşıyor. Zemin sensörleri takılıysa araç daha
önce basmadığı yerde en çok 0,18 m/s gider; daha hızlısından ön tekerleğe kadarki 5 cm'de duramaz. Boşlukların kenarı haritaya
kaydedilir. Arkada sensör yoktur; araç geriye yalnız bastığı ya da baktığı zeminde gider.

## Çizgi ve şerit

İki ayrı iş, ikisi de panelden başlar, ikisi de kumanda OTONOM'dayken sürer:

- **Çizgiyi izle:** Ön tamponun altındaki QTR-8RC, 19 mm'lik siyah bandı izler. Dik köşeyi döner, 12 cm'ye kadar boşluğu ve kendi
  üstünden geçen çizgiyi düz geçer. Aracı, tamponu çizginin üstüne gelecek biçimde koy.
- **Şeritte git:** Kamera iki çizginin arasını izler. Şeridin genişliğini (bandın ortasından ortasına) panele yaz; virajda kamera
  yalnız dıştaki çizgiyi görür, ortayı bu ölçüden bulur. Aracı şeridin ortasına ve düz bir yere koy.

Ortak kurallar: önü kapanınca bekler, açılınca sürer. Yasak bölgeye girmez. Çizgi biterse, sensör ya da görüntü susarsa durur. Çizgi
zeminden **koyu** olmalı; şerit açık renkli de olabilir. Bandı mobilyadan en az 40 cm uzağa yapıştır.

Şerit için bandı en az 1 m yarıçaplı virajlarla, 46–62 cm genişlikte yapıştır; araç 32 cm.

`python3 track.py` aracı kapalı pistlerde birer tur döndürür, STM32'nin gerçek programıyla. Simülatörde (27 Aralık 2026, ayar yapılırken
kullanılmamış pistler):

| Pist | Tur | Ortalama sapma | En çok |
|---|---|---|---|
| Virajlı çizgi (45 cm yarıçapa kadar) | 8 / 8 | 0,7 cm | 2,2 cm |
| Dik köşeler | 8 / 8 | köşede bilerek dışarı taşar | 21 cm |
| 8 cm'lik boşluklar | 8 / 8 | 0,9 cm | 3,5 cm |
| Kendi üstünden geçen çizgi | 8 / 8 | 1,1 cm | 2,7 cm |
| Şerit (46–62 cm, 1 m yarıçapa kadar) | 8 / 8 | 1,5 cm | 5,4 cm, çizgiye hiç basmadı |

Hiçbirinde temas yok. Çizgide sapma sensörün, şeritte aracın ortasınınkidir. Kamera 3° yanlış eğildiğinde, şerit 3 cm yanlış girildiğinde
ya da görüntü 0,1 saniye daha geç geldiğinde de araç şeritten çıkmadı (6 / 6 tur).

Gerçek bantta, zeminde ve kamerada denenmedi. En çok merak edilenler: sensörün evdeki zeminde bandı ne kadar ayırdığı, kameranın gerçek
eğimi (panelde **Ölçüler**) ve ışık yansımaları.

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

Panel gerçek bir tarayıcıda da sınanır (`browser.py flat`, `browser.py house` ve `browser.py 3d`; `node` ve `playwright-core` gerekir).
Haritadaki araç gerçeğin yaklaşık yarım saniye gerisinden gelir: raporlar saniyede beş kez ve internetten düzensiz
ulaşır, aralarındaki yol çizilerek hareket akıcı tutulur. DUR ve durum yazısı beklemez. Zeminde dönen turkuaz ışık LiDAR'ı
anlatır, gerçeğinden yavaştır.

Haritanın 3B görünüşündeki araç CAD parçalarından gelir (`model.py` → `panel/files/rover.bin`); tekerlekleri haritadaki
harekete göre döner. Duvar yüksekliği gerçek değildir: LiDAR tek yükseklikte görür, hepsi 28 cm çizilir. Aracın dışı
değişirse önce `C-Rover/mechanical/rover.py` (parçaların STL'leri depoda durmaz), sonra `python3 model.py` çalıştırılmalı; `panel/files/top.webp` ve `rover.webp` de `C-Rover/mechanical/gorseller`
içindeki `6_ustten.png` ve `1_on_sol.png` çizimlerinden yeniden kesilmeli.

```bash
python3 endurance.py 10
```

Sanal aracı on dakika gerçek zamanda sürer ve rastgele bir şeyler bozar: STOP, acil stop, kablo, kumanda, LiDAR,
jiroskop, mesafe sensörü; sonunda programı da öldürür. Her seferinde aracın bir saniye içinde durduğuna ve kendiliğinden
kalkmaması gereken yerde kalkmadığına bakar.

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
durunca dönmeden önce geri çekiliyor. Son hâliyle, yine kullanılmamış odalarda (26 Aralık 2026; sensörler de STM32'nin
gerçek programından, LiDAR kendi protokolünden geçerek):

| Koşul | Hedefe değmeden ulaşan |
|---|---|
| Rastgele odalar | 40 / 40 |
| Rotaya alçak kutu (`--drop`) | 39 / 39 |
| Kötüleştirilmiş (`--harsh`) | 15 / 15 |
| En yavaş hız (`--slow`) | 10 / 10 |

### Çok alçak cisimler

Ön sensörler yerden 66–69 mm'de ve 6° yukarı bakar; yaklaşınca alçak cisimlerin üstünden bakarlar. Orta sensör 5 cm'lik
bir cismi 27, 4 cm'liği 42, 3 cm'liği 56 cm'den yakında göremez (dikey görüş ±10° varsayılarak). Simülatör 26 Aralık
2026'dan beri cisimlerin boyunu bilir; yukarıdaki tablolar ondan önce, her alçak cismin hep görüldüğü modelle ölçüldü.

Araç bir cismi haritadan ancak onu son gördüğü kadar uzaktan bakıp göremezse siler. Sürüş sırasında rotaya düşen cisimle,
kullanılmamış 30 odada (`--drop --low=0.03` gibi), temas edilen oda sayısı:

| Cismin boyu | Eski silme kuralı | Şimdi |
|---|---|---|
| 3 cm | 16 | 3 |
| 3,5 cm | 2 | 2 |
| 4 cm | 2 | 2 |

**3 cm'den alçak şeyler (kablo, halı kenarı, eşik) hiç görülmeyebilir**; sürmeden önce yerden kaldır.

**Değince ne yapar:** Araçta tampon düğmesi yok. Tekerlekler 0,8 saniyedir ileri sürerken LiDAR odanın yerinde durduğunu
görüyorsa (istenen yolun dörtte birinden azı) araç bir şeye takılmıştır. 15 cm geri çekilir, burnunun önünü 3 dakikalığına
engel sayar ve dolaşır. Bir hedefe giderken yedincisinde vazgeçer: "sıkıştı". Hafif bir cismi itip götürürse bunu fark
etmez, çünkü ilerlemektedir. Rotaya 2 cm'lik, yani hiç görülmeyen bir cisim düşen 30 odada hedefe varan: eskiden 3, şimdi
26. Araç takıldığı yerin çevresinde dönebildiğinde (`--gives`) 29'da 27. Yanlış alarm
sayısı 80 olağan odada (rastgele, `--harsh`, `--harsh --drop`, `--slow`) sıfır. Gerçek araçta 0,8 saniye ve dörtte bir
sınırları denenmeli: kalın halıda motorlar zorlanırsa araç takıldığını sanabilir.

Yeni kuralla ve STM32'nin gerçek programı aradayken, yine kullanılmamış odalarda: rastgele 40 / 40, rotaya 12 cm'lik kutu
40 / 40, `--harsh` 15 / 15, `--harsh --drop` 15 / 15, `--slow` 10 / 10 hedefe değmeden ulaştı.

Konum hatası sürüş sonunda ortanca 0,5 cm. LiDAR düzeltmesi olmadan 26 cm olurdu. Gerçek araçta hata daha
büyük çıkacaktır, çünkü gürültü değerleri varsayım.

Eskiden tamponun 15–20 cm önüne düşen alçak bir kutuya dönerken köşesini sürtüyordu (odalar 4133 ve 9108, `--drop`).
Köşeler burundan daha dışarıda olduğu için olduğu yerde dönmek yetmiyordu; şimdi önce geldiği yerden geri çekiliyor.

Kutunun aracın dibine (14–30 cm) her açıdan düştüğü ayrı bir denemede 105'te 0 temas. Araç yana kayarak geçmeye
çalışırken köşe sensörü artık 12 cm'de durduruyor.

Bilinen zayıflık: Dar bir köşede (odalar 3041 ve 9821, `--drop`) rover bazen çarpmadan durup "sıkıştım" diyor.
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

±60° olmuyor: CAD'e göre sensör orada kendi çamurluğunu görüyor. ±45° yuvaları tampona çizildi, `rover/params.py` beş
sensöre göre. Köşedekiler takılana kadar oradaki `FITTED = (1, 2, 3)` yapılmalı; yoksa otonomi eksik sensör yüzünden sürmez.

## Simülasyonun göstermediği şeyler

- Oda iki boyutlu. Eşik, halı, kablo ve masa tablası gibi şeyler yok.
- İnsan gibi kendi hareket eden engel yok; engeller sonradan eklenebilir ama yerinde durur.
- Cam, ayna ve LiDAR'ı yutan siyah yüzeyler yok.
- Gerçek seri hat gürültüsü, USB kopmaları, kameranın gerçek görüntüsü ve internet gecikmesi yok.
- Pusula yok.
- Alçak engeller yalnızca önden görülür. Rover bu yüzden yalnızca sıkışınca ve az önce geçtiği yerden geri gider.
