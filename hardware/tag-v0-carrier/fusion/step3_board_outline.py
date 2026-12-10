"""Step 3: board outline and mounting holes.

Removes whatever is on layer 20 (Dimension), which is Fusion's default outline (about 192 x 100 mm) on a
new board, and draws the BOARD_W x BOARD_H outline with CORNER_R rounded corners. Then replaces
the board's non-plated holes with the HOLES list.

Safe to re-run: the old outline and holes are deleted first.
"""
import params as P
from ecad import GRID, active_board, batch, mm, pt, f


def _old_outline(board):
    return [board.wires.item(i) for i in range(board.wires.count) if board.wires.item(i).layer == 20]


def run():
    b = active_board()

    old = _old_outline(b)
    holes = [b.holes.item(i) for i in range(b.holes.count)]
    print(f"  removing {len(old)} outline wires and {len(holes)} holes")
    for obj in old + holes:
        obj.deleteMe()

    W, H, R = P.BOARD_W, P.BOARD_H, P.CORNER_R
    # counter-clockwise from the bottom edge; each corner is a +90 degree arc
    edges = [
        ((R, 0), (W - R, 0), 0), ((W - R, 0), (W, R), 90),
        ((W, R), (W, H - R), 0), ((W, H - R), (W - R, H), 90),
        ((W - R, H), (R, H), 0), ((R, H), (0, H - R), 90),
        ((0, H - R), (0, R), 0), ((0, R), (R, 0), 90),
    ]
    cmds = [GRID, "LAYER 20;"]
    for (a, c, curve) in edges:
        arc = f" +{curve}" if curve else ""
        cmds.append(f"WIRE 0 {pt(*a)}{arc} {pt(*c)};")
    batch(b, cmds, "step3 outline")

    batch(b, [GRID] + [f"HOLE {f(P.HOLE_DRILL)} {pt(x, y)};" for x, y in P.HOLES], "step3 holes")

    # read back
    ws = _old_outline(b)
    xs = [mm(v) for w in ws for v in (w.startPoint.x, w.endPoint.x)]
    ys = [mm(v) for w in ws for v in (w.startPoint.y, w.endPoint.y)]
    arcs = sum(1 for w in ws if abs(w.curve) > 1)
    print(f"  outline: {len(ws)} wires ({arcs} arcs), x {min(xs)}..{max(xs)}, y {min(ys)}..{max(ys)} mm")
    for i in range(b.holes.count):
        h = b.holes.item(i)
        print(f"  hole {mm(h.drill)} mm at ({mm(h.x)}, {mm(h.y)})")
