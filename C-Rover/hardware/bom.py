"""Writes the bill of materials next to this file.

    python C-Rover/hardware/bom.py      (needs openpyxl)

BOM.xlsx has no prices and is the one kept in git. Prices live only on this
computer, in fiyatlar.csv (parça;fiyat, one line per part, git ignores it); when
that file is there, BOM_fiyatli.xlsx is written as well, with unit prices and
totals per stage.
"""
import csv
import os

from openpyxl import Workbook
from openpyxl.styles import Alignment, Font
from openpyxl.worksheet.table import Table, TableStyleInfo

HERE = os.path.dirname(os.path.abspath(__file__))
PRICES = os.path.join(HERE, "fiyatlar.csv")

# aşama, parça, gerekli, elde, nereden, not
ROWS = [
    ("1 - Gövde", "STM32F407 Discovery", 1, 1, "", "Mevcut"),
    ("1 - Gövde", "ESP32 DevKit V1", 1, 1, "", "Mevcut; radyo köprüsü. Kabinin arkasındaki kapaklı yuvada (yuva_esp32)"),
    ("1 - Gövde", "BTS7960 (IBT-2) motor sürücü", 2, 2, "", "Mevcut; her biri bir taraftaki iki motoru sürer"),
    ("1 - Gövde", "LM2596 regülatör (12 V → 5 V)", 1, 1, "", "Mevcut"),
    ("1 - Gövde", "3S2P 18650 batarya + BMS + XT60", 1, 1, "", "Mevcut; 85 × 55 × 80 mm"),
    ("1 - Gövde", "JGB37-520 12 V 66 rpm redüktörlü motor", 4, 2, "Robotistan", "Sepette 2 adet; dördü aynı hızda olmalı"),
    ("1 - Gövde", "6 mm motor bağlantı elemanı çifti PL-1999 (1 paket = 2 adet)", 2, 1, "Robotistan", "Sepette 1 paket; jant 6 × M3 ile bağlanır"),
    ("1 - Gövde", "TPU filament 1 kg", 1, 1, "", "Mevcut; lastikler için"),
    ("1 - Gövde", "M3 vida seti (8 / 10 / 12 / 30 mm) + 40 M3 somun", 1, 1, "", "Mevcut; hangi vidanın nereye gittiği docs/yapilacaklar.md, Vida listesi"),
    ("1 - Gövde", "M3 × 20 vida", 4, 0, "", "Tamponların dış vidaları (y = ±85); 30 mm motor yuvasına değer, M3 × 16 ya da × 25 de olur"),
    ("1 - Gövde", "M2 × 6 vida + M2 somun", 1, 1, "", "Mevcut; 5 × VL53L1X (10), QTR-8RC (2), kamera (4)"),
    ("1 - Gövde", "KCD2 anahtar ON-OFF", 1, 1, "", "Mevcut; arka yüze, iki kutbu paralel bağla"),
    ("1 - Gövde", "IC-235 sigorta yuvası 5x20 mm, panel Ø12–13 mm", 1, 0, "Komponentci.net", "Sipariş verildi. Arka yüze, anahtarın yanına"),
    ("1 - Gövde", "5x20 mm 10 A cam sigorta", 3, 0, "Komponentci.net", "Sipariş verildi; yedekli"),
    ("1 - Gövde", "Gwest A5-01ZS 22 mm kalıcı acil stop, 40 mm mantar, 1NC", 1, 0, "Komponentci.net", "Sipariş verildi. Arka kapağa; çevirerek açılır. NC kontağı sürücülerin EN hattına seri"),
    ("1 - Gövde", "10 kΩ direnç (1/4 W)", 10, 1, "", "4 PWM hattı + acil stop EN hattı (GND'ye) + batarya ölçüm bölücüsü (4 + 1); eldeki sayıyı kontrol et"),
    ("1 - Gövde", "Delikli kart parçası 16 × 30 mm", 1, 0, "", "10 kΩ dirençler için (direnc_tutucu); herhangi bir delikli karttan kesilir"),
    ("1 - Gövde", "Bataryadaki XT60'a uyan kablolu XT60", 1, 1, "", "Mevcut; bataryanın önündeki boşlukta takılır"),
    ("1 - Gövde", "Silikon güç kablosu 16 AWG (kırmızı + siyah)", 1, 1, "", "Mevcut; batarya, sigorta, anahtar, sürücüler, motorlar"),
    ("1 - Gövde", "Dişi-dişi jumper kablo", 1, 1, "", "Mevcut; sensörler ve STM32 erkek pinli"),
    ("1 - Gövde", "Kablo bağı 2,5 mm (paket)", 1, 0, "", "Kablo toplama"),
    ("1 - Gövde", "Isıyla daralan makaron seti", 1, 0, "", ""),
    ("2 - Engelden kaçma", "VL53L1X ToF mesafe sensörü (Pololu)", 5, 0, "Robotistan", "Sepette 3 adet, 2 adet daha gerekli; ön tamponda -45°, -30°, 0°, 30°, 45°. Adresler XSHUT pinleriyle atanır"),
    ("2 - Engelden kaçma", "FC-51 kızılötesi engel sensörü", 2, 0, "", "Merdiven algılama; ön tekerleklerin önünde yere bakar (zemin_kolu_sol / sag). 3,3 V ile besle"),
    ("3 - IMU (enkodersiz)", "MPU6050 + HMC5883L + BMP180 10DOF (GY-87)", 1, 0, "Robotistan", "Sepette; kapaktaki tutucuya, ince çift taraflı bantla"),
    ("4 - Çizgi / şerit", "QTR-8RC çizgi sensörü (Pololu PL-961)", 1, 0, "Robotistan", "Sepette; ön tamponun altındaki tutucuya, 2 × M2"),
    ("4 - Çizgi / şerit", "XL4016 ayarlı voltaj düşürücü (dijital göstergeli)", 1, 0, "Robotistan", "Sepette; Pi 5'i besler (5,1 V)"),
    ("4 - Çizgi / şerit", "Raspberry Pi 5", 1, 1, "", "Mevcut; Waveshare seti ve SSD olmadan, tek başına yuva_pi5'e takılır, mandalla sökülür"),
    ("4 - Çizgi / şerit", "Raspberry Pi Active Cooler (Pi 5 için, resmî)", 1, 0, "", "63,5 × 42,5 × 13,7 mm; yuva_pi5'e sığar. Fan fişi kartın FAN girişine. Bir kez takılınca sökülmesi önerilmiyor"),
    ("4 - Çizgi / şerit", "microSD kart", 1, 0, "", "Araçtaki sistem buradan açılır"),
    ("4 - Çizgi / şerit", "Raspberry Pi Camera Module 3 NoIR", 1, 1, "", "Mevcut; tavandaki eğilebilen tutucuya, ters takılır (görüntü yazılımda çevrilir)"),
    ("4 - Çizgi / şerit", "Pi 5 kamera kablosu 22-15 pin", 1, 1, "", "Mevcut"),
    ("4 - Çizgi / şerit", "USB-C güç kablosu, ucu açık, kısa (~30 cm), kalın telli", 1, 0, "", "XL4016 (5,1 V) → Pi 5'in USB-C girişi; en az 20 AWG, 5 A. Açık ucu kapaktaki delikten aşağı iner"),
    ("4 - Çizgi / şerit", "Kablo bağı 2,5 mm (USB-C kablosu için)", 1, 0, "", "yuva_pi5'teki iki yarıktan geçer, kabloyu tutar"),
    ("4 - Çizgi / şerit", "M3 × 40 YSB vida DIN7985 (10'lu)", 1, 0, "Komponentci.net", "Sipariş verildi. Kamera ekseni; ekseni gevşetince kamera 0–35° eğilir"),
    ("4 - Çizgi / şerit", "M3 fiberli somun DIN985 (10'lu)", 1, 0, "Komponentci.net", "Sipariş verildi. Kamera ekseni; sıkılığı eğimi tutar"),
    ("5 - Harita", "Slamtec RPLIDAR C1 (C1M1-R2)", 1, 0, "Robotsepeti", "Sipariş verildi. USB adaptör ve kablo pakette"),
    ("5 - Harita", "M2.5 × 10 YSB inox vida (20'li)", 1, 0, "Direnc.net", "LiDAR'ı direğin 6,5 mm plakasına alttan bağlar; 10 mm'den uzun olmasın (LiDAR'a en çok 4 mm girer)"),
    ("K - Kumanda", "ESP32-S3 N16R8 WiFi Bluetooth Board", 1, 1, "", "Mevcut; anten kartın üstünde. Pin planı docs/kumanda.md'de"),
    ("K - Kumanda", "JH-D202X-R2 2 eksen joystick, 5 kΩ", 2, 0, "Robiz.net", "Stokta, 979 TL. 41 mm panel deliği, 4 × 2,5 mm vida (pakette); AliExpress'te kargo ile daha pahalı"),
    ("K - Kumanda", "2.8inch SPI Touch Screen Module (ILI9341, MSP2807)", 1, 0, "Robotistan", "Ölçüler üretici çiziminden; dokunmatik pinleri kullanılmıyor"),
    ("K - Kumanda", "Rotary Encoder EC11-1B-18T", 1, 0, "Robotistan", "Menü; düğmesi basılı parça"),
    ("K - Kumanda", "Mini Toggle Anahtar MTS-203L Uzun Kol DPDT ON-OFF-ON", 2, 0, "Robotistan", "HIZ, MOD"),
    ("K - Kumanda", "Mini Toggle Anahtar MTS-202L Uzun Kol DPDT ON-ON", 3, 0, "Robotistan", "FAR, TANK, güç (I/O)"),
    ("K - Kumanda", "Orta Boy Toggle Anahtar 6P DPDT ON-ON", 1, 0, "Robotistan", "OTONOM; 12 mm delik (ARM_D)"),
    ("K - Kumanda", "Uçak Tipi Toggle Anahtar Emniyet Kapağı (siyah)", 1, 0, "Robotistan", "OTONOM'un üstüne; kırmızısı tükenmiş. Orta boy toggle'a uyduğunu satıcıya sor"),
    ("K - Kumanda", "16mm Plastik LED Kalıcı Basmalı Buton Kırmızı ON-OFF", 1, 0, "Robotistan", "STOP. NC mantar istenirse Direnc.net Drn956 (kafa 27 mm)"),
    ("K - Kumanda", "16mm Metal Basmalı Buton", 4, 0, "Robotistan", "Sinyal sol, dörtlü, korna, sinyal sağ"),
    ("K - Kumanda", "PCF8574 I2C I/O Expander Modül", 2, 0, "Robotistan", "Anahtarlar (0x20) ve tuşlar (0x21)"),
    ("K - Kumanda", "WS2812 8 mm Addressable RGB LED", 8, 0, "Robotistan", "Işık çubuğu; 9,5 mm arayla pertinaks şeride. Parlaklık yazılımda %20"),
    ("K - Kumanda", "Mini Vibration Motor with Cable and Rubber Protection", 2, 0, "Robotistan", "Ön kabuktaki U yataklara sıcak tutkalla"),
    ("K - Kumanda", "2N2222 NPN transistör", 3, 0, "Robotistan", "İki titreşim motoru ve buzzer"),
    ("K - Kumanda", "1N4148 diyot (10'lu paket)", 1, 0, "Robotistan", "Titreşim motorlarına ters paralel"),
    ("K - Kumanda", "Huaneng TMB12A05 5V Active Buzzer 12mm", 1, 0, "Robotistan", "Arka kapaktaki yuvaya; aktif buzzer, melodi değil bip"),
    ("K - Kumanda", "TP4056 Type C 1S 3.7V Lithium Charger", 1, 0, "Robotistan", "Alt kenar, USB yarığına hizalı. Koruma çipi (DW01) var mı bak"),
    ("K - Kumanda", "Adjustable Step-Up Converter (MT3608)", 1, 0, "Robotistan", "5 V'a ayarla; arka kapaktaki tavaya"),
    ("K - Kumanda", "5x10 cm delikli pertinaks", 1, 0, "Robotistan", "Işık çubuğu şeridi"),
    ("K - Kumanda", "18650 hücre, lehim tırnaklı, aynı model", 2, 2, "", "Mevcut; tutamaklarda. Paralel bağlamadan önce gerilimler 0,05 V içinde"),
    ("K - Kumanda", "M3 × 12 havşa başlı vida", 6, 6, "", "Mevcut; arka kapak → ön kabuk"),
    ("K - Kumanda", "M3 × 10 YSB vida", 6, 6, "", "Mevcut; tutamaklar, kapağın içinden"),
    ("K - Kumanda", "M3 × 6 vida", 4, 4, "", "Mevcut; ekran kartı"),
    ("K - Kumanda", "Çift taraflı köpük bant", 1, 0, "", "ESP32, MT3608, PCF8574; piller tutamaktaki eyerlerde"),
]


def load_prices():
    if not os.path.exists(PRICES):
        return None
    with open(PRICES, encoding="utf-8") as f:
        return {r[0]: float(r[1].replace(",", ".")) for r in csv.reader(f, delimiter=";") if len(r) == 2 and r[1]}


def write(path, prices):
    head = ["Aşama", "Parça", "Gerekli", "Elde var", "Alınacak"]
    head += ["Birim fiyat (TL)", "Toplam (TL)"] if prices is not None else []
    head += ["Nereden", "Not"]
    ncol = len(head)
    wb = Workbook()
    ws = wb.active
    ws.title = "BOM"
    ws.append(["Rover BOM — STM32, enkodersiz (güncelleme: 27.12.2026)"])
    ws["A1"].font = Font(bold=True, size=14)
    ws.append(["Fiyatlı sürüm yalnızca bu bilgisayarda." if prices is not None else "Fiyatlar bu dosyada yok."])
    ws["A2"].font = Font(italic=True, color="666666")
    ws.append([])
    ws.append(head)
    hr = ws.max_row
    first = hr + 1
    for stage, part, need, have, source, note in ROWS:
        row = [stage, part, need, have, None]
        if prices is not None:
            row += [prices.get(part), None]
        ws.append(row + [source, note])
        i = ws.max_row
        ws.cell(i, 5).value = f"=MAX(0,C{i}-D{i})"
        if prices is not None:
            ws.cell(i, 7).value = f'=IF(F{i}="","",E{i}*F{i})'
            ws.cell(i, 6).number_format = ws.cell(i, 7).number_format = '#,##0.00 "TL"'
    last = ws.max_row
    tab = Table(displayName="BOM", ref=f"A{hr}:{chr(64 + ncol)}{last}")
    tab.tableStyleInfo = TableStyleInfo(name="TableStyleMedium2", showRowStripes=True)
    ws.add_table(tab)
    for row in ws.iter_rows(min_row=first, max_row=last):
        for c in row:
            c.alignment = Alignment(vertical="top", wrap_text=c.column in (2, ncol - 1, ncol))
    for c in ws[hr]:
        c.font = Font(bold=True, color="FFFFFF")
    if prices is not None:                     # totals per stage, of what is still to buy
        ws.cell(last + 2, 1, "Aşama toplamları (alınacaklar)").font = Font(bold=True)
        stages = list(dict.fromkeys(r[0] for r in ROWS))
        for k, s in enumerate(stages):
            row = last + 3 + k
            ws.cell(row, 1, s)
            ws.cell(row, 7, f"=SUMIF(A{first}:A{last},A{row},G{first}:G{last})").number_format = '#,##0.00 "TL"'
        tot = last + 3 + len(stages)
        ws.cell(tot, 1, "Genel toplam").font = Font(bold=True)
        c = ws.cell(tot, 7, f"=SUM(G{last + 3}:G{tot - 1})")
        c.number_format = '#,##0.00 "TL"'
        c.font = Font(bold=True)
    widths = (20, 46, 9, 9, 10) + ((16, 14) if prices is not None else ()) + (28, 52)
    for k, w in enumerate(widths):
        ws.column_dimensions[chr(65 + k)].width = w
    ws.freeze_panes = f"A{first}"
    wb.save(path)
    print("ok", path, last - first + 1, "kalem")


write(os.path.join(HERE, "BOM.xlsx"), None)
prices = load_prices()
if prices is not None:
    write(os.path.join(HERE, "BOM_fiyatli.xlsx"), prices)
