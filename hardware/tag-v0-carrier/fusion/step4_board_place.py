"""Step 4: place the five headers.

MOVEs and ROTATEs each part to PLACE, then reads the pads back and reports where pin 1 of
each header landed. For the XIAO sockets J1/J2, pin 1 must be at the top (USB end) and the two
rows must be XIAO_ROW_GAP apart.

Safe to re-run: MOVE and ROTATE set absolute positions.
"""
import params as P
from ecad import GRID, active_board, batch, element, mm, pads, pt, q


def run():
    b = active_board()
    cmds = [GRID]
    for name, (x, y, rot) in P.PLACE.items():
        cmds.append(f"MOVE {q(name)} {pt(x, y)};")
        cmds.append(f"ROTATE ={rot} {q(name)};")
    batch(b, cmds, "step4 place")

    for name, (x, y, rot) in P.PLACE.items():
        e = element(b, name)
        ps = pads(b, name)
        first, last = ps["1"], ps[str(len(ps))]
        print(f"  {name:3s} at ({mm(e.x)}, {mm(e.y)}) angle {e.angle}: pin 1 {first}, pin {len(ps)} {last}")

    j1, j2 = pads(b, "J1"), pads(b, "J2")
    gap = round(j2["1"][0] - j1["1"][0], 3)
    top_ok = all(p["1"][1] > p["7"][1] for p in (j1, j2))
    print(f"  XIAO rows {gap} mm apart (want {P.XIAO_ROW_GAP}), pin 1 at the top: {top_ok}")
    if abs(gap - P.XIAO_ROW_GAP) > 0.01 or not top_ok:
        raise RuntimeError("XIAO sockets are not where params.py says")
