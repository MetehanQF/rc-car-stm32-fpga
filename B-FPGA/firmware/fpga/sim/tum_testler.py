"""Bütün testbench'leri çalıştırır, çıktılarını sim/sonuclar/ altına yazar ve
tarih, makine, araç sürümleri ve süreleriyle bir çalıştırma kaydı (calistirma_kaydi.txt) tutar.
Testbench'ler aynı anda 4 tane çalıştırılır. Her çalıştırmada durum yazmaçlarının izi
de alınır (sim/kapsama/iz_<tb>.txt); ardından sim/kapsama.py kapsamayı hesaplar.

    python sim/tum_testler.py                       (güncel rtl/, kapsama ile)

Çıkış kodu 0 yalnızca bütün testbench'ler geçtiyse.
"""
import argparse
import datetime
import os
import platform
import re
import subprocess
import sys
import time
from concurrent.futures import ThreadPoolExecutor

KOK = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(KOK, "sim"))
import tb_calistir  # noqa: E402
import kapsama      # noqa: E402

TB = ["tb_buton_giris", "tb_kumanda_alici", "tb_surus_secici", "tb_joystick_map", "tb_motor_pwm",
      "tb_lamba_kontrol", "tb_top", "tb_top_50mhz"]


def surum(komut):
    try:
        r = subprocess.run(komut, capture_output=True, text=True)
        return (r.stdout or r.stderr).strip().splitlines()[0]
    except Exception as e:          # araç yoksa kayda yaz, devam et
        return f"bulunamadı ({e})"


def main():
    sys.stdout.reconfigure(encoding="utf-8", errors="replace")   # Windows konsolunda Türkçe harfler
    ap = argparse.ArgumentParser()
    ap.add_argument("--rtl", default="rtl")
    ap.add_argument("--cikti", default=os.path.join("sim", "sonuclar"))
    ap.add_argument("--kapsamasiz", action="store_true")
    a = ap.parse_args()
    sonuc_dir = os.path.join(KOK, a.cikti)
    os.makedirs(sonuc_dir, exist_ok=True)
    os.makedirs(kapsama.IZ_DIR, exist_ok=True)
    kayit = [
        "FPGA araç — testbench çalıştırma kaydı",
        f"Tarih       : {datetime.datetime.now():%Y-%m-%d %H:%M:%S}",
        f"Bilgisayar  : {platform.node()} ({platform.system()} {platform.release()})",
        f"Proje       : {KOK}",
        f"RTL         : {a.rtl}",
        f"Simülatör   : {surum([sys.executable, '-c', 'import sys,yowasp_yosys; sys.exit(yowasp_yosys.run_yosys([chr(45)+chr(86)]))']).split(', Release')[0]})",
        f"            : Yosys write_cxxrtl ile C++ modeline çevrilip g++ ile derlenir (döngü tabanlı simülasyon)",
        f"Derleyici   : {surum(['g++', '--version'])}",
        f"Python      : {platform.python_version()}",
        "",
        f"{'Testbench':<18} {'Sonuç':<36} {'Simüle edilen saat':>20} {'Süre':>8}",
        "-" * 86,
    ]

    def calistir(tb):
        t0 = time.time()
        izle = "" if a.kapsamasiz else ";".join(kapsama.izle_listesi(tb))
        iz = os.path.join(kapsama.IZ_DIR, f"iz_{tb}.txt") if izle else ""
        kod, cikti = tb_calistir.calistir(tb, a.rtl, izle=izle, izle_cikti=iz)
        return tb, kod, cikti, time.time() - t0

    with ThreadPoolExecutor(max_workers=4) as havuz:
        sonuclar = list(havuz.map(calistir, TB))

    toplam_test, toplam_kalan, hepsi = 0, 0, True
    for tb, kod, cikti, sure in sonuclar:
        with open(os.path.join(sonuc_dir, tb + ".txt"), "w", encoding="utf-8") as f:
            f.write(cikti)
        ozet = next((s for s in cikti.splitlines() if s.startswith("SONUC")), "SONUC: YOK (derleme hatası?)")
        saat = re.search(r"bitti: (\d+) saat", cikti)
        gecen = len(re.findall(r"^\[GECTI\]", cikti, re.M))
        kalan = len(re.findall(r"^\[KALDI\]", cikti, re.M))
        toplam_test += gecen + kalan
        toplam_kalan += kalan
        hepsi &= kod == 0
        durum = f"{gecen + kalan} test: {gecen} geçti, {kalan} kaldı" + ("" if kod == 0 else f" (çıkış kodu {kod})")
        kayit.append(f"{tb:<18} {durum:<36} {saat.group(1) if saat else '-':>20} {sure:>7.1f}s")
        print(kayit[-1], flush=True)
    kayit += ["-" * 86, f"Toplam {toplam_test} test: {toplam_test - toplam_kalan} geçti, {toplam_kalan} kaldı — "
                        f"{'HEPSİ GEÇTİ' if hepsi else 'HATA VAR'}"]
    with open(os.path.join(sonuc_dir, "calistirma_kaydi.txt"), "w", encoding="utf-8") as f:
        f.write("\n".join(kayit) + "\n")
    print(kayit[-1])
    if not a.kapsamasiz:
        kapsama.main()
    sys.exit(0 if hepsi else 1)


if __name__ == "__main__":
    main()
