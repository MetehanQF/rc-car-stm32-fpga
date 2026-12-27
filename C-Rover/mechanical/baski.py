"""Lays the printed parts from cikti/*.step in their print orientation and sorts them
into print-order folders under baski/. Run rover.py first.

    python C-Rover/mechanical/baski.py      -> C-Rover/mechanical/baski/NN_*/*.stl, baski/parcalar.csv
"""
import glob
import os

import cadquery as cq

from rover import CAM_TILT, windscreen_angle

HERE = os.path.dirname(os.path.abspath(__file__))
SRC = os.path.join(HERE, "cikti")
DST = os.path.join(HERE, "baski")

ORDER = [  # print order: the part that answers the biggest open question first
    ("01_deneme_tekerlegi", ["jant_on_sol", "lastik_tpu_on_sol", "kilit_halkasi_on_sol"]),
    ("02_govde", ["govde_on", "govde_arka", "alt_kapak"]),
    ("03_tekerlekler", ["jant_on_sag", "jant_arka_sol", "jant_arka_sag",
                        "lastik_tpu_on_sag", "lastik_tpu_arka_sol", "lastik_tpu_arka_sag",
                        "kilit_halkasi_on_sag", "kilit_halkasi_arka_sol", "kilit_halkasi_arka_sag"]),
    ("04_camurluk_tampon", ["camurluk_on_sol", "camurluk_on_sag", "camurluk_arka_sol", "camurluk_arka_sag",
                            "tampon_on", "tampon_arka", "cizgi_sensoru_tutucu"]),
    ("05_kapak", ["kapak_on", "kapak_arka", "imu_tutucu", "yuva_stm32", "yuva_pi5",
                  "yuva_esp32", "esp32_kapagi", "direnc_tutucu"]),
    ("06_kabin", ["kabin", "cam_on", "cam_yan_buyuk_sol", "cam_yan_buyuk_sag",
                  "cam_yan_kucuk_sol", "cam_yan_kucuk_sag"]),
    ("07_ust", ["tavan_rafi", "lidar_diregi", "kamera_tabani", "kamera_plakasi"]),
    ("08_regulator_tablalari", ["tabla_lm2596", "tabla_xl4016"]),
    ("09_zemin_sensoru", ["zemin_kolu_sol", "zemin_kolu_sag"]),
]

MATERIAL = {"lastik": ("TPU 95A", 1.21), "cam_": ("PETG (koyu)", 1.27)}


def material(name):
    for prefix, m in MATERIAL.items():
        if name.startswith(prefix):
            return m
    return ("PETG", 1.27)


def orient(name, wp):
    """Rotates a part into the way it should sit on the bed."""
    x = (1, 0, 0)
    if name.startswith(("jant", "lastik", "kilit")):          # wheel axis vertical, hub side down
        wp = wp.rotate((0, 0, 0), x, 90 if name.endswith("sol") else -90)
    elif name.startswith(("kapak_", "kabin", "camurluk", "lidar_diregi", "tavan_rafi", "esp32_kapagi")):
        wp = wp.rotate((0, 0, 0), x, 180)                        # lip / roof / top face on the bed
    elif name == "kamera_plakasi":                                # back upright, barrel flat on the bed
        wp = wp.rotate((0, 0, 0), (0, 1, 0), -CAM_TILT)
    elif name == "cizgi_sensoru_tutucu":                          # back wall on the bed, both plates upright
        wp = wp.rotate((0, 0, 0), (0, 1, 0), 90)
    elif name.startswith("zemin_kolu"):                           # front face on the bed
        wp = wp.rotate((0, 0, 0), (0, 1, 0), 90)
    elif name.startswith("cam_yan"):
        wp = wp.rotate((0, 0, 0), x, 90)                         # thin panel flat
    elif name == "cam_on":
        wp = wp.rotate((0, 0, 0), (0, 1, 0), windscreen_angle())  # sloped windscreen pane flat
    bb = wp.val().BoundingBox()
    return wp.translate((-(bb.xmin + bb.xmax) / 2, -(bb.ymin + bb.ymax) / 2, -bb.zmin))


def main():
    for old in glob.glob(os.path.join(DST, "*", "*.stl")):         # only our own output: Bambu projects (.3mf) stay
        os.remove(old)
    rows = []
    for folder, names in ORDER:
        os.makedirs(os.path.join(DST, folder), exist_ok=True)
        for name in names:
            wp = orient(name, cq.importers.importStep(os.path.join(SRC, f"{name}.step")))
            cq.exporters.export(wp, os.path.join(DST, folder, f"{name}.stl"), tolerance=0.03, angularTolerance=0.1)
            bb = wp.val().BoundingBox()
            mat, rho = material(name)
            grams = wp.val().Volume() / 1000 * rho
            rows.append((folder, name, mat, bb.xlen, bb.ylen, bb.zlen, grams))
            print(f"{folder:22s} {name:24s} {mat:12s} {bb.xlen:5.0f} x {bb.ylen:5.0f} x {bb.zlen:4.0f}  ~{grams:5.0f} g")
    with open(os.path.join(DST, "parcalar.csv"), "w", encoding="utf-8") as f:
        f.write("sira,parca,malzeme,x_mm,y_mm,z_mm,dolu_agirlik_g\n")
        for r in rows:
            f.write(f"{r[0]},{r[1]},{r[2]},{r[3]:.0f},{r[4]:.0f},{r[5]:.0f},{r[6]:.0f}\n")


if __name__ == "__main__":
    main()
