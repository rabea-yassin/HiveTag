"""Step 2: wire the schematic with named net stubs, then add pin notes.

Each connected pin gets a short wire stub that leaves the pin and carries the net's name and a
label. Stubs with the same name are one net, so the drawing stays tidy and each net can be
renamed or moved in Fusion like any hand-drawn wire. Unconnected socket pins get a text note
(D0, D1, ...) so the schematic shows the XIAO's pinout.

Re-running: pins that already have a net are skipped.
"""
import params as P
from ecad import active_schematic, batch, q


def _pins(s):
    """{(part, pin): (x_inch, y_inch, connected_net_or_None)} from the live schematic."""
    out = {}
    sheet = s.sheets.item(0)
    insts = sheet.instances
    # internal units -> inch, calibrated on a part whose position we placed in step 1
    scale = None
    for i in range(insts.count):
        inst = insts.item(i)
        if inst.name in P.PARTS and P.PARTS[inst.name][2] != 0:
            scale = inst.x / P.PARTS[inst.name][2]
            break
    for i in range(insts.count):
        inst = insts.item(i)
        for k in range(inst.pins.count):
            p = inst.pins.item(k)
            pos = p.position
            net = p.net.name if p.net else None
            out[(inst.name, p.name)] = (round(pos.x / scale, 3), round(pos.y / scale, 3), net)
    return out


def run(stub=P.STUB_IN):
    s = active_schematic()
    pins = _pins(s)
    cmds = ["GRID INCH 0.1;"]
    for net, members in P.NETS.items():
        for part, pin in members:
            x, y, have = pins[(part, pin)]
            if have:
                print(f"  {part}.{pin} already on {have}, skipped")
                continue
            # the pinhead symbol's pins point left, so the stub goes left
            x2 = round(x - stub, 3)
            cmds.append(f"NET {q(net)} ({x} {y}) ({x2} {y});")
            cmds.append(f"LABEL R180 ({round(x - stub / 2, 3)} {y}) ({x2} {y});")  # R180: text reads away from the pin
    batch(s, cmds, "step2 nets")

    # pin notes to the right of each symbol, on the Info layer
    notes = ["LAYER 97;", "CHANGE SIZE 0.05;"]
    for part, names in P.PIN_NOTES.items():
        for idx, text in enumerate(names, start=1):
            x, y, _ = pins[(part, str(idx))]
            notes.append(f"TEXT {q(text)} R0 ({round(x + 0.45, 3)} {round(y - 0.025, 3)});")
    batch(s, notes, "step2 pin notes")

    pins = _pins(s)
    for net, members in P.NETS.items():
        got = sorted(f"{a}.{b}" for (a, b), (_, _, n) in pins.items() if n == net)
        want = sorted(f"{a}.{b}" for a, b in members)
        print(f"  {net:9s} {'OK ' if got == want else 'MISMATCH'} {got}")
