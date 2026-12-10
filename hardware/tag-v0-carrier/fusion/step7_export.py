"""Step 7: export the design files into hardware/tag-v0-carrier/export/.

- schematic.pdf, board.pdf          drawings
- hivetag-tag-v0-carrier.sch/.brd  EAGLE 9.6 files, readable by KiCad and EAGLE
- bom.csv                           one row per part on the board
- gerbers.zip (cam=True)            Gerber and drill files from carrier_2_layer.cam, for a PCB maker

The CAM job runs on the board *as saved*, so save the board in Fusion before run(cam=True).
carrier_2_layer.cam is Fusion's default 2-layer job (which uses EAGLE layer numbers; Fusion maps
16 to its bottom layer 304 itself) with only the Gerber and drill outputs, no Gerber job file, and
output paths without hub or project names. The Gerber job file and the assembly BOM carry the
account owner's name, email, hub and project, and this repo is public, so the zip is checked for them.

Safe to re-run: every file is overwritten.
"""
import csv
import os
import re
import shutil
import adsk.core
import adsk.electron

HERE = os.path.dirname(os.path.abspath(__file__))
OUT = os.path.join(os.path.dirname(HERE), "export")
NAME = "hivetag-tag-v0-carrier"


def _products():
    app = adsk.core.Application.get()
    sch = brd = None
    for i in range(app.documents.count):
        d = app.documents.item(i)
        p = d.products.item(0) if d.products.count else None
        if adsk.electron.Schematic.cast(p) and "HiveTag" in d.name:
            sch = adsk.electron.Schematic.cast(p)
        if adsk.electron.Board.cast(p):
            brd = adsk.electron.Board.cast(p)
    if not sch or not brd:
        raise RuntimeError("Open the HiveTag schematic and its 2D PCB in Fusion first.")
    return sch, brd


def _pdf(product, path):
    em = product.exportManager
    o = em.createPdfExportOptions(path)
    o.showCaption = False
    if not em.execute(o):
        raise RuntimeError(f"PDF export failed: {path}")


def _eagle(em, opts, path):
    if not em.execute(opts):
        raise RuntimeError(f"EAGLE export failed: {path}")


def _bom(brd, path):
    rows = []
    for i in range(brd.elements.count):
        e = brd.elements.item(i)
        rows.append((e.name, e.value, e.package.name, e.package.library))
    rows.sort()
    with open(path, "w", newline="") as f:
        w = csv.writer(f)
        w.writerow(["Part", "Value", "Package", "Library"])
        w.writerows(rows)


def run(cam=False):
    sch, brd = _products()
    os.makedirs(OUT, exist_ok=True)
    out = lambda n: os.path.join(OUT, n)

    _pdf(sch, out("schematic.pdf"))
    _pdf(brd, out("board.pdf"))
    p = out(NAME + ".sch")
    _eagle(sch.exportManager, sch.exportManager.createEagleSchExportOptions(p), p)
    p = out(NAME + ".brd")
    _eagle(brd.exportManager, brd.exportManager.createEagleBrdExportOptions(p), p)
    _bom(brd, out("bom.csv"))

    if cam:
        tmp = out("cam")
        shutil.rmtree(tmp, ignore_errors=True)
        os.makedirs(tmp)
        em = brd.exportManager
        o = em.createCamExportOptions(os.path.join(HERE, "carrier_2_layer.cam"))
        o.outputFolder = tmp
        files = em.executeCamExport(o)
        if not files:
            raise RuntimeError("CAM export wrote nothing; is the board saved?")
        for f_ in files:
            text = open(f_, "rb").read().decode("latin-1")
            if "Owner" in text or re.search(r"[\w.+-]+@[\w-]+\.[\w.]+", text):
                shutil.rmtree(tmp)
                raise RuntimeError(f"{os.path.basename(f_)} names a person; not zipping it into a public repo")
        shutil.make_archive(out("gerbers"), "zip", tmp)
        shutil.rmtree(tmp)
        print(f"  CAM: {len(files)} files -> gerbers.zip")
        for f_ in files:
            print("   ", os.path.relpath(f_, tmp))

    for n in sorted(os.listdir(OUT)):
        print(f"  export/{n}  {os.path.getsize(out(n))} bytes")
