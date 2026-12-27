"""Renders the rover from C-Rover/mechanical/cikti/*.stl to PNG images with VTK.

    python C-Rover/mechanical/render.py      -> C-Rover/mechanical/gorseller/*.png
"""
import glob
import os

import vtk

HERE = os.path.dirname(os.path.abspath(__file__))
SRC = os.path.join(HERE, "cikti")
DST = os.path.join(HERE, "gorseller")

COLORS = [  # first matching prefix wins
    ("govde", "#3B4048"), ("alt_kapak", "#3B4048"), ("kapak", "#4A5058"), ("kabin", "#E6E1D6"),
    ("camurluk", "#E07A2E"), ("tampon", "#2B2F35"), ("tavan_rafi", "#22252A"),
    ("lidar_diregi", "#22252A"), ("cizgi", "#22252A"), ("kamera_", "#22252A"),
    ("jant", "#E07A2E"), ("cam_", "#2C3640"), ("lastik", "#1E1E1E"), ("kilit", "#E07A2E"), ("_motor", "#A9AFB6"), ("_gobek", "#C9CED3"),
    ("_batarya_fisi", "#E8B400"), ("_batarya", "#B83A2E"), ("_surucu", "#2E6DB4"), ("_regulator", "#2E6DB4"),
    ("_pi_regulator", "#2E6DB4"), ("_stm32", "#2F7D55"),
    ("_pi", "#2F7D55"), ("_lidar", "#2A2A2A"), ("_kamera", "#111111"),
    ("imu_tutucu", "#22252A"), ("_imu", "#2E6DB4"), ("_tof", "#2F7D55"), ("_qtr", "#A0302A"), ("_lamba", "#F2EEDC"),
    ("tabla", "#22252A"), ("yuva", "#22252A"), ("esp32", "#22252A"), ("direnc", "#22252A"),
    ("_esp32", "#2F7D55"), ("_direnc", "#C9A227"), ("_anahtar", "#111111"), ("_sigorta", "#111111"), ("_acil_stop", "#C8302A"),
]

LID = ("kapak", "kabin", "cam_", "tavan_rafi", "lidar_diregi", "_lidar", "kamera_", "_kamera", "imu_tutucu", "_imu", "yuva_", "esp32", "_esp32", "direnc", "_direnc")

EXPLODE = {  # printed parts move away from the body in the exploded view
    "kabin": (0, 0, 120), "cam_": (0, 0, 120), "tavan_rafi": (0, 0, 190), "lidar_diregi": (0, 0, 230), "_lidar": (0, 0, 230),
    "kamera_": (0, 0, 175), "_kamera": (0, 0, 175),
    "kapak_on": (40, 0, 60), "kapak_arka": (-60, 0, 60),
    "govde_on": (40, 0, 0), "govde_arka": (-60, 0, 0),
    "tampon_on": (110, 0, 0), "tampon_arka": (-110, 0, 0), "_tof": (110, 0, 0),
    "_lamba_on": (110, 0, 0), "_lamba_arka": (-110, 0, 0),
    "yuva_esp32": (-60, 0, 60), "_esp32": (-60, 0, 85), "esp32": (-60, 0, 110),
    "direnc": (40, 0, 60), "_direnc": (40, 0, 60),
    "imu_tutucu": (40, 0, 60), "_imu": (40, 0, 60), "yuva_": (40, 0, 60), "_qtr": (90, 0, -40),
    "camurluk_on_sol": (40, 70, 40), "camurluk_on_sag": (40, -70, 40),
    "camurluk_arka_sol": (-40, 70, 40), "camurluk_arka_sag": (-40, -70, 40),
    "cizgi_sensoru_tutucu": (90, 0, -40), "alt_kapak": (0, 0, -90),
}


def rgb(h):
    h = h.lstrip("#")
    return tuple(int(h[i:i + 2], 16) / 255 for i in (0, 2, 4))


def color_for(name):
    for p, c in COLORS:
        if name.startswith(p):
            return rgb(c)
    return rgb("#888888")


def actors(skip=(), explode=False, keep=None):
    out = []
    for path in sorted(glob.glob(os.path.join(SRC, "*.stl"))):
        name = os.path.splitext(os.path.basename(path))[0]
        if any(name.startswith(s) for s in skip) or (keep and not name.startswith(keep)):
            continue
        r = vtk.vtkSTLReader()
        r.SetFileName(path)
        n = vtk.vtkPolyDataNormals()
        n.SetInputConnection(r.GetOutputPort())
        n.SetFeatureAngle(35)
        n.SplittingOn()
        m = vtk.vtkPolyDataMapper()
        m.SetInputConnection(n.GetOutputPort())
        a = vtk.vtkActor()
        a.SetMapper(m)
        p = a.GetProperty()
        p.SetColor(*color_for(name))
        p.SetSpecular(0.25)
        p.SetSpecularPower(25)
        p.SetDiffuse(0.85)
        p.SetAmbient(0.18)
        if explode:
            for key, off in EXPLODE.items():
                if name.startswith(key):
                    a.SetPosition(*off)
                    break
            else:
                if name.startswith(("jant", "lastik", "kilit")):
                    sy = 1 if "sol" in name else -1
                    sx = 40 if "_on_" in name else -40
                    a.SetPosition(sx, sy * 60, 0)
        out.append(a)
    return out


def render(name, acts, pos, focal=(0, 0, 90), up=(0, 0, 1), size=(1600, 1000), zoom=1.0, ortho=False, ground=True):
    ren = vtk.vtkRenderer()
    ren.SetBackground(0.965, 0.965, 0.955)
    for a in acts:
        ren.AddActor(a)
    ground = vtk.vtkPlaneSource()
    ground.SetOrigin(-1500, -1500, -0.5)
    ground.SetPoint1(1500, -1500, -0.5)
    ground.SetPoint2(-1500, 1500, -0.5)
    gm = vtk.vtkPolyDataMapper()
    gm.SetInputConnection(ground.GetOutputPort())
    ga = vtk.vtkActor()
    ga.SetMapper(gm)
    ga.GetProperty().SetColor(0.9, 0.9, 0.88)
    ga.GetProperty().SetAmbient(0.6)
    kit = vtk.vtkLightKit()
    kit.SetKeyLightIntensity(0.85)
    kit.AddLightsToRenderer(ren)
    cam = ren.GetActiveCamera()
    cam.SetPosition(*pos)
    cam.SetFocalPoint(*focal)
    cam.SetViewUp(*up)
    if ortho:
        cam.ParallelProjectionOn()
    ren.ResetCamera()
    cam.Zoom(zoom)
    if ground:
        ren.AddActor(ga)
    ren.ResetCameraClippingRange()
    win = vtk.vtkRenderWindow()
    win.SetOffScreenRendering(1)
    win.SetMultiSamples(8)
    win.AddRenderer(ren)
    win.SetSize(*size)
    win.Render()
    grab = vtk.vtkWindowToImageFilter()
    grab.SetInput(win)
    grab.SetScale(1)
    grab.Update()
    w = vtk.vtkPNGWriter()
    w.SetFileName(os.path.join(DST, f"{name}.png"))
    w.SetInputConnection(grab.GetOutputPort())
    w.Write()
    print("yazildi", name)


if __name__ == "__main__":
    os.makedirs(DST, exist_ok=True)
    render("1_on_sol", actors(), (700, 520, 420), zoom=1.25)
    render("2_arka_sag", actors(), (-700, -520, 380), zoom=1.25)
    render("3_yandan", actors(), (0, 900, 120), focal=(0, 0, 110), zoom=1.3, ortho=True)
    render("4_ic_alt_kat", actors(skip=LID + ("_stm32", "_pi5")), (520, 420, 560), focal=(0, 0, 60), zoom=1.3)
    render("4_ic_ust_kat", actors(skip=("kabin", "cam_", "tavan_rafi", "lidar_diregi", "_lidar", "kamera_", "_kamera")),
           (520, 420, 560), focal=(0, 0, 90), zoom=1.3)
    render("5_parcalar_patlatilmis", actors(explode=True), (900, 700, 650), focal=(0, 0, 120), zoom=1.15)
    render("6_ustten", actors(), (0, 0, 900), focal=(0, 0, 0), up=(1, 0, 0), zoom=1.3, ortho=True)
    render("7_on_tampon_sensorler", actors(keep=("tampon_on", "cizgi", "govde_on", "_tof", "_qtr", "zemin", "_zemin", "camurluk_on", "jant_on",
                                              "lastik_tpu_on", "kilit_halkasi_on")),
           (460, 170, 150), focal=(150, 0, 60), zoom=2.2)
    render("7_on_tampon_ici", actors(keep=("tampon_on", "cizgi", "_tof", "_qtr", "_lamba_on")), (40, 60, 200), focal=(165, 0, 55),
           zoom=2.4, ground=False)
    render("8_arka_guc_paneli", actors(), (-520, 160, 160), focal=(-150, 0, 100), zoom=2.4)
    hull = ("govde", "alt_kapak")
    render("9_alt_govde_bos", actors(keep=hull), (-330, 300, 420), focal=(-30, 0, 60), zoom=1.45)
    render("9_alt_govde_son", actors(keep=hull + ("tabla", "_regulator", "_pi_regulator", "_surucu", "_batarya", "_motor",
                                                  "_gobek", "_anahtar", "_sigorta", "_acil")),
           (330, 300, 420), focal=(20, 0, 60), zoom=1.45)
    deck = ("kapak", "yuva", "imu_tutucu", "govde", "direnc")
    render("10_pi5_yuvasi", actors(keep=deck), (260, 300, 560), focal=(0, 0, 140), zoom=1.55)
    render("10_kabin_ici", actors(keep=deck + ("_stm32", "_imu", "_pi5", "_acil", "_esp32", "_direnc")), (260, 300, 560),
           focal=(0, 0, 140), zoom=1.55)
    render("12_esp32_yuvasi", actors(keep=("kapak", "govde", "kabin", "yuva_esp32", "_esp32", "_acil", "tampon_arka", "camurluk_arka")),
           (-420, 300, 330), focal=(-120, 10, 140), zoom=2.6)
    render("11_kamera_lidar", actors(keep=("kabin", "cam_", "tavan_rafi", "lidar_diregi", "_lidar", "kamera_", "_kamera",
                                           "kapak", "govde", "tampon_on", "camurluk_on")),
           (290, 230, 330), focal=(30, 0, 205), zoom=2.0)
