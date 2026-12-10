"""Small helpers shared by the build steps. Runs inside Fusion."""
import adsk.core
import adsk.electron


def active_schematic():
    s = adsk.electron.Schematic.cast(adsk.core.Application.get().activeProduct)
    if not s:
        raise RuntimeError("Open the schematic tab in Fusion first.")
    return s


def active_board():
    b = adsk.electron.Board.cast(adsk.core.Application.get().activeProduct)
    if not b:
        raise RuntimeError("Open the 2D PCB tab in Fusion first.")
    return b


def batch(drawing, commands, label=""):
    """Run native Electronics commands as one undoable operation; roll back on any error."""
    ci = drawing.createCommandInput()
    ci.stopOnError = True
    ci.rollbackOnError = True
    for c in commands:
        ci.add(c)
    r = drawing.executeCommands(ci)
    for i in range(r.messages.count):
        m = r.messages.item(i)
        print(f"  [{label}] msg cmd#{m.commandIndex} sev{m.severity}: {m.text}")
    if not r.success:
        for i in range(r.commandResults.count):
            c = r.commandResults.item(i)
            if c.status != 0:
                print(f"  [{label}] FAILED cmd#{c.commandIndex} status {c.status}: {c.command}")
        raise RuntimeError(f"{label}: batch failed and was rolled back")
    print(f"  [{label}] ok, {r.startedCommandCount} commands")
    return r


def q(name):
    """Quote a name for the command line."""
    return "'" + name.replace("'", "''") + "'"


# ---------------------------------------------------------------- board helpers
GRID = "GRID MM 0.01;"   # fine grid so MOVE/WIRE/HOLE land exactly on params.py values
# Fusion numbers the bottom copper layer 304 (EAGLE used 16); Signal.routing reports the copper layers.
LAYERS = {"Top": 1, "Bottom": 304, "Dimension": 20, "tPlace": 21}


def mm(u):
    """Internal units -> mm, rounded to 1 micron."""
    return round(adsk.electron.Units.u2mm(u), 3)


def f(v):
    """A mm number for the command line, without trailing zeros."""
    return f"{v:.4f}".rstrip("0").rstrip(".")


def pt(x, y):
    return f"({f(x)} {f(y)})"


def point(x, y):
    """mm -> an EcadPoint2D in internal units."""
    U = adsk.electron.Units
    return adsk.electron.EcadPoint2D.create(U.mm2u(x), U.mm2u(y))


def signal(board, name):
    for i in range(board.signals.count):
        s = board.signals.item(i)
        if s.name == name:
            return s
    raise KeyError(f"signal {name} is not on the board")


def element(board, name):
    for i in range(board.elements.count):
        e = board.elements.item(i)
        if e.name == name:
            return e
    raise KeyError(f"element {name} is not on the board")


def pads(board, name):
    """{pad name: (x_mm, y_mm)} in board coordinates, from the element's package and placement."""
    import math
    e = element(board, name)
    a = math.radians(e.angle)
    ex, ey = mm(e.x), mm(e.y)
    out = {}
    ps = e.package.pads
    for i in range(ps.count):
        p = ps.item(i)
        px, py = mm(p.x), mm(p.y)
        if e.mirror:
            px = -px
        out[p.name] = (round(ex + px * math.cos(a) - py * math.sin(a), 3),
                       round(ey + px * math.sin(a) + py * math.cos(a), 3))
    return out
