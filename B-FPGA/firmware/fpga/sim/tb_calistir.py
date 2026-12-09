"""Testbench'i Yosys (CXXRTL) ile derleyip çalıştırır; Icarus gerekmez.

    pip install yowasp-yosys          (g++ de PATH'te olmalı)
    python sim/tb_calistir.py tb_buton_giris
    python sim/tb_calistir.py tb_motor_pwm --vcd rpwm,lpwm,hiz
    python sim/tb_calistir.py tb_top --izle "dut u_secici mod" --izle-cikti iz.txt

Testbench'ler saatli bir adım makinesiyle yazıldığı için aynı dosyalar Icarus'ta da
çalışır:  iverilog -g2005 -o sim.out sim/tb_buton_giris.v sim/tb_uart_verici.v rtl/*.v && vvp sim.out
CXXRTL'de clk dışarıdan sürülür ve 'bitti' = 1 olunca durulur (-DCXXRTL).

Çıkış kodu: 0 yalnızca testbench "SONUC: TUM TESTLER GECTI" yazdıysa, hiçbir satırda
"[KALDI]" yoksa ve simülasyon zaman aşımına uğramadıysa. Aksi halde 1 (derleme hatası 2).

--izle: iç sinyalleri (durum yazmaçları) her saatte okur; değerlerden biri değiştiğinde
"saat v1 v2 ..." satırı yazar. Sayaçlar için soyutlama verilebilir: "ad!=0", "ad>=N", "ad==N".
Durum/geçiş kapsaması (sim/kapsama.py) bu iz dosyalarından hesaplanır.
"""
import argparse
import glob
import os
import shutil
import subprocess
import sys
import tempfile

KOK = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

SURUCU = r"""
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <fstream>
#include <string>
#include <vector>
#include <cxxrtl/cxxrtl_vcd.h>
#include "tb.cc"

static bool istenen(const std::string &ad) {
    const std::string liste = "," VCD_LISTESI ",";
    return liste.find("," + ad + ",") != std::string::npos;
}

// --izle: "ad", "ad!=0", "ad>=N", "ad==N" (';' ile ayrılmış)
struct izlenen { const cxxrtl::debug_item *oge; int islem; unsigned long long esik; };

static unsigned long long oku(const cxxrtl::debug_item &o) {
    if (o.type == cxxrtl::debug_item::OUTLINE) o.outline->eval();
    unsigned long long v = o.curr[0];
    if (o.width > 32) v |= (unsigned long long)o.curr[1] << 32;
    if (o.width < 64) v &= (1ULL << o.width) - 1;
    return v;
}

int main(int argc, char **argv) {
    cxxrtl_design::TB_SINIF tb;
    cxxrtl::debug_items ogeler;
    tb.debug_info(&ogeler, nullptr, "");
    if (ADLARI_YAZ) {
        for (auto &it : ogeler.table) std::printf("%s [%zu]\n", it.first.c_str(), it.second[0].width);
        return 0;
    }
    std::vector<izlenen> iz;
    {
        std::string liste = IZLE_LISTESI;
        size_t bas = 0;
        while (bas < liste.size()) {
            size_t son = liste.find(';', bas);
            if (son == std::string::npos) son = liste.size();
            std::string s = liste.substr(bas, son - bas);
            bas = son + 1;
            if (s.empty()) continue;
            int islem = 0; unsigned long long esik = 0; size_t p;
            if ((p = s.find("!=")) != std::string::npos) islem = 1;
            else if ((p = s.find(">=")) != std::string::npos) islem = 2;
            else if ((p = s.find("==")) != std::string::npos) islem = 3;
            std::string ad = islem ? s.substr(0, p) : s;
            if (islem) esik = std::strtoull(s.c_str() + p + 2, nullptr, 10);
            if (!ogeler.table.count(ad)) { std::printf("IZLE: sinyal yok: %s\n", ad.c_str()); return 2; }
            iz.push_back({&ogeler.at(ad)[0], islem, esik});
        }
    }
    std::FILE *iz_dosya = (iz.size() && std::strlen(IZ_CIKTI)) ? std::fopen(IZ_CIKTI, "w") : nullptr;
    std::vector<unsigned long long> onceki(iz.size(), ~0ULL), simdi(iz.size());

    cxxrtl::vcd_writer vcd;
    vcd.timescale(1, "us");
    vcd.add(ogeler, [](const std::string &ad, const cxxrtl::debug_item &) { return istenen(ad); });
    std::ofstream dosya;
    bool yaz = std::strlen(VCD_CIKTI) > 0;
    if (yaz) dosya.open(VCD_CIKTI);
    tb.step();
    if (yaz) vcd.sample(0);
    for (long long i = 0; i < AZAMI_SAAT; i++) {
        tb.p_clk.set<bool>(true);  tb.step();
        tb.p_clk.set<bool>(false); tb.step();
        if (yaz) { vcd.sample(i + 1); dosya << vcd.buffer; vcd.buffer.clear(); }
        if (iz_dosya) {
            bool degisti = false;
            for (size_t k = 0; k < iz.size(); k++) {
                unsigned long long v = oku(*iz[k].oge);
                if (iz[k].islem == 1) v = v != iz[k].esik;
                else if (iz[k].islem == 2) v = v >= iz[k].esik;
                else if (iz[k].islem == 3) v = v == iz[k].esik;
                simdi[k] = v;
                if (v != onceki[k]) degisti = true;
            }
            if (degisti) {
                std::fprintf(iz_dosya, "%lld", i + 1);
                for (size_t k = 0; k < iz.size(); k++) std::fprintf(iz_dosya, " %llu", simdi[k]);
                std::fputc('\n', iz_dosya);
                onceki = simdi;
            }
        }
        if (tb.p_bitti.get<bool>()) {
            std::printf("(bitti: %lld saat)\n", i + 1);
            if (iz_dosya) { std::fprintf(iz_dosya, "%lld SON\n", i + 1); std::fclose(iz_dosya); }
            return 0;
        }
    }
    std::printf("ZAMAN ASIMI: %lld saatte bitmedi\n", (long long)AZAMI_SAAT);
    return 1;
}
"""


def yosys():
    yol = os.environ.get("YOSYS") or shutil.which("yowasp-yosys") or shutil.which("yosys")
    if yol:
        return [yol]
    try:
        import yowasp_yosys  # noqa: F401
    except ImportError:
        sys.exit("yosys bulunamadı: pip install yowasp-yosys")
    return [sys.executable, "-c", "import sys,yowasp_yosys; sys.exit(yowasp_yosys.run_yosys(sys.argv[1:]))"]


def c_metin(s):
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"') + '"'


def calistir(tb, rtl="rtl", vcd="", cikti="", izle="", izle_cikti="", azami=400_000_000, adlar=False):
    """Derler, çalıştırır; (çıkış kodu, konsol metni) döndürür. 0 = geçti, 1 = kaldı/zaman aşımı, 2 = derleme."""
    rtl_dir = rtl if os.path.isabs(rtl) else os.path.join(KOK, rtl)
    dosyalar = sorted(glob.glob(os.path.join(rtl_dir, "*.v")))
    dosyalar += [os.path.join(KOK, "sim", "tb_uart_verici.v"), os.path.join(KOK, "sim", tb + ".v")]

    # Kısa bir geçici klasörde çalış (yowasp uzun yolları sevmiyor)
    is_dizini = tempfile.mkdtemp(prefix="tb_")
    try:
        for d in dosyalar:
            shutil.copy(d, is_dizini)
        adlar_v = " ".join(os.path.basename(d) for d in dosyalar)
        komut = (f"read_verilog -DCXXRTL {adlar_v}; hierarchy -check -top {tb}; "
                 f"proc; flatten; opt_clean; write_cxxrtl tb.cc")
        r = subprocess.run(yosys() + ["-q", "-p", komut], cwd=is_dizini, capture_output=True, text=True)
        if r.returncode:
            return 2, "YOSYS HATASI\n" + r.stdout + r.stderr

        import yowasp_yosys
        inc = os.path.join(os.path.dirname(yowasp_yosys.__file__), "share", "include", "backends", "cxxrtl", "runtime")
        vcd_yol = (cikti or os.path.join(KOK, "sim", tb + ".vcd")) if vcd else ""
        with open(os.path.join(is_dizini, "main.cc"), "w", encoding="utf-8") as f:
            f.write(f'#define TB_SINIF p_{tb.replace("_", "__")}\n'
                    f'#define VCD_LISTESI {c_metin(vcd)}\n#define VCD_CIKTI {c_metin(vcd_yol)}\n'
                    f'#define IZLE_LISTESI {c_metin(izle)}\n#define IZ_CIKTI {c_metin(izle_cikti)}\n'
                    f'#define ADLARI_YAZ {1 if adlar else 0}\n#define AZAMI_SAAT {azami}LL\n' + SURUCU)
        r = subprocess.run(["g++", "-std=c++14", "-O2", "-I", inc, "-I", ".", "main.cc", "-o", "tb.exe"],
                           cwd=is_dizini, capture_output=True, text=True)
        if r.returncode:
            return 2, "DERLEME HATASI\n" + r.stderr[-4000:]

        r = subprocess.run([os.path.join(is_dizini, "tb.exe")], cwd=is_dizini, capture_output=True, text=True)
        metin = r.stdout + r.stderr
        if adlar:
            return 0, metin
        gecti = (r.returncode == 0 and "SONUC: TUM TESTLER GECTI" in metin and "[KALDI]" not in metin)
        return (0 if gecti else 1), metin
    finally:
        shutil.rmtree(is_dizini, ignore_errors=True)


def main():
    sys.stdout.reconfigure(encoding="utf-8", errors="replace")
    ap = argparse.ArgumentParser()
    ap.add_argument("tb", help="testbench modül adı (sim/<ad>.v)")
    ap.add_argument("--rtl", default="rtl", help="RTL klasörü (proje köküne göre), varsayılan rtl")
    ap.add_argument("--vcd", default="", help="VCD'ye yazılacak sinyaller, virgülle (tb düzeyi adlar)")
    ap.add_argument("--cikti", default="", help="VCD dosyası (varsayılan sim/<ad>.vcd)")
    ap.add_argument("--izle", default="", help="iç sinyal izi: 'ad;ad!=0;ad>=N' (debug adları, boşluklu)")
    ap.add_argument("--izle-cikti", default="", help="iz dosyası")
    ap.add_argument("--azami", type=int, default=400_000_000, help="en fazla saat sayısı (zaman aşımı)")
    ap.add_argument("--adlar", action="store_true", help="debug sinyal adlarını listele ve çık")
    a = ap.parse_args()
    kod, metin = calistir(a.tb, a.rtl, a.vcd, a.cikti, a.izle, a.izle_cikti, a.azami, a.adlar)
    print(metin, end="")
    if kod == 1:
        print("CIKIS KODU 1: test basarisiz ya da zaman asimi")
    sys.exit(kod)


if __name__ == "__main__":
    main()
