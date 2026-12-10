"""Step 5: draw the traces in ROUTES.

Each route starts on a pad, follows its waypoints and ends on a pad. In a waypoint, 's' and 'e'
stand for the start and end pad's x or y, so the traces follow the pads if a part moves.
Through-hole pads have copper on both layers, so no vias are needed.

Traces are drawn with the API's Signal.routing.routePath, which refuses an end that does not land
on copper of the same signal on that layer, so a wrong pad or layer fails loudly instead of
leaving floating copper.

Re-running: the routed signals are ripped up first, then drawn again.
"""
import adsk.electron
import params as P
from ecad import LAYERS, active_board, batch, pads, point, q, signal


def _path(b, route):
    net, layer, width, (p1, n1), waypoints, (p2, n2) = route
    s = pads(b, p1)[n1]
    e = pads(b, p2)[n2]

    def coord(v, axis):
        return s[axis] if v == "s" else e[axis] if v == "e" else float(v)

    return [s] + [(coord(x, 0), coord(y, 1)) for x, y in waypoints] + [e]


def run():
    b = active_board()

    # The board is linked to the schematic, so the API may not delete signal wires;
    # RIPUP turns a signal's traces back into airwires.
    nets = sorted({r[0] for r in P.ROUTES})
    routed = [n for n in nets if signal(b, n).wires.count]
    if routed:
        print(f"  ripping up {', '.join(routed)}")
        batch(b, [f"RIPUP {' '.join(q(n) for n in routed)};"], "step5 ripup")

    for r in P.ROUTES:
        net, layer, width = r[0], r[1], r[2]
        path = _path(b, r)
        print(f"  {net:8s} {layer:6s} {width} mm: " + " -> ".join(f"({x:g}, {y:g})" for x, y in path))
        signal(b, net).routing.routePath([point(x, y) for x, y in path], LAYERS[layer],
                                          adsk.electron.Units.mm2u(width))

    for i in range(b.signals.count):
        sig = b.signals.item(i)
        print(f"  signal {sig.name:8s} wires {sig.wires.count:2d}  airwires {sig.airWires.count}")
    print(f"  airwires on the board: {b.airWires.count} (GND is joined by the pour in step 6)")
