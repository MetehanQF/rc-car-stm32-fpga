"""Durum ve geçiş kapsaması (state / transition coverage).

Her testbench, tb_calistir.py'nin --izle seçeneğiyle çalıştırılır: tasarımın içindeki
durum yazmaçları (ve sayaçlardan türetilen soyut bayraklar) her saatte okunur, bir
değer değiştiğinde iz dosyasına bir satır yazılır (sim/kapsama/iz_<tb>.txt).

Bu betik iz dosyalarını okur ve her durum makinesi için:
  * gözlenen durumları ve geçişleri (raporun durum tablosundaki adlarla),
  * durum tablosunun her saatte öngördüğü sonraki durumla RTL'nin gerçekten
    geçtiği durumun aynı olup olmadığını (tablo-kod uyumu),
  * tabloda olmayan (geçersiz) geçişleri
hesaplar. Geçerli geçiş listesi raporun durum tablosuyla aynıdır. Sayaç değerleri
ayrı durum sayılmaz; sayaç yalnızca "sıfır mı / eşiğe geldi mi" bayrağı olarak girer.

    python sim/kapsama.py            (iz dosyaları tum_testler.py ile üretilir)
"""
import json
import os
import sys
from collections import OrderedDict, defaultdict

KOK = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
IZ_DIR = os.path.join(KOK, "sim", "kapsama")


# --------------------------------------------------------------------------- modeller
class Model:
    ad = ""
    durumlar = []
    arklar = []           # geçerli geçişler (etiket)

    def __init__(self, **prm):
        self.prm = prm

    def sinyal(self, p):  # yerel ad -> iz spesifikasyonu
        raise NotImplementedError

    def durum(self, v):
        raise NotImplementedError

    def adim(self, v):    # (öngörülen sonraki durum, ark etiketi, çıkış kontrolü fonksiyonu ya da None)
        raise NotImplementedError


class Debounce(Model):
    ad = "Buton debounce"
    durumlar = ["BIRAKILI", "BASILIYOR", "BASILI", "BIRAKILIYOR"]
    arklar = ["BIRAKILI → BIRAKILI", "BIRAKILI → BASILIYOR", "BASILIYOR → BASILIYOR", "BASILIYOR → BIRAKILI (titreşim)",
              "BASILIYOR → BASILI (20 ms doldu)", "BASILI → BASILI", "BASILI → BIRAKILIYOR",
              "BIRAKILIYOR → BIRAKILIYOR", "BIRAKILIYOR → BASILI (yarım kalan bırakış)", "BIRAKILIYOR → BIRAKILI (20 ms doldu)",
              "reset: BIRAKILI", "reset: BASILIYOR", "reset: BASILI", "reset: BIRAKILIYOR"]

    def sinyal(self, p):
        n = self.prm["N"]
        return dict(k=f"{p} kararli", c=f"{p} counter!=0", son=f"{p} counter=={n - 1}", s2=f"{p} s2", rst=f"{p} rst")

    def durum(self, v):
        return {(1, 0): "BIRAKILI", (1, 1): "BASILIYOR", (0, 0): "BASILI", (0, 1): "BIRAKILIYOR"}[(v["k"], v["c"])]

    def adim(self, v):
        s = self.durum(v)
        if v["rst"]:
            return "BIRAKILI", f"reset: {s}", None
        if s == "BIRAKILI":
            return ("BIRAKILI", "BIRAKILI → BIRAKILI") if v["s2"] else ("BASILIYOR", "BIRAKILI → BASILIYOR")
        if s == "BASILIYOR":
            if v["s2"]:
                return "BIRAKILI", "BASILIYOR → BIRAKILI (titreşim)"
            return ("BASILI", "BASILIYOR → BASILI (20 ms doldu)") if v["son"] else ("BASILIYOR", "BASILIYOR → BASILIYOR")
        if s == "BASILI":
            return ("BASILI", "BASILI → BASILI") if not v["s2"] else ("BIRAKILIYOR", "BASILI → BIRAKILIYOR")
        if not v["s2"]:
            return "BASILI", "BIRAKILIYOR → BASILI (yarım kalan bırakış)"
        return ("BIRAKILI", "BIRAKILIYOR → BIRAKILI (20 ms doldu)") if v["son"] else ("BIRAKILIYOR", "BIRAKILIYOR → BIRAKILIYOR")


class Kademe(Model):
    ad = "Hız kademesi"
    durumlar = ["K0", "K1", "K2", "K3"]
    arklar = [f"K{i} → K{i}" for i in range(4)] + [f"K{i} → K{(i + 1) % 4} (EK2 kenarı)" for i in range(4)] + \
             [f"reset: K{i}" for i in range(4)]

    def sinyal(self, p):
        return dict(h=f"{p} hiz", b=f"{p} hiz_basili", o=f"{p} hiz_onceki", rst=f"{p} rst")

    def durum(self, v):
        return f"K{v['h']}"

    def adim(self, v):
        s = self.durum(v)
        if v["rst"]:
            return "K0", f"reset: {s}", None
        if v["b"] and not v["o"]:
            return f"K{(v['h'] + 1) % 4}", f"{s} → K{(v['h'] + 1) % 4} (EK2 kenarı)", None
        return s, f"{s} → {s}", None


class Uart(Model):
    ad = "UART alıcı"
    durumlar = ["IDLE", "START", "DATA", "STOP"]
    arklar = ["IDLE → IDLE", "IDLE → START", "START → START", "START → IDLE (sahte başlangıç)", "START → DATA",
              "DATA → DATA", "DATA → STOP (8. bit)", "STOP → STOP", "STOP → IDLE (geçerli bayt, valid)",
              "STOP → IDLE (çerçeve hatası, frame_err)",
              "reset: IDLE", "reset: START", "reset: DATA", "reset: STOP"]
    AD = {0: "IDLE", 1: "START", 2: "DATA", 3: "STOP"}

    def sinyal(self, p):
        h, b = self.prm["H"], self.prm["B"]
        return dict(st=f"{p} state", rxd=f"{p} rxd", yarim=f"{p} cnt=={h - 1}", tam=f"{p} cnt=={b - 1}",
                    b7=f"{p} bitn==7", val=f"{p} valid", fe=f"{p} frame_err", rst=f"{p} rst")

    def durum(self, v):
        return self.AD[v["st"]]

    def adim(self, v):
        s = self.durum(v)
        if v["rst"]:
            return "IDLE", f"reset: {s}", None
        if s == "IDLE":
            return ("START", "IDLE → START") if not v["rxd"] else ("IDLE", "IDLE → IDLE")
        if s == "START":
            if not v["yarim"]:
                return "START", "START → START", None
            return ("DATA", "START → DATA") if not v["rxd"] else ("IDLE", "START → IDLE (sahte başlangıç)")
        if s == "DATA":
            return ("STOP", "DATA → STOP (8. bit)") if v["tam"] and v["b7"] else ("DATA", "DATA → DATA")
        if not v["tam"]:
            return "STOP", "STOP → STOP", None
        if v["rxd"]:
            return "IDLE", "STOP → IDLE (geçerli bayt, valid)", lambda w: w["val"] == 1 and w["fe"] == 0
        return "IDLE", "STOP → IDLE (çerçeve hatası, frame_err)", lambda w: w["val"] == 0 and w["fe"] == 1


class Parser(Model):
    ad = "Satır çözücü"
    durumlar = ["X_OKU", "Y_OKU", "BOZUK"]
    arklar = ["X_OKU → X_OKU (bayt yok)", "X_OKU → X_OKU (rakam, ndig < 4)", "X_OKU → BOZUK (5. rakam)",
              "X_OKU → Y_OKU (virgül, x geçerli)", "X_OKU → BOZUK (virgül, x boş ya da > 4095)",
              "X_OKU → X_OKU (\\n, y yok: red)", "X_OKU → X_OKU (\\r)", "X_OKU → BOZUK (geçersiz karakter)",
              "X_OKU → BOZUK (çerçeve hatası)",
              "Y_OKU → Y_OKU (bayt yok)", "Y_OKU → Y_OKU (rakam, ndig < 4)", "Y_OKU → BOZUK (5. rakam)",
              "Y_OKU → BOZUK (ikinci virgül)", "Y_OKU → X_OKU (\\n: KABUL, cmd_valid)",
              "Y_OKU → X_OKU (\\n: y boş ya da > 4095, red)", "Y_OKU → Y_OKU (\\r)", "Y_OKU → BOZUK (geçersiz karakter)",
              "Y_OKU → BOZUK (çerçeve hatası)",
              "BOZUK → BOZUK (bayt yok)", "BOZUK → X_OKU (\\n)", "BOZUK → BOZUK (diğer bayt ya da hata)",
              "reset: X_OKU", "reset: Y_OKU", "reset: BOZUK"]

    def sinyal(self, p):
        return dict(bad=f"{p} bad", iny=f"{p} in_y", nd=f"{p} ndig", big=f"{p} acc>=4096", val=f"{p} valid",
                    err=f"{p} err", d=f"{p} data", cmd=f"{p} cmd_valid", rst=f"{p} rst")

    def durum(self, v):
        return "BOZUK" if v["bad"] else ("Y_OKU" if v["iny"] else "X_OKU")

    def adim(self, v):
        s = self.durum(v)
        hayir = lambda w: w["cmd"] == 0
        if v["rst"]:
            return "BOZUK", f"reset: {s}", hayir
        if v["err"]:
            return "BOZUK", ("BOZUK → BOZUK (diğer bayt ya da hata)" if s == "BOZUK" else f"{s} → BOZUK (çerçeve hatası)"), hayir
        if not v["val"]:
            return s, f"{s} → {s} (bayt yok)", hayir
        d = v["d"]
        rakam, virgul, nl, cr = 0x30 <= d <= 0x39, d == 0x2C, d == 0x0A, d == 0x0D
        if s == "BOZUK":
            return ("X_OKU", "BOZUK → X_OKU (\\n)", hayir) if nl else ("BOZUK", "BOZUK → BOZUK (diğer bayt ya da hata)", hayir)
        if rakam:
            return ("BOZUK", f"{s} → BOZUK (5. rakam)", hayir) if v["nd"] == 4 else (s, f"{s} → {s} (rakam, ndig < 4)", hayir)
        if cr:
            return s, f"{s} → {s} (\\r)", hayir
        if s == "X_OKU":
            if virgul:
                if v["nd"] == 0 or v["big"]:
                    return "BOZUK", "X_OKU → BOZUK (virgül, x boş ya da > 4095)", hayir
                return "Y_OKU", "X_OKU → Y_OKU (virgül, x geçerli)", hayir
            if nl:
                return "X_OKU", "X_OKU → X_OKU (\\n, y yok: red)", hayir
            return "BOZUK", "X_OKU → BOZUK (geçersiz karakter)", hayir
        if virgul:
            return "BOZUK", "Y_OKU → BOZUK (ikinci virgül)", hayir
        if nl:
            if v["nd"] != 0 and not v["big"]:
                return "X_OKU", "Y_OKU → X_OKU (\\n: KABUL, cmd_valid)", lambda w: w["cmd"] == 1
            return "X_OKU", "Y_OKU → X_OKU (\\n: y boş ya da > 4095, red)", hayir
        return "BOZUK", "Y_OKU → BOZUK (geçersiz karakter)", hayir


class Bekci(Model):
    ad = "Bağlantı bekçisi"
    durumlar = ["KOPUK", "BAGLI"]
    arklar = ["KOPUK → KOPUK", "KOPUK → BAGLI (geçerli satır)", "BAGLI → BAGLI (sayıyor)", "BAGLI → BAGLI (geçerli satır, sayaç 0)",
              "BAGLI → BAGLI (zaman aşımı saatinde geçerli satır: öncelikli)", "BAGLI → KOPUK (300 ms zaman aşımı)",
              "reset: KOPUK", "reset: BAGLI"]

    def sinyal(self, p):
        t = self.prm["T"]
        return dict(b=f"{p} baglanti_var", cmd=f"{p} cmd_valid", ge=f"{p} bekci_sayac>={t - 1}", rst=f"{p} rst")

    def durum(self, v):
        return "BAGLI" if v["b"] else "KOPUK"

    def adim(self, v):
        s = self.durum(v)
        if v["rst"]:
            return "KOPUK", f"reset: {s}", None
        if s == "KOPUK":
            return ("BAGLI", "KOPUK → BAGLI (geçerli satır)") if v["cmd"] else ("KOPUK", "KOPUK → KOPUK")
        if v["cmd"]:
            return "BAGLI", ("BAGLI → BAGLI (zaman aşımı saatinde geçerli satır: öncelikli)" if v["ge"]
                             else "BAGLI → BAGLI (geçerli satır, sayaç 0)"), None
        return ("KOPUK", "BAGLI → KOPUK (300 ms zaman aşımı)") if v["ge"] else ("BAGLI", "BAGLI → BAGLI (sayıyor)")


class Mod(Model):
    ad = "Sürüş modu"
    durumlar = ["DUR", "BUTONLA", "TELEFONLA"]
    AD = {0: "DUR", 1: "BUTONLA", 2: "TELEFONLA"}
    arklar = [f"{a} → {b}" for a in ["DUR", "BUTONLA", "TELEFONLA"] for b in ["DUR", "BUTONLA", "TELEFONLA"]] + \
             ["reset: DUR", "reset: BUTONLA", "reset: TELEFONLA"]

    def sinyal(self, p):
        return dict(m=f"{p} mod", bb=f"{p} buton_basili", bag=f"{p} baglanti_var", rst=f"{p} rst")

    def durum(self, v):
        return self.AD.get(v["m"], "GECERSIZ(11)")

    def adim(self, v):
        s = self.durum(v)
        if v["rst"]:
            return "DUR", f"reset: {s}", None
        h = "BUTONLA" if v["bb"] else ("TELEFONLA" if v["bag"] else "DUR")
        return h, f"{s} → {h}", None


class Motor(Model):
    ad = "Motor yön denetimi"
    durumlar = ["ILERI", "GERI", "DUR_BEKLE", "DUR_HAZIR"]
    arklar = ["ILERI → ILERI", "ILERI → DUR_BEKLE (dur ya da ters yön)", "GERI → GERI", "GERI → DUR_BEKLE (dur ya da ters yön)",
              "DUR_BEKLE → DUR_BEKLE (sayıyor)", "DUR_BEKLE → DUR_HAZIR (2 ms doldu)", "DUR_HAZIR → DUR_HAZIR (hedef DUR)",
              "DUR_HAZIR → DUR_HAZIR (periyot sonu bekleniyor)", "DUR_HAZIR → ILERI", "DUR_HAZIR → GERI",
              "reset: ILERI", "reset: GERI", "reset: DUR_BEKLE", "reset: DUR_HAZIR"]

    def sinyal(self, p):
        o, per = self.prm["OLU"], self.prm["PER"]
        return dict(y=f"{p} yon", ge=f"{p} bekle>={o}", son1=f"{p} bekle=={o - 1}", h=f"{p} hedef_yon",
                    ps=f"{p} sayac=={per - 1}", rst=f"{p} rst")

    def durum(self, v):
        if v["y"] == 1:
            return "ILERI"
        if v["y"] == 2:
            return "GERI"
        if v["y"] == 0:
            return "DUR_HAZIR" if v["ge"] else "DUR_BEKLE"
        return "GECERSIZ(11)"

    def adim(self, v):
        s = self.durum(v)
        if v["rst"]:
            return "DUR_BEKLE", f"reset: {s}", None
        if s in ("ILERI", "GERI"):
            hedef = 1 if s == "ILERI" else 2
            return (s, f"{s} → {s}") if v["h"] == hedef else ("DUR_BEKLE", f"{s} → DUR_BEKLE (dur ya da ters yön)")
        if s == "DUR_BEKLE":
            return ("DUR_HAZIR", "DUR_BEKLE → DUR_HAZIR (2 ms doldu)") if v["son1"] else ("DUR_BEKLE", "DUR_BEKLE → DUR_BEKLE (sayıyor)")
        if v["h"] == 0:
            return "DUR_HAZIR", "DUR_HAZIR → DUR_HAZIR (hedef DUR)", None
        if not v["ps"]:
            return "DUR_HAZIR", "DUR_HAZIR → DUR_HAZIR (periyot sonu bekleniyor)", None
        return ("ILERI", "DUR_HAZIR → ILERI") if v["h"] == 1 else ("GERI", "DUR_HAZIR → GERI")


class Fren(Model):
    ad = "Fren lambası zamanlayıcısı"
    durumlar = ["KAPALI", "TUTUYOR"]
    arklar = ["KAPALI → KAPALI", "KAPALI → TUTUYOR (yavaşlama, 500 yüklendi)", "TUTUYOR → TUTUYOR (sayıyor)",
              "TUTUYOR → TUTUYOR (yeniden yavaşlama, 500'e yeniden yüklendi)", "TUTUYOR → KAPALI (500 ms doldu)",
              "reset: KAPALI", "reset: TUTUYOR"]

    def sinyal(self, p):
        return dict(nz=f"{p} fren_kalan_ms!=0", bir=f"{p} fren_kalan_ms==1", ms=f"{p} ms", bu=f"{p} buyukluk",
                    on=f"{p} onceki_buyukluk", rst=f"{p} rst")

    def durum(self, v):
        return "TUTUYOR" if v["nz"] else "KAPALI"

    def adim(self, v):
        s = self.durum(v)
        if v["rst"]:
            return "KAPALI", f"reset: {s}", None
        yav = v["bu"] < v["on"]
        if s == "KAPALI":
            return ("TUTUYOR", "KAPALI → TUTUYOR (yavaşlama, 500 yüklendi)") if yav else ("KAPALI", "KAPALI → KAPALI")
        if yav:
            return "TUTUYOR", "TUTUYOR → TUTUYOR (yeniden yavaşlama, 500'e yeniden yüklendi)", None
        if v["ms"] and v["bir"]:
            return "KAPALI", "TUTUYOR → KAPALI (500 ms doldu)", None
        return "TUTUYOR", "TUTUYOR → TUTUYOR (sayıyor)", None


class Yanip(Model):
    ad = "Yanıp sönme üreteci"
    durumlar = ["0", "1"]
    arklar = ["0 → 0", "0 → 1 (yarım periyot doldu)", "1 → 1", "1 → 0 (yarım periyot doldu)", "reset: 0", "reset: 1"]

    def sinyal(self, p):
        y, s, n = self.prm["y"], self.prm["s"], self.prm["n"]
        return dict(y=f"{p} {y}", ms=f"{p} ms", son=f"{p} {s}=={n - 1}", rst=f"{p} rst")

    def durum(self, v):
        return str(v["y"])

    def adim(self, v):
        s = self.durum(v)
        if v["rst"]:
            return "0", f"reset: {s}", None
        if v["ms"] and v["son"]:
            t = "1" if s == "0" else "0"
            return t, f"{s} → {t} (yarım periyot doldu)", None
        return s, f"{s} → {s}", None


class Por(Model):
    ad = "Açılış reset'i"
    durumlar = ["RESET", "CALIS"]
    arklar = ["RESET → RESET (sayıyor)", "RESET → CALIS (2^POR_BIT doldu)", "CALIS → CALIS"]

    def sinyal(self, p):
        b = self.prm["BIT"]
        return dict(ust=f"{p} por_say>={1 << b}", son=f"{p} por_say=={(1 << b) - 1}")

    def durum(self, v):
        return "CALIS" if v["ust"] else "RESET"

    def adim(self, v):
        s = self.durum(v)
        if s == "CALIS":
            return "CALIS", "CALIS → CALIS", None
        return ("CALIS", "RESET → CALIS (2^POR_BIT doldu)") if v["son"] else ("RESET", "RESET → RESET (sayıyor)")


# --------------------------------------------------------------------------- testbench'ler
def _yanip(p):
    return [("yanip_1hz", Yanip(y="y_1hz", s="s_1hz", n=500), p), ("yanip_4hz", Yanip(y="y_4hz", s="s_4hz", n=125), p),
            ("yanip_15hz", Yanip(y="y_15hz", s="s_15hz", n=333), p)]


def ornekler(tb):
    """Testbench'teki durum makinesi örnekleri: (anahtar, model, önek)."""
    if tb == "tb_buton_giris":
        return [("debounce", Debounce(N=1000), f"dut d{i}") for i in range(1, 7)] + [("kademe", Kademe(), "dut")]
    if tb == "tb_kumanda_alici":
        return [("uart", Uart(H=5, B=10), "dut u_uart_rx"), ("parser", Parser(), "dut u_cmd_parser"),
                ("bekci", Bekci(T=345_600), "dut")]
    if tb == "tb_surus_secici":
        return [("mod", Mod(), "dut")]
    if tb == "tb_motor_pwm":
        return [("motor", Motor(OLU=100_000, PER=2500), "dut")]
    if tb == "tb_lamba_kontrol":
        return [("fren", Fren(), "dut")] + _yanip("dut")
    if tb in ("tb_top", "tb_top_50mhz"):
        hizli = tb == "tb_top_50mhz"
        n = 1_000_000 if hizli else 23_040
        o = [("por", Por(BIT=20 if hizli else 6), "dut")]
        o += [("debounce", Debounce(N=n), f"dut u_buton d{i}") for i in range(1, 7)] + [("kademe", Kademe(), "dut u_buton")]
        o += [("uart", Uart(H=217, B=434) if hizli else Uart(H=5, B=10), "dut u_kumanda u_uart_rx"),
              ("parser", Parser(), "dut u_kumanda u_cmd_parser"),
              ("bekci", Bekci(T=15_000_000 if hizli else 345_600), "dut u_kumanda"),
              ("mod", Mod(), "dut u_secici")]
        o += [("motor", Motor(OLU=100_000 if hizli else 2304, PER=2500), f"dut u_{m}_motor") for m in ("sol", "sag")]
        o += [("fren", Fren(), "dut u_lamba")] + _yanip("dut u_lamba")
        return o
    return []


MODEL_AD = OrderedDict([("por", "Açılış reset'i (top)"), ("debounce", "Buton debounce"), ("kademe", "Hız kademesi"),
                        ("uart", "UART alıcı"), ("parser", "Satır çözücü"), ("bekci", "Bağlantı bekçisi"),
                        ("mod", "Sürüş modu (surus_secici)"), ("motor", "Motor yön denetimi"),
                        ("fren", "Fren lambası zamanlayıcısı"), ("yanip_1hz", "Yanıp sönme 1 Hz (LED1)"),
                        ("yanip_4hz", "Yanıp sönme 4 Hz (LED2)"), ("yanip_15hz", "Yanıp sönme 1,5 Hz (sinyaller)")])

# Lamba kontrolündeki kombinasyonel sınıflandırmanın işlevsel kapsaması
LAMBA_P = {"tb_lamba_kontrol": "dut", "tb_top": "dut u_lamba", "tb_top_50mhz": "dut u_lamba"}


def izle_listesi(tb):
    spec = []
    for _, m, p in ornekler(tb):
        for s in m.sinyal(p).values():
            if s not in spec:
                spec.append(s)
    if tb in LAMBA_P:
        p = LAMBA_P[tb]
        for s in [f"{p} mod", f"{p} duruyor", f"{p} saga", f"{p} sola", f"{p} geri"]:
            if s not in spec:
                spec.append(s)
    return spec


# --------------------------------------------------------------------------- analiz
def iz_oku(tb):
    spec = izle_listesi(tb)
    yol = os.path.join(IZ_DIR, f"iz_{tb}.txt")
    satirlar, son = [], None
    with open(yol) as f:
        for s in f:
            p = s.split()
            if p[1] == "SON":
                son = int(p[0])
                break
            satirlar.append((int(p[0]), [int(x) for x in p[1:]]))
    return spec, satirlar, son


def analiz_tb(tb):
    spec, satirlar, son = iz_oku(tb)
    idx = {s: i for i, s in enumerate(spec)}
    sonuc = {}
    for anahtar, m, p in ornekler(tb):
        harita = {k: idx[s] for k, s in m.sinyal(p).items()}
        v_of = lambda vals: {k: vals[i] for k, i in harita.items()}
        durumlar, arklar, uyumsuz, cikti_hata, gecersiz = set(), defaultdict(int), 0, 0, set()
        ornek_hata = []
        for j, (t, vals) in enumerate(satirlar):
            t2 = satirlar[j + 1][0] if j + 1 < len(satirlar) else son
            v = v_of(vals)
            durumlar.add(m.durum(v))
            ciftler = []
            if t2 - t >= 2:
                ciftler.append((v, v))
            if j + 1 < len(satirlar):
                ciftler.append((v, v_of(satirlar[j + 1][1])))
            for a, b in ciftler:
                tahmin, ark, kontrol = (m.adim(a) + (None,))[:3]
                gercek = m.durum(b)
                arklar[ark] += 1
                if ark not in m.arklar:
                    gecersiz.add(ark)
                if tahmin != gercek:
                    uyumsuz += 1
                    if len(ornek_hata) < 3:
                        ornek_hata.append(f"saat {t}: {m.durum(a)} --{ark}--> tablo {tahmin}, RTL {gercek}")
                if kontrol and not kontrol(b):
                    cikti_hata += 1
        sonuc.setdefault(anahtar, []).append(dict(onek=p, durumlar=sorted(durumlar), arklar=dict(arklar),
                                                  uyumsuz=uyumsuz, cikti_hata=cikti_hata, gecersiz=sorted(gecersiz),
                                                  ornek_hata=ornek_hata))
    # lamba sınıflandırması: gözlenen (mod, duruyor, saga, sola, geri) kombinasyonları
    lamba = None
    if tb in LAMBA_P:
        p = LAMBA_P[tb]
        ii = [idx[f"{p} {s}"] for s in ("mod", "duruyor", "saga", "sola", "geri")]
        lamba = sorted({tuple(vals[i] for i in ii) for _, vals in satirlar})
    return sonuc, lamba


def lamba_siniflari():
    """Erişilebilir sınıflar: mod {0,1,2} × {duruyor} ∪ {geri 0/1 × (düz, sağa, sola)} = 21."""
    s = []
    for m in (0, 1, 2):
        s.append((m, 1, 0, 0, 0))
        for g in (0, 1):
            for sa, so in ((0, 0), (1, 0), (0, 1)):
                s.append((m, 0, sa, so, g))
    return s


def main():
    sys.stdout.reconfigure(encoding="utf-8", errors="replace")
    tbs = [tb for tb in ["tb_buton_giris", "tb_kumanda_alici", "tb_surus_secici", "tb_motor_pwm", "tb_lamba_kontrol",
                         "tb_top", "tb_top_50mhz"] if os.path.exists(os.path.join(IZ_DIR, f"iz_{tb}.txt"))]
    toplam = OrderedDict((k, dict(durumlar=set(), arklar=defaultdict(set), uyumsuz=0, cikti_hata=0, gecersiz=set(),
                                  ornek_hata=[], model=None)) for k in MODEL_AD)
    lamba_gozlenen = defaultdict(set)
    for tb in tbs:
        sonuc, lamba = analiz_tb(tb)
        for anahtar, liste in sonuc.items():
            t = toplam[anahtar]
            t["model"] = next(m for a, m, _ in ornekler(tb) if a == anahtar)
            for r in liste:
                t["durumlar"] |= set(r["durumlar"])
                for ark in r["arklar"]:
                    t["arklar"][ark].add(tb)
                t["uyumsuz"] += r["uyumsuz"]
                t["cikti_hata"] += r["cikti_hata"]
                t["gecersiz"] |= set(r["gecersiz"])
                t["ornek_hata"] += r["ornek_hata"]
        if lamba:
            for c in lamba:
                lamba_gozlenen[c].add(tb)

    cikti = OrderedDict()
    satir = ["Durum ve geçiş kapsaması (simülasyonda ölçüldü)", ""]
    for k, ad in MODEL_AD.items():
        t = toplam[k]
        m = t["model"]
        if m is None:
            continue
        test_d = [d for d in m.durumlar if d in t["durumlar"]]
        test_a = [a for a in m.arklar if a in t["arklar"]]
        eksik = [a for a in m.arklar if a not in t["arklar"]]
        r = OrderedDict(ad=ad, durum_toplam=len(m.durumlar), durum_test=len(test_d),
                        durum_yuzde=round(100 * len(test_d) / len(m.durumlar), 1),
                        gecis_toplam=len(m.arklar), gecis_test=len(test_a),
                        gecis_yuzde=round(100 * len(test_a) / len(m.arklar), 1),
                        test_edilmeyen=eksik, gecersiz=sorted(t["gecersiz"]),
                        tablo_rtl_uyumsuz=t["uyumsuz"], cikti_hata=t["cikti_hata"], ornek_hata=t["ornek_hata"][:3],
                        erisilemez_gozlenen=sorted(d for d in t["durumlar"] if d not in m.durumlar),
                        arklar={a: sorted(t["arklar"].get(a, [])) for a in m.arklar})
        cikti[k] = r
        satir.append(f"{ad}: durum {r['durum_test']}/{r['durum_toplam']} (%{r['durum_yuzde']}), "
                     f"geçiş {r['gecis_test']}/{r['gecis_toplam']} (%{r['gecis_yuzde']}), "
                     f"tablo-RTL uyumsuzluğu {r['tablo_rtl_uyumsuz']}, çıkış hatası {r['cikti_hata']}, "
                     f"geçersiz geçiş {len(r['gecersiz'])}")
        for a in eksik:
            satir.append(f"    test edilmeyen: {a}")
        for a in r["gecersiz"]:
            satir.append(f"    GEÇERSİZ: {a}")
        for a in r["ornek_hata"]:
            satir.append(f"    UYUMSUZ: {a}")
    siniflar = lamba_siniflari()
    gor = [c for c in siniflar if c in lamba_gozlenen]
    cikti["lamba_siniflari"] = dict(toplam=len(siniflar), gozlenen=len(gor),
                                    liste=[dict(sinif=list(c), tb=sorted(lamba_gozlenen.get(c, []))) for c in siniflar])
    satir.append(f"Lamba sınıflandırması (kombinasyonel, işlevsel kapsama): {len(gor)}/{len(siniflar)} sınıf gözlendi")
    for c in siniflar:
        if c not in lamba_gozlenen:
            satir.append(f"    gözlenmeyen: mod={c[0]} duruyor={c[1]} saga={c[2]} sola={c[3]} geri={c[4]}")
    with open(os.path.join(KOK, "sim", "sonuclar", "kapsama.json"), "w", encoding="utf-8") as f:
        json.dump(cikti, f, ensure_ascii=False, indent=1)
    with open(os.path.join(KOK, "sim", "sonuclar", "kapsama.txt"), "w", encoding="utf-8") as f:
        f.write("\n".join(satir) + "\n")
    print("\n".join(satir))


if __name__ == "__main__":
    main()
