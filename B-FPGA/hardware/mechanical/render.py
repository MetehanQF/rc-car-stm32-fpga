"""Renders upper-deck.stl to PNG images with VTK, in the style of C-Rover/mechanical/render.py.

    python B-FPGA/hardware/mechanical/render.py      -> B-FPGA/hardware/mechanical/upper-deck.png
"""
import os

import numpy as np
import vtk
from vtk.util import numpy_support

HERE = os.path.dirname(os.path.abspath(__file__))
STL = os.path.join(HERE, "upper-deck.stl")
COLOR = (0x3B / 255, 0x40 / 255, 0x48 / 255)  # printed in black


def actor():
    r = vtk.vtkSTLReader()
    r.SetFileName(STL)
    n = vtk.vtkPolyDataNormals()
    n.SetInputConnection(r.GetOutputPort())
    n.SetFeatureAngle(35)
    n.SplittingOn()
    m = vtk.vtkPolyDataMapper()
    m.SetInputConnection(n.GetOutputPort())
    a = vtk.vtkActor()
    a.SetMapper(m)
    p = a.GetProperty()
    p.SetColor(*COLOR)
    p.SetSpecular(0.25)
    p.SetSpecularPower(25)
    p.SetDiffuse(0.85)
    p.SetAmbient(0.18)
    return a


def render(name, pos, focal=(0, 0, 8), up=(0, 0, 1), size=(1600, 1000), zoom=1.0, ortho=False):
    ren = vtk.vtkRenderer()
    ren.SetBackground(0.965, 0.965, 0.955)
    ren.AddActor(actor())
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
    m = 50  # crop to the part with a margin, so it sits centred
    clip = vtk.vtkExtractVOI()
    clip.SetInputData(img)
    clip.SetVOI(max(cols.min() - m, 0), min(cols.max() + m, x1), max(rows.min() - m, 0), min(rows.max() + m, y1), 0, 0)
    w = vtk.vtkPNGWriter()
    w.SetFileName(os.path.join(HERE, f"{name}.png"))
    w.SetInputConnection(clip.GetOutputPort())
    w.Write()
    print("written", name)


if __name__ == "__main__":
    render("upper-deck", (-300, -230, 230), size=(2000, 1400), zoom=1.2)
