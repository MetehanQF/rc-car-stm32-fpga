# Rover — yapılacaklar

İlk baskı deneme baskısı: hataları görmek için. Aşağıdakiler ikinci sürümde
düzeltilecek ya da kontrol edilecek.

## Deneme baskısında kontrol edilecekler

- [ ] Motor vida delikleri redüktörün 6 deliğiyle hizalı mı (31 mm çember, M3 × 12)
- [ ] Motorun mil çıkıntısı 12,8 mm'lik delikten geçiyor mu; çıkıntının çapını ölç
- [ ] Motor kızakta düzgün oturuyor mu, mil gövdeden dik çıkıyor mu
- [x] Ön ve arka gövde birleşimi: vidalar çok altta ve içeride kaldı, el ve tornavida girmiyor (ikinci sürümde düzeltildi)
- [x] Motorlar ve batarya yerine oturdu
- [x] BTS7960 delikleri soğutucu yüzünden yukarıda kalıyor, uzun vidayla tabana çekildi (ikinci sürümde düzeltildi)
- [ ] Batarya (85 × 55 × 80) yuvaya ve alt kapağa sığıyor mu, kapak vidaları tutuyor mu
- [ ] Kapak gövdeye oturuyor mu; 8 vida yuvası hizalı mı
- [ ] Jant PL-1999 kaplinine oturuyor mu (6 × M3)
- [ ] TPU lastik janta sıkı mı, kilit halkası tutuyor mu, zemini tutuyor mu
- [ ] Tekerlek ile çamurluk ve gövde arasında boşluk yeterli mi
- [ ] Destekler kolay söküldü mü, yüzeyde sorun var mı

## İkinci sürümde değişecekler

- [x] Gövde birleşimi: arka parçaya ön parçanın içine 10 mm giren bindirme plakaları eklendi (taban + iki yan duvar), 0,3 mm boşlukla. 10 vida dışarıdan sıkılıyor: 4'ü alttan (batarya kapağının yanından), 3'er tane iki yandan (M3 × 8, 2,5 mm kılavuz delik)
- [x] BTS7960 için 20 mm ayaklar (ölçülen kart altı yüksekliği); kart ayakların üstüne vidalanır, soğutucu aradaki tabana oturur. Ayakların tabanı eski 8 mm'lik çıkıntılardan geniş değil
- [x] Ön ve arka duvarların üstü pahdan dolayı bıçak gibi incelip 121 mm'de bitiyordu; kapak oturmuyordu. Duvarlar artık pahı da 3 mm kalınlıkta takip ediyor, kapak dört duvara da oturuyor
- [x] Kapak iki ayrı parçaydı (plaka ve kılavuz çerçevesi birbirine değmiyordu) ve yanlarda 5 mm boşluk kalıyordu; düzeltildi
- [x] Regülatörler: tabandaki kablo bağı yarıkları yerine 4'er vida ayağı. Modüller ayrı basılan küçük tablalara vidalanır, tablalar ayaklara; gövde modülün delik ölçüsüne bağlı değil
- [x] LM2596 tablası: çapraz 2 delik, 30,6 × 16 mm (uçlardan 6 mm); tablada 4 köşede de ayak var, kart iki yönde de oturur
- [ ] XL4016 tablası: Handsontec çizimine göre 54,6 × 34,1 mm, 4 × M3 (61 × 41 kartlı düz model). Robotistan'daki dijital model 65 × 48; gelince delikleri karşılaştır, farklıysa rover.py'de REGS'i düzelt, sonra bas
- [ ] Arka gövdedeki taban bindirme plakası 3 mm havada kalıyor; Bambu'da altına destek çıktığını kontrol et
- [x] Anahtar yan duvardan arka yüze taşındı (tamponun üstü, sol): yan duvarda arka tekerleğin arkasında kalıyordu ve tırnakları bindirme plakasına takılıyordu
- [x] Sigorta yuvası için 13 mm delik: arka yüz, sağ (anahtarla aynı hizada)
- [x] KCD2 (21 × 15 × 21,7 mm) için 19,2 × 13,2 mm delik; tırnaklar tutsun diye duvar delik çevresinde içeriden 1,5 mm'ye inceltildi
- [x] Acil stop biraz öne alındı (x = -121); gövdesi eğimli arka duvara çarpıyordu
- [x] Acil stop Gwest A5-01ZS oldu (22 mm, 40 mm mantar, kalıcı, çevirerek açılır, 1NC): kapakta 22,5 mm delik, x = -122
- [ ] Gwest gelince kontak bloğunun ölçüsünü kontrol et (modelde Ø30 × 45 mm ayrıldı)
- [x] Ön tampon: 3 VL53L1X yuvası (-30°, 0°, 30°), 2 × M2 vida, 6° yukarı eğik, konik pencere; boş ±60° delikleri kaldırıldı
- [x] Ön tampon: köşelere 2 VL53L1X yuvası daha (±45°, yerden 66 mm). LiDAR 256 mm'den alçak engelleri, öndeki üç sensör de burnun yanını görmüyor; araç dönerken köşesini alçak bir engele sürtebiliyordu. Simülasyonda bu durumda 60 denemenin 14'ünde temas vardı, köşe sensörleriyle 0. Yuvalar y = 60 ve 85 vidalarının arasında, lambaların altında; tamponun dış ölçüsü, vidaları ve gövde değişmedi. Açı ±60° değil, çünkü orada koni çamurluğa çarpıyor; ±50°'de de ucuna değiyor
- [x] rover.py artık her mesafe sensörünün görüş konisini araçla karşılaştırıyor; kapanan varsa GORUS KAPALI yazar
- [ ] Köşe yuvası: baskıdan sonra kartı dene (kartla tavan arasında yaklaşık 1 mm var); vidalara arkadan, 45° açıyla ince tornavidayla ulaşılır
- [x] Lamba yuvaları (prototip 03 için şimdiden): tamponlardaki 22 × 8 mm'lik boş yarıklar yerine her köşede 4 × Ø5,2 mm LED deliği (y = 58, 66, 74, 82; yerden 83 mm). 5 mm LED içeriden itilir, flanşı duvarda durur, kubbesi ~2 mm dışarı çıkar; gevşekse bir damla sıcak tutkal. Dıştan içe ön: sarı sinyal, beyaz, beyaz, 850 nm IR; arka: sarı sinyal, kırmızı, kırmızı, beyaz geri vites. Bağlantıları prototip 03'te ([prototip-03-plani.md](prototip-03-plani.md))
- [x] Ön tampon vidaları 4 tane oldu (y = ±60, ±85); ortadaki vida orta sensörün içinden geçiyordu. Arkadaki orta vida da XT60 deliğine denk geliyordu, o da kaldırıldı
- [x] Gövdenin ön duvarında sensör kabloları için delik (tamponun arkasında, görünmez)
- [x] Çizgi sensörü tutucusu QTR-8RC'ye göre yeniden yapıldı: 2 × M2 delik (69,85 mm arayla), pin/kablo yarığı, tampona kablo deliği
- [x] IMU tutucusu (imu_tutucu): kapağa 2 × M3 ile bağlanan cep; ok işareti ileriyi gösterir, kart ince çift taraflı bantla yapışır
- [x] STM32 ve ESP32 kapağa yerleşti. İkisinde de montaj deliği yok (ST UM1472 şekil 5: sadece pinler; DOIT DevKit V1: delik yok), bu yüzden kenarlarından tutan, kapağa 4 ve 2 × M3 ile vidalanan yuvalar yapıldı (yuva_stm32, yuva_esp32). Kart üstten bastırınca dillere oturur
- [ ] STM32 yuvası: kart kenarları 2,5 mm (uçlarda 1,5 mm) kenara oturur, alttaki pinler 10 mm boşlukta. Basınca kartı bir dene; dil çok sıkıysa ya da gevşekse söyle
- [x] Kamera tutucusu (kamera_tabani + kamera_plakasi): Camera Module 3 çizimine göre 4 × M2 (21 × 12,5). Plaka M3 eksende 0–35° eğilir, model 20°'de. Görüş alanında aracın hiçbir parçası yok; görüntünün alt kenarı yere tampon ucundan 13 cm ileride değiyor. Kamera ters takılı, kablosu doğrudan tavandaki yarıktan kabine iner; görüntüyü yazılımda 180° çevir (rpicam: --rotation 180)
- [x] LiDAR direği: C1 çizimine göre 4 × M2.5, 43 × 43 mm. Vida M2.5 × 8'den uzun olmasın (LiDAR'a en çok 4 mm girer). LiDAR'ın üstündeki üçgen ileri baksın
- [x] Tavan rafının ön çubuğu kameranın arkasına alındı (x = 20)
- [x] Kabin içi Pi 5 kitine (87 × 130 mm) göre yeniden düzenlendi: kit kabinin arka yarısında, USB/Ethernet öne bakıyor; STM32 öne, IMU STM32'nin yanına alındı. Kit 40 mm'ye kadar sığıyor. Pi'nin eski M2.5 delikleri ve arka kablo geçişi kaldırıldı, kablo geçişi kit ile STM32 arasına taşındı
- [x] ESP32 yuvası kaldırıldı; ESP32 geçici, kapakta açıkta durur
- [x] Pi kiti yuvası (yuva_pi_kiti): kit Waveshare Pi5 Module BOX-C'nin kartları, kasasız (87 × 130 × 25 mm). Kit tepsiye oturur; boştaki M3 deliklerinden tepsinin tabanına vidalanır ya da uçlardaki halkalardan bantla bağlanır. HDMI, Ethernet ve USB önde, güç klemensi arkada; tepsi kapağa 4 × M3 ile vidalı
- [x] Kabinin vida tırnakları daraltıldı (kit yanlarından sığsın diye)
- [x] Batarya çevrildi: kablolar 85 × 55'lik yüzden çıkıyor, bu yüz artık öne bakıyor. Batarya 85 mm yüksekliğinde duruyor (kapağa 4 mm), 80 mm boyunda; alt kapağın üstündeki 7,8 mm'lik dolgu onu yuvanın önüne iter. XT60 çifti bataryanın önündeki boşlukta, ortada yatar. Gövde değişmedi, sadece alt kapak (66 g) yeniden basılacak
- [ ] Bataryayı takarken: kabloyu öne, bataryanın üst kenarından öndeki boşluğa yönlendir, alttan it, alt kapağı kapat (dolgu bataryanın arkasına girer). XT60'ı kapağı açıp yukarıdan tak
- [x] Kabin büyütüldü: 190 × 150'den 220 × 156 mm'ye (öne 30 mm uzadı, 6 mm genişledi). Alt gövde değişmedi. Kit ile STM32 arasında artık 42 mm var, düz USB fişleri sığıyor; kitin yanlarında 10,6 mm boşluk. STM32, IMU ve kamera 30 mm öne kaydı, kamera görüşü yine açık
- [ ] Deneme baskısında çıkan diğer hatalar

## Son kontrol (19.12.2026)

Modelin tamamı tarandı:

- Çakışma: 65 parçanın (basılanlar ve elektronik) hiçbiri birbirine girmiyor
- Vidalar: 126 vidanın hepsinin deliği hizalı; plastiğe diş açanlarda pilot deliğin etrafında yeterli malzeme var
- Ağırlık: yaklaşık 4,05 kg (basılı parçalar ~2,2 kg). Ağırlık merkezi ortada (x −2, y −1 mm), yerden 83 mm. Aks yükü ön %49 / arka %51, sol-sağ %50. Devrilme açıları yana 57°, öne 54°, arkaya 53°
- Dönüş: dingil mesafesi / iz genişliği = 220 / 260 = 0,85, yerinde dönüşe uygun. Yerinde dönüş için tekerlek başına ~2,1 kg·cm (kaygan zemin) ile ~3,4 kg·cm (tutucu zemin) tork gerekiyor; motorun katalogdaki nominal torkuyla karşılaştır. Hız 66 rpm'de 0,35 m/s

Bu kontrolde düzeltilenler:

- [x] Kamera plakası yanlış noktanın etrafında dönüyordu; 20°'de eksen deliği çatal deliğinden 1,7 mm kayıyordu. Artık eksen vidasının etrafında dönüyor, eksen 3 mm yükseldi, 0–35° arası serbest
- [x] Kabin artık dışarıdan sökülüyor: duvarların dışındaki 4 tırnak, yukarıdan M3 × 8, somunlar kapağın üstündeki altıgen ceplerde. Eskiden vida başları kabinin içinde kalıyordu
- [x] Batarya dolgusu 1,5 mm inceltildi: bantlı paket için 2 mm pay
- [x] Jantın dış yüzünün altına 45° koni: göbek tarafı altta, namlunun içine destek gerekmeden basılıyor
- [x] Tavan rafının çubukları raylarla aynı seviyede: düz basılıyor, köprü yok
- [x] Çizgi sensörü tutucusu arka duvarı tablada basılıyor; alt plakası duvarla aynı hizaya alındı

Bilinen sınırlar:

- Batarya değişimi: kapak altta, araç ters çevrilemez (LiDAR ve kamera üstte). Yan yatırıp çamurlukların üstüne koy. Şarj için bataryayı sökmemek adına arka erişim deliğine bir şarj kablosu (XT60 ya da DC jak) bırak
- Çizgi sensörü yerden 5 mm yüksekte (QTR-8RC için 3–9,5 mm). Eşik ve kapı pervazı gibi 5 mm'den yüksek engellere takılır; çizgi takibi düz pistte yapılmalı
- Acil stopun kontak bloğu için Ø30 × 45 mm yer ayrıldı, arka duvara 0,8 mm kalıyor; gelince ölç
- STM32'nin üstündeki jumperlar için 22 mm yükseklik ayrıldı, kabinin ön eğimine 0,5 mm kalıyor; jumperları dik değil yatık tak

## Baskı planı

Ayarlar: 3 duvar, %15 gyroid. Destek gereken parçalar: arka gövde (taban bindirme plakasının altı), ön ve arka tampon (üst plakanın altı, tamponun içinde; arkadan çıkar), kabin (dışarıdaki 4 tırnağın altı). Geri kalanların hepsi desteksiz basılır.

1. Alt gövde: govde_on, govde_arka (son hali), alt_kapak (yeni dolgulu)
2. Deneme tekerleği: bir jant, bir TPU lastik, bir kilit halkası; PL-1999'a ve mile oturuşunu dene
3. Kalan üç tekerlek
4. Tamponlar, çamurluklar, çizgi sensörü tutucusu
5. Kapak (ön ve arka), STM32 yuvası, Pi kiti tepsisi, IMU tutucusu, regülatör tablaları (XL4016 tablası modül gelince)
6. Kabin, camlar (koyu filament), tavan rafı, LiDAR direği, kamera tabanı ve plakası

## Alınacaklar

Elde var: TPU, KCD2 anahtar, dişi-dişi jumper, M2 ve M3 vidalar, kablolu XT60, 16 AWG kablo, Pi 5 kamera kablosu, 10 kΩ direnç.
Sepette: 2 motor, PL-1999, 3 × VL53L1X (köşe yuvaları için 2 tane daha eklenecek), GY-87, QTR-8RC, XL4016.

Fiyatlar repoda tutulmuyor: hardware/fiyatlar.csv'de, sadece bu bilgisayarda (BOM_fiyatli.xlsx ondan yazılır).

- [x] Komponentci: Gwest A5-01ZS acil stop, IC-235 sigorta yuvası, 10 A 5x20 cam sigorta, M3 × 40 YSB 10'lu, M3 fiberli somun 10'lu; sipariş verildi (19.12.2026)
- [ ] M2.5 × 10 vida, 4 adet (LiDAR): Direnc.net M2.5 × 10 YSB 20'li. M2.5 × 8 bulunmadığı için LiDAR direğinin plakası 6,5 mm yapıldı; 10 mm'den uzun vida kullanma
- [x] RPLIDAR C1, Robotsepeti: sipariş verildi (19.12.2026)

## Sonra

- [ ] Sipariş gelince BOM.xlsx'te "Elde var" sütununu güncelle
- [ ] Pi kitini tepsiye bağla: boştaki M3 deliklerinden tepsinin taban çerçevesine işaretle, 2,5 mm del, M3 vidala. Delik çerçeveye denk gelmezse kablo bağı ya da cırt bant uçlardaki halkalardan geçer
- [ ] Pi kiti gücü: XL4016'yı 5,1 V'a ayarla, iki teli kapakta kitin hemen arkasındaki delikten çıkarıp kitin arka kenarındaki vidalı klemense bağla (USB-C kablosu gerekmez; tepsinin arka duvarı orada açık). Güç kaynağı USB-PD konuşmadığı için /boot/firmware/config.txt'ye usb_max_current_enable=1 ekle, yoksa Pi USB portlarının akımını kısar (LiDAR USB'den beslenir)
- [ ] Acil stop bağlantısı: küçük buton motor akımını taşıyamaz. NC kontağı iki BTS7960'ın R_EN ve L_EN hattına seri bağla (5 V → buton → EN'ler, EN'lerden GND'ye 10 kΩ). Basınca iki sürücü de anında durur; STM32 aynı hattı bir girişten okur
- [ ] Masa denemesi: STM32, ESP32, sürücüler ve iki motorla, gövdeyi beklemeden. Adımlar [masa-denemesi.md](masa-denemesi.md)'de
- [ ] STM32 yazılımı: yazıldı ([`firmware/stm32`](../firmware/stm32/)), kartta denenmedi. [kumanda.md](kumanda.md)'deki öncelik sırası ve bağlantı bekçisi (300 ms'de dur, çubuklar ortaya gelmeden kalkma yok); dörtlüler lambalarla gelecek. İlk deneme adımları README'sinde. Eski sürüm bağlantı kopunca son komutu uyguluyordu; rover'ı ilk sürmeden önce bu yapılmalı
- [ ] ESP32 radyo köprüsü: telefon sayfası yazıldı ([`firmware/esp32`](../firmware/esp32/)), `T` satırını gönderiyor; kartta ve gerçek Wi-Fi'da denenmedi. İlk deneme adımları README'sinde
- [ ] Kumanda yazılımı: yazıldı ([`firmware/controller`](../firmware/controller/)), köprüdeki alıcısıyla (`K` satırı, ESP-NOW) birlikte bilgisayarda denendi. Parçalar gelince: iki `config.h`'ye aynı `RADIO_KEY`, sonra çubuk ayarı
- [ ] Pi ↔ STM32 seri bağlantısı: Pi tarafı yazıldı ([`software`](../software/)) ve simülatörde gerçek STM32 programıyla denendi; kabloyla denenmedi. Adımlar [`firmware/stm32`](../firmware/stm32/README.md) README'sinde. Otonomi yalnız kumanda açıkken sürer, yani kumanda bitmeden araçta tam denenemez
- [ ] Sensör okuma: yazıldı (jiroskop, beş ToF, batarya; STM32'den Pi'ye `G` ve `D` satırları) ve sahte sensörlerle denendi; gerçek sensörle denenmedi. Bağlantılar ve deneme adımları [`firmware/stm32`](../firmware/stm32/README.md) README'sinde
- [ ] Pi programı (LiDAR, otonomi, kontrol paneli): yazıldı, sanal araçta denendi. Araçta deneme adımları [`software`](../software/README.md) README'sinde. Panel dışarıya açılacaksa önce parola ver
- [ ] Araç gelince panelde "Araç" sekmesi: denetimdeki bütün satırlar yeşil olmalı; tekerlek çapını, tekerlek hızını, LiDAR yönünü ve kamera eğimini ölçüp gir. Yasak bölge, tur ve sürüş kaydı yalnız sanal araçta denendi; bildirim gerçek telefonda denenmedi
- [ ] Evin haritası: büyür, kaydedilir, araç açılışta yerini bulur; yalnız simülatörde denendi. Gerçek evde bakılacaklar: kapı eşikleri, cam ve ayna, uzun koridorda kayma
- [ ] LiDAR denemesi: LiDAR gelince araç beklemeden evin haritasını çıkar ([lidar-denemesi.md](lidar-denemesi.md)). Yalnız simülatörde denendi
- [ ] Merdiven algılama: ön tamponun iki alt köşesine aşağı bakan birer FC-51 (x ≥ 160 mm, y = ±130 mm, yerden 2–4 cm), ortada QTR-8RC. Köşeler şart: çizgi sensörü yalnız ortadaki 7 cm'i görür, çapraz yaklaşan aracın tekerleği ondan önce düşer. Yazılımı ve STM32 kuralları yazıldı, kartta denenmedi
- [ ] Araç kartı: Pi 5 evde sunucu, microSD kart takılınca rover. Kurulum ve denetim betikleri yazıldı, boş bir Debian 13'te denendi; gerçek kartta denenmedi. Adımlar [`arac-karti.md`](arac-karti.md)'de
- [ ] Batarya ölçümü için bölücü: artı uçtan (anahtardan sonra) PC1'e 4 × 10 kΩ, PC1'den GND'ye 1 × 10 kΩ
- [ ] STM32 ile sürücüler arasındaki dört PWM hattına GND'ye 10 kΩ koy: STM32 açılırken ve sıfırlanırken pinleri boşta kalıyor
- [ ] EN hattını STM32'nin PD1 pinine bağla (acil stop okuması)
- [ ] Kumanda: ekran ve S3 ölçüleri çizimlerden alındı. Joystick gelince panelin altındaki derinliğini ölç (36 mm'yi geçmemeli) ve vida karesinin 32,5 mm olduğunu doğrula; sonra ön kabuğu bas
- [ ] Sensörlerin pinlerini lehimle: VL53L1X ve QTR-8RC başlıksız gelir; tamponun içinde yer dar, kabloları doğrudan karta lehimle
- [ ] Enkoderli JGB37 60 rpm için Direnc.net stok takibi (3. aşama)
- [ ] Palet kiti (dış mekân için, isteğe bağlı): yan duvarlara vidalanan yan şasi, yol tekerlekleri, gergi makarası, pimli baklalar, çamurluk yerine palet koruyucu. Mevcut 4 motor ve PL-1999 göbekleri dişli çarkları sürer; gövde değişmez. Önce tekerlekle bitir
- [ ] Bambu projesini kaydet: 3 duvar, %15 gyroid, ağaç destek
- [ ] Bambu'da govde_on, govde_arka ve alt_kapak'ı "Diskten yeniden yükle"; arka parçadaki taban bindirme plakasının altına destek çıktığını kontrol et
