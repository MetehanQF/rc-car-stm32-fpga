"""Bütün testbench'leri sırayla çalıştırır, çıktılarını sim/sonuclar/ altına yazar ve
tarih, makine, araç sürümleri ve süreleriyle bir çalıştırma kaydı (calistirma_kaydi.txt) tutar.

    python sim/tum_testler.py
"""
import datetime
import os
import platform
import re
import subprocess
import sys
import time

KOK = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
TB = ["tb_buton_giris", "tb_kumanda_alici", "tb_surus_secici", "tb_motor_pwm", "tb_lamba_kontrol", "tb_top"]


def surum(komut):
    try:
        r = subprocess.run(komut, capture_output=True, text=True)
        return (r.stdout or r.stderr).strip().splitlines()[0]
    except Exception as e:          # araç yoksa kayda yaz, devam et
        return f"bulunamadı ({e})"


def main():
    sys.stdout.reconfigure(encoding="utf-8", errors="replace")   # Windows konsolunda Türkçe harfler
    sonuc_dir = os.path.join(KOK, "sim", "sonuclar")
    os.makedirs(sonuc_dir, exist_ok=True)
    kayit = [
        "FPGA araç v2 — testbench çalıştırma kaydı",
        f"Tarih       : {datetime.datetime.now():%Y-%m-%d %H:%M:%S}",
        f"Bilgisayar  : {platform.node()} ({platform.system()} {platform.release()})",
        f"Proje       : {KOK}",
        f"Simülatör   : {surum([sys.executable, '-c', 'import sys,yowasp_yosys; sys.exit(yowasp_yosys.run_yosys([chr(45)+chr(86)]))']).split(', Release')[0]})",
        f"            : Yosys write_cxxrtl ile C++ modeline çevrilip g++ ile derlenir (döngü tabanlı simülasyon)",
        f"Derleyici   : {surum(['g++', '--version'])}",
        f"Python      : {platform.python_version()}",
        "",
        f"{'Testbench':<18} {'Sonuç':<34} {'Simüle edilen saat':>20} {'Süre':>8}",
        "-" * 84,
    ]
    toplam_test, hepsi = 0, True
    for tb in TB:
        t0 = time.time()
        r = subprocess.run([sys.executable, os.path.join(KOK, "sim", "tb_calistir.py"), tb],
                           capture_output=True, text=True, cwd=KOK)
        sure = time.time() - t0
        cikti = r.stdout + r.stderr
        with open(os.path.join(sonuc_dir, tb + ".txt"), "w", encoding="utf-8") as f:
            f.write(cikti)
        ozet = next((s for s in cikti.splitlines() if s.startswith("SONUC")), "SONUC YOK (derleme hatası?)")
        saat = re.search(r"bitti: (\d+) saat", cikti)
        m = re.search(r"\((\d+) test\)", ozet)
        toplam_test += int(m.group(1)) if m else 0
        hepsi &= "TUM TESTLER GECTI" in ozet
        kayit.append(f"{tb:<18} {ozet[7:]:<34} {saat.group(1) if saat else '-':>20} {sure:>7.1f}s")
        print(kayit[-1], flush=True)
    kayit += ["-" * 84, f"Toplam {toplam_test} test — {'HEPSİ GEÇTİ' if hepsi else 'HATA VAR'}"]
    with open(os.path.join(sonuc_dir, "calistirma_kaydi.txt"), "w", encoding="utf-8") as f:
        f.write("\n".join(kayit) + "\n")
    print(kayit[-1])
    sys.exit(0 if hepsi else 1)


if __name__ == "__main__":
    main()
