"""Splits the Fusion 360 STEP exports into print-ready STLs and renders them with VTK.

    python A-STM32/hardware/mechanical/render.py   -> stl/*.stl and *.png next to this file

Needs `cadquery-ocp` (to read STEP) and `vtk`. The STEP files are the designs as drawn
in Fusion 360: chassis.step (Rescue Robot V3), controller.step (Rescue Robot Controller V2),
wheel-rim.step and wheel-rim-bearing.step (Rescue Robot Wheel V1, without and with a
3 × 10 × 4 mm bearing seat).
"""
import os

import numpy as np
import vtk
from OCP.Bnd import Bnd_Box
from OCP.BRep import BRep_Builder
from OCP.BRepBndLib import BRepBndLib
from OCP.BRepMesh import BRepMesh_IncrementalMesh
from OCP.StlAPI import StlAPI_Writer
from OCP.STEPControl import STEPControl_Reader
from OCP.TopAbs import TopAbs_SOLID
from OCP.TopExp import TopExp_Explorer
from OCP.TopoDS import TopoDS_Compound
from vtk.util import numpy_support

HERE = os.path.dirname(os.path.abspath(__file__))
STL = os.path.join(HERE, "stl")

GREY = (0.66, 0.68, 0.70)     # chassis and rims, printed in grey
PURPLE = (0.42, 0.25, 0.62)   # controller


def solids(step):
    r = STEPControl_Reader()
    r.ReadFile(os.path.join(HERE, step))
    r.TransferRoots()
    e = TopExp_Explorer(r.OneShape(), TopAbs_SOLID)
    while e.More():
        b = Bnd_Box()
        BRepBndLib.Add_s(e.Current(), b)
        yield e.Current(), b.CornerMin(), b.CornerMax()
        e.Next()


def write_stl(name, shapes):
    comp = TopoDS_Compound()
    bb = BRep_Builder()
    bb.MakeCompound(comp)
    for s in shapes:
        bb.Add(comp, s)
    BRepMesh_IncrementalMesh(comp, 0.05, False, 0.1, True)
    path = os.path.join(STL, f"{name}.stl")
    w = StlAPI_Writer()
    w.ASCIIMode = False
    w.Write(comp, path)
    print("written", f"stl/{name}.stl")
    return path


def export():
    os.makedirs(STL, exist_ok=True)
    # chassis.step: the upper deck is drawn beside the lower deck (y > 150); every other
    # body (motor gussets, driver clips) belongs to the lower deck
    lower, upper = [], []
    for s, lo, _ in solids("chassis.step"):
        (upper if lo.Y() > 150 else lower).append(s)
    # controller.step: the lid is drawn beside the box (x > 90)
    box, lid = [], []
    for s, lo, _ in solids("controller.step"):
        (lid if lo.X() > 90 else box).append(s)
    return {
        "lower-deck": write_stl("lower-deck", lower),
        "upper-deck": write_stl("upper-deck", upper),
        "controller-box": write_stl("controller-box", box),
        "controller-lid": write_stl("controller-lid", lid),
        "wheel-rim": write_stl("wheel-rim", [s for s, _, _ in solids("wheel-rim.step")]),
        "wheel-rim-bearing": write_stl("wheel-rim-bearing", [s for s, _, _ in solids("wheel-rim-bearing.step")]),
    }


def actor(path, color, pos=(0, 0, 0)):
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
    a.SetPosition(*pos)
    p = a.GetProperty()
    p.SetColor(*color)
    p.SetSpecular(0.25)
    p.SetSpecularPower(25)
    p.SetDiffuse(0.85)
    p.SetAmbient(0.18)
    return a


def render(name, acts, pos, up=(0, 0, 1), size=(2000, 1400), zoom=1.2):
    ren = vtk.vtkRenderer()
    ren.SetBackground(0.965, 0.965, 0.955)
    for a in acts:
        ren.AddActor(a)
    kit = vtk.vtkLightKit()
    kit.SetKeyLightIntensity(0.85)
    kit.AddLightsToRenderer(ren)
    cam = ren.GetActiveCamera()
    cam.SetPosition(*pos)
    cam.SetFocalPoint(0, 0, 0)
    cam.SetViewUp(*up)
    ren.ResetCamera()
    cam.Zoom(zoom)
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
    grab.Update()
    img = grab.GetOutput()
    x0, x1, y0, y1, _, _ = img.GetExtent()
    px = numpy_support.vtk_to_numpy(img.GetPointData().GetScalars()).reshape(y1 - y0 + 1, x1 - x0 + 1, -1)
    rows, cols = np.nonzero(np.abs(px[..., :3].astype(int) - px[0, 0, :3]).sum(axis=2) > 24)
    m = 50  # crop to the parts with a margin, so they sit centred
    clip = vtk.vtkExtractVOI()
    clip.SetInputData(img)
    clip.SetVOI(max(cols.min() - m, 0), min(cols.max() + m, x1), max(rows.min() - m, 0), min(rows.max() + m, y1), 0, 0)
    w = vtk.vtkPNGWriter()
    w.SetFileName(os.path.join(HERE, f"{name}.png"))
    w.SetInputConnection(clip.GetOutputPort())
    w.Write()
    print("written", f"{name}.png")


if __name__ == "__main__":
    p = export()
    # both decks as laid out in Fusion, the upper deck moved closer
    render("chassis", [actor(p["lower-deck"], GREY), actor(p["upper-deck"], GREY, (0, -73, 0))], (-330, -420, 380))
    render("controller", [actor(p["controller-box"], PURPLE), actor(p["controller-lid"], PURPLE)], (-120, -260, 260))
    render("wheel-rim", [actor(p["wheel-rim"], GREY)], (-120, -150, 130))
