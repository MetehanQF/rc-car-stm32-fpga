"""Testbench'i Yosys (CXXRTL) ile derleyip çalıştırır; Icarus gerekmez.

    pip install yowasp-yosys          (g++ de PATH'te olmalı)
    python sim/tb_calistir.py tb_buton_giris
    python sim/tb_calistir.py tb_motor_pwm --vcd rpwm,lpwm,hiz

Testbench'ler saatli bir adım makinesiyle yazıldığı için aynı dosyalar Icarus'ta da
çalışır:  iverilog -g2005 -o sim.out sim/tb_buton_giris.v rtl/*.v && vvp sim.out
CXXRTL'de clk dışarıdan sürülür ve 'bitti' = 1 olunca durulur (-DCXXRTL).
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
#include <fstream>
#include <string>
#include <cxxrtl/cxxrtl_vcd.h>
#include "tb.cc"

static bool istenen(const std::string &ad) {
    const std::string liste = "," VCD_LISTESI ",";
    return liste.find("," + ad + ",") != std::string::npos;
}

int main(int argc, char **argv) {
    cxxrtl_design::TB_SINIF tb;
    cxxrtl::debug_items ogeler;
    tb.debug_info(&ogeler, nullptr, "");
    cxxrtl::vcd_writer vcd;
    vcd.timescale(1, "us");
    vcd.add(ogeler, [](const std::string &ad, const cxxrtl::debug_item &) { return istenen(ad); });
    std::ofstream dosya;
    bool yaz = argc > 1;
    if (yaz) dosya.open(argv[1]);
    tb.step();
    if (yaz) vcd.sample(0);
    for (long long i = 0; i < AZAMI_SAAT; i++) {
        tb.p_clk.set<bool>(true);  tb.step();
        tb.p_clk.set<bool>(false); tb.step();
        if (yaz) { vcd.sample(i + 1); dosya << vcd.buffer; vcd.buffer.clear(); }
        if (tb.p_bitti.get<bool>()) { std::printf("(bitti: %lld saat)\n", i + 1); return 0; }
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


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("tb", help="testbench modül adı (sim/<ad>.v)")
    ap.add_argument("--vcd", default="", help="VCD'ye yazılacak tb sinyalleri, virgülle")
    ap.add_argument("--cikti", default="", help="VCD dosyası (varsayılan sim/<ad>.vcd)")
    ap.add_argument("--azami", type=int, default=50_000_000, help="en fazla saat sayısı")
    a = ap.parse_args()

    dosyalar = sorted(glob.glob(os.path.join(KOK, "rtl", "*.v")))
    dosyalar += [os.path.join(KOK, "sim", "tb_uart_verici.v"), os.path.join(KOK, "sim", a.tb + ".v")]

    # Kısa bir geçici klasörde çalış (yowasp uzun yolları sevmiyor)
    is_dizini = tempfile.mkdtemp(prefix="tb_")
    for d in dosyalar:
        shutil.copy(d, is_dizini)
    adlar = " ".join(os.path.basename(d) for d in dosyalar)
    komut = (f"read_verilog -DCXXRTL {adlar}; hierarchy -check -top {a.tb}; "
             f"proc; flatten; opt_clean; write_cxxrtl tb.cc")
    r = subprocess.run(yosys() + ["-q", "-p", komut], cwd=is_dizini, capture_output=True, text=True)
    if r.returncode:
        sys.exit(r.stdout + r.stderr)

    import yowasp_yosys
    inc = os.path.join(os.path.dirname(yowasp_yosys.__file__), "share", "include", "backends", "cxxrtl", "runtime")
    with open(os.path.join(is_dizini, "main.cc"), "w") as f:
        f.write(f'#define TB_SINIF p_{a.tb.replace("_", "__")}\n'
                f'#define VCD_LISTESI "{a.vcd}"\n#define AZAMI_SAAT {a.azami}LL\n' + SURUCU)
    r = subprocess.run(["g++", "-std=c++14", "-O2", "-I", inc, "-I", ".", "main.cc", "-o", "tb.exe"],
                       cwd=is_dizini, capture_output=True, text=True)
    if r.returncode:
        sys.exit(r.stderr[-4000:])

    arg = [os.path.join(is_dizini, "tb.exe")]
    if a.vcd:
        arg.append(a.cikti or os.path.join(KOK, "sim", a.tb + ".vcd"))
    r = subprocess.run(arg, cwd=is_dizini)
    shutil.rmtree(is_dizini, ignore_errors=True)
    sys.exit(r.returncode)


if __name__ == "__main__":
    main()
