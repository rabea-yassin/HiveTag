"""Step 6: ground pour on both layers, ratsnest, silkscreen texts, design rule check.

The GND pour is a rectangle POUR_INSET inside the board edge on Top and Bottom, POUR_ISOLATE away
from other copper; Fusion also keeps it the design-rule distance from the edge and the holes, and
RATSNEST fills it. Then the SILK texts go on, and the DRC runs.

Safe to re-run: the GND pours and the step's texts are deleted first.
"""
import adsk.electron
import params as P
from ecad import GRID, LAYERS, active_board, batch, f, mm, point, pt, q, signal


def run():
    b = active_board()
    U = adsk.electron.Units
    gnd = signal(b, "GND")

    # remove an earlier pour and earlier silkscreen texts
    for k in reversed(range(gnd.polyPours.count)):
        gnd.polyPours.item(k).deleteMe()
    ours = {t[0] for t in P.SILK}
    for t in [b.texts.item(i) for i in range(b.texts.count)]:
        if t.value in ours:
            t.deleteMe()

    i0, x1, y1 = P.POUR_INSET, P.BOARD_W - P.POUR_INSET, P.BOARD_H - P.POUR_INSET
    ring = [point(x, y) for x, y in [(i0, i0), (x1, i0), (x1, y1), (i0, y1)]]
    for layer in ("Top", "Bottom"):
        gnd.polyPours.addByVertices(ring, LAYERS[layer], U.mm2u(0.254), U.mm2u(P.POUR_ISOLATE))
    batch(b, ["RATSNEST;"], "step6 ratsnest")

    cmds = [GRID, "CHANGE ALIGN CENTER;"]
    for text, x, y, size, layer in P.SILK:
        cmds += [f"LAYER {LAYERS[layer]};", f"CHANGE SIZE {f(size)};", f"TEXT {q(text)} R0 {pt(x, y)};"]
    batch(b, cmds, "step6 silk")

    for i in range(b.signals.count):
        sig = b.signals.item(i)
        print(f"  signal {sig.name:8s} wires {sig.wires.count:2d}  pours {sig.polyPours.count}  "
              f"airwires {sig.airWires.count}")
    print(f"  airwires on the board: {b.airWires.count} (want 0)")

    b.runDrc()
    errs = [b.errors.item(i) for i in range(b.errors.count)]
    print(f"  DRC: {len(errs)} errors")
    for e in errs:
        print(f"    {e.errorType} layer {e.layer} at ({mm(e.x)}, {mm(e.y)}): {e.description} [{e.state}]")
