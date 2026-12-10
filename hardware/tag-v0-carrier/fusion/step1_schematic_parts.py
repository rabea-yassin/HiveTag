"""Step 1: add the five header parts to the schematic (no wiring yet).

Safe to re-run: parts that already exist are skipped.
"""
import params as P
from ecad import active_schematic, batch, q


def run():
    s = active_schematic()
    existing = {s.parts.item(i).name for i in range(s.parts.count)}
    # one small batch per part: each part is its own undo step, and a slow or failed part
    # can't leave the others half-added
    for name, (device, value, x, y) in P.PARTS.items():
        cmds = ["GRID INCH 0.1;"]
        if name in existing:
            print(f"  {name} already there, not added again")
        else:
            cmds.append(f"ADD {q(device + '@' + P.LIB)} {q(name)} R0 ({x} {y});")
        cmds.append(f"VALUE {q(name)} {q(value)};")
        batch(s, cmds, f"step1 {name}")
    names = sorted(s.parts.item(i).name for i in range(s.parts.count))
    print("  parts now:", names)
