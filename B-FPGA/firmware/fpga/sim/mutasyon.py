"""Mutasyon testi: RTL'nin GEÇİCİ kopyalarına bilerek hata sokulur ve testbench'ler
çalıştırılır. Bir testbench'in en az bir testi kalırsa (çıkış kodu != 0) mutant
"öldürülmüş" sayılır. Asıl rtl/ klasörüne dokunulmaz.

    python sim/mutasyon.py                 (bütün mutantlar)
    python sim/mutasyon.py M3 M11          (seçilenler)

Önce hızlı testbench'ler çalışır; mutant yaşarsa tb_top_50mhz de çalıştırılır.
Sonuç: sim/sonuclar/mutasyon.json ve mutasyon.txt
"""
import json
import os
import re
import shutil
import sys
import tempfile
import time
from concurrent.futures import ThreadPoolExecutor

KOK = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(KOK, "sim"))
import tb_calistir  # noqa: E402

HIZLI = ["tb_buton_giris", "tb_kumanda_alici", "tb_surus_secici", "tb_joystick_map", "tb_motor_pwm",
         "tb_lamba_kontrol", "tb_top"]
YAVAS = ["tb_top_50mhz"]

# (no, açıklama, dosya, [(eski, yeni), ...], eşdeğer olması beklenir mi)
MUTANTLAR = [
    ("M1", "Ölü zaman kaldırıldı (bekleme sayacı hiç saymaz)", "motor_pwm.v",
     [("                if (bekle < OLU_ZAMAN)\n", "                if (1'b0)\n")], False),
    ("M2", "Sol + sağ çakışma kuralı kaldırıldı", "buton_giris.v",
     [("assign sol = sol_basili & ~sag_basili;", "assign sol = sol_basili;")], False),
    ("M3", "5 haneli sayı kabul ediliyor", "cmd_parser.v",
     [("if (ndig == 3'd4)", "if (ndig == 3'd7)")], False),
    ("M4", "Telefon butondan öncelikli", "surus_secici.v",
     [("        if (buton_basili) begin", "        if (buton_basili && !baglanti_var) begin")], False),
    ("M5", "Bekçi devre dışı (zaman aşımı hiç olmaz)", "kumanda_alici.v",
     [("end else if (bekci_sayac >= TIMEOUT_CLK - 1) begin", "end else if (1'b0) begin")], False),
    ("M6", "Fren 0,5 s tutmuyor", "lamba_kontrol.v",
     [("                fren_kalan_ms <= FREN_TUT_MS;", "                fren_kalan_ms <= 16'd0;")], False),
    ("M7", "Sağ ve sol sinyal yer değiştirdi", "lamba_kontrol.v",
     [("lamba_sol_sinyal <= (sola || mod == 2'd0)", "lamba_sol_sinyal <= (SAGA_GECICI || mod == 2'd0)"),
      ("lamba_sag_sinyal <= (saga || mod == 2'd0)", "lamba_sag_sinyal <= (sola || mod == 2'd0)"),
      ("(SAGA_GECICI || mod", "(saga || mod")], False),
    ("M8", "Debounce süresi kaldırıldı (ilk farklı örnekte kabul)", "buton_giris.v",
     [("if (counter == (CLK_HZ / 1000) * DEBOUNCE_MS - 1) begin", "if (1'b1) begin")], False),
    ("M9", "diff_mixer sınırlaması kaldırıldı (taşma)", "diff_mixer.v",
     [("    assign sol_hiz = sinirla(sol_ham);\n    assign sag_hiz = sinirla(sag_ham);",
       "    assign sol_hiz = sol_ham[15:0];\n    assign sag_hiz = sag_ham[15:0];")], False),
    ("M10", "motor_pwm görev oranı sınırı kaldırıldı", "motor_pwm.v",
     [("wire [15:0] hedef_duty = (mutlak > PERIYOT) ? PERIYOT[15:0] : mutlak;", "wire [15:0] hedef_duty = mutlak;")], True),
    ("M11", "UART stop biti kontrolü kaldırıldı", "uart_rx.v",
     [("                    if (rxd) begin\n                        data  <= shift;", "                    if (1'b1) begin\n                        data  <= shift;")], False),
    ("M12", "Reset değeri: çözücü resetten sonra 'bozuk' başlamıyor", "cmd_parser.v",
     [("            bad  <= 1'b1;\n        end else if (err) begin", "            bad  <= 1'b0;\n        end else if (err) begin")], False),
    ("M13", "Reset değeri: motor resetten sonra ölü zaman beklemiyor", "motor_pwm.v",
     [("            bekle <= 24'd0;\n            duty  <= 16'd0;", "            bekle <= OLU_ZAMAN;\n            duty  <= 16'd0;")], False),
    ("M14", "Çakışmada telefon devralıyor (v2.0 davranışı)", "buton_giris.v",
     [("assign buton_basili = ileri_basili | geri_basili | sol_basili | sag_basili;", "assign buton_basili = ileri | geri | sol | sag;")], False),
    ("M15", "Yanlış kademe çarpanı (kademe 1: %50 yerine %75)", "top.v",
     [("2'd1:    kademe_carpan = 9'd128;", "2'd1:    kademe_carpan = 9'd192;")], False),
    ("M16", "Fren süresi yanlış: 1 ms tiki yerine her saatte azalıyor", "lamba_kontrol.v",
     [("else if (ms && fren_kalan_ms != 16'd0)", "else if (fren_kalan_ms != 16'd0)")], False),
    ("M17", "Yön güvenliği bozuldu: DUR'a uğramadan ters yöne geçiş", "motor_pwm.v",
     [("                    yon   <= DUR;\n                    bekle <= 24'd0;", "                    yon   <= hedef_yon;\n                    bekle <= 24'd0;")], False),
    ("M18", "Bekçi her alınan baytta (geçersiz satırda da) yenileniyor", "kumanda_alici.v",
     [("        end else if (cmd_valid) begin\n            bekci_sayac  <= 32'd0;", "        end else if (cmd_valid || rx_valid) begin\n            bekci_sayac  <= 32'd0;")], False),
    ("M19", "Çerçeve hatası çözücüye iletilmiyor (v2.1 düzeltmesi geri alındı)", "cmd_parser.v",
     [("        end else if (err) begin\n", "        end else if (1'b0) begin\n")], False),
    ("M20", "Kopunca son komut unutulmuyor (v2.1 düzeltmesi geri alındı)", "kumanda_alici.v",
     [("        end else if (!baglanti_var) begin\n            // Bağlantı koptu", "        end else if (1'b0) begin\n            // Bağlantı koptu")], False),
    ("M21", "Yeni yöne periyot sınırında geçiş kaldırıldı (v2.1 düzeltmesi geri alındı)", "motor_pwm.v",
     [("else if (hedef_yon != DUR && sayac == PERIYOT - 1)", "else if (hedef_yon != DUR)")], False),
    ("M22", "Joystick ölü bölgesi kaldırıldı", "joystick_map.v",
     [("wire [11:0] over   = (mag > DEADZONE) ? mag - DEADZONE : 12'd0;", "wire [11:0] over   = mag;")], False),
    ("M23", "Kademe ölçeklemesinde yanlış bit dilimi (/512)", "top.v",
     [("sol_motor <= sol_carpim[23:8];", "sol_motor <= sol_carpim[24:9];")], False),
    ("M24", "Reset değeri: debounce resetten sonra 'basılı' başlıyor", "buton_giris.v",
     [("            counter <= 0;\n            kararli <= 1;", "            counter <= 0;\n            kararli <= 0;")], False),
]


def mutant_calistir(m):
    no, acik, dosya, degisiklikler, esdeger = m
    dizin = tempfile.mkdtemp(prefix=f"mut{no}_")
    try:
        for d in os.listdir(os.path.join(KOK, "rtl")):
            if d.endswith(".v"):
                shutil.copy(os.path.join(KOK, "rtl", d), dizin)
        yol = os.path.join(dizin, dosya)
        s = open(yol, encoding="utf-8").read()
        for eski, yeni in degisiklikler:
            if s.count(eski) != 1:
                return dict(no=no, hata=f"değiştirilecek metin bulunamadı: {eski[:50]!r}")
            s = s.replace(eski, yeni)
        open(yol, "w", encoding="utf-8", newline="\n").write(s)
        oldurenler, kalanlar, t0 = [], {}, time.time()
        for tb in HIZLI:
            kod, cikti = tb_calistir.calistir(tb, dizin)
            if kod != 0:
                oldurenler.append(tb)
                kalanlar[tb] = [ln.strip() for ln in cikti.splitlines() if ln.startswith("[KALDI]") or
                                ln.startswith("ZAMAN") or ln.startswith("YOSYS") or ln.startswith("DERLEME")][:4]
        if not oldurenler:
            for tb in YAVAS:
                kod, cikti = tb_calistir.calistir(tb, dizin)
                if kod != 0:
                    oldurenler.append(tb)
                    kalanlar[tb] = [ln.strip() for ln in cikti.splitlines() if ln.startswith("[KALDI]")][:4]
        durum = "ÖLDÜ" if oldurenler else ("EŞDEĞER" if esdeger else "YAŞADI")
        return dict(no=no, aciklama=acik, dosya=dosya, degisiklik=[(e.strip(), y.strip()) for e, y in degisiklikler],
                    esdeger_beklenir=esdeger, durum=durum, oldurenler=oldurenler, kalan_testler=kalanlar,
                    sure=round(time.time() - t0, 1))
    finally:
        shutil.rmtree(dizin, ignore_errors=True)


def main():
    sys.stdout.reconfigure(encoding="utf-8", errors="replace")
    secili = set(sys.argv[1:])
    liste = [m for m in MUTANTLAR if not secili or m[0] in secili]
    with ThreadPoolExecutor(max_workers=4) as havuz:
        sonuc = list(havuz.map(mutant_calistir, liste))
    yol_json = os.path.join(KOK, "sim", "sonuclar", "mutasyon.json")
    eski = {}
    if secili and os.path.exists(yol_json):
        eski = {r["no"]: r for r in json.load(open(yol_json, encoding="utf-8"))}
    for r in sonuc:
        eski[r["no"]] = r
    hepsi = [eski[m[0]] for m in MUTANTLAR if m[0] in eski]
    json.dump(hepsi, open(yol_json, "w", encoding="utf-8"), ensure_ascii=False, indent=1)
    olu = sum(r.get("durum") == "ÖLDÜ" for r in hepsi)
    esd = sum(r.get("durum") == "EŞDEĞER" for r in hepsi)
    satir = []
    for r in hepsi:
        satir.append(f"{r['no']:<4} {r.get('durum', 'HATA'):<8} {r.get('aciklama', r.get('hata'))}  <- {', '.join(r.get('oldurenler', [])) or '-'}")
        for tb, ks in r.get("kalan_testler", {}).items():
            for k in ks[:2]:
                satir.append(f"        {tb}: {k}")
    satir.append(f"Çalıştırılan {len(hepsi)} mutant: {olu} öldü, {esd} eşdeğer, {len(hepsi) - olu - esd} yaşadı; "
                 f"mutasyon skoru = {olu}/{len(hepsi) - esd} = %{100 * olu / max(1, len(hepsi) - esd):.1f} (eşdeğerler hariç)")
    open(os.path.join(KOK, "sim", "sonuclar", "mutasyon.txt"), "w", encoding="utf-8").write("\n".join(satir) + "\n")
    print("\n".join(satir))


if __name__ == "__main__":
    main()
