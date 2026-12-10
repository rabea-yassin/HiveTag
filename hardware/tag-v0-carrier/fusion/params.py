"""HiveTag tag v0 carrier: every number the Fusion build steps use.

Change a value here, then re-run only the step that uses it (see ../README.md).
Board coordinates are millimetres with the origin at the board's bottom-left corner, y pointing up
(Fusion Electronics convention). The approved browser preview (../preview.html) draws the same
board with y pointing down from the top edge; the comments give the preview values for checking.
Schematic coordinates are inches on a 0.1 in grid.
"""

# ---------------------------------------------------------------- parts (schematic step 1)
# name: (library device, value shown on the schematic and silkscreen, schematic x, schematic y in inches)
LIB = "Connector"
PARTS = {
    "J1":  ("PINHD-1X7", "XIAO D0-D6",   2.0, 4.0),
    "J2":  ("PINHD-1X7", "XIAO 5V-D7",   5.0, 4.0),
    "J3":  ("PINHD-1X4", "SENSOR",       2.0, 1.5),
    "J4":  ("PINHD-1X2", "PPK2",         5.0, 1.5),
    "JP1": ("PINHD-1X2", "SENS JUMPER",  7.0, 1.5),
}

# ---------------------------------------------------------------- nets (schematic step 2)
# net name: list of (part, pin). Pin numbers follow the header: pin 1 is the square pad.
# XIAO sockets: J1 pins 1-7 = D0..D6, J2 pins 1-7 = 5V, GND, 3V3, D10, D9, D8, D7 (pin 1 at the USB end).
# SENSOR J3 follows the STEMMA QT order: 1 GND (black), 2 V+ (red), 3 SDA (blue), 4 SCL (yellow).
NETS = {
    "3V3":      [("J2", "3"), ("J4", "1"), ("JP1", "1")],
    "GND":      [("J2", "2"), ("J4", "2"), ("J3", "1")],
    "3V3_SENS": [("JP1", "2"), ("J3", "2")],
    "SDA":      [("J1", "5"), ("J3", "3")],
    "SCL":      [("J1", "6"), ("J3", "4")],
}
# Unused socket pins get a text note on the schematic instead of a net.
PIN_NOTES = {
    "J1": ["D0", "D1", "D2", "D3", "D4 / SDA", "D5 / SCL", "D6"],
    "J2": ["5V", "GND", "3V3", "D10", "D9", "D8", "D7"],
    "J3": ["GND black", "V+ red", "SDA blue", "SCL yellow"],
    "J4": ["+ 3V3", "- GND"],
    "JP1": ["3V3", "3V3_SENS"],
}
STUB_IN = 0.4          # length of the net stub drawn out of each connected pin (inches)

# ---------------------------------------------------------------- board (board steps)
BOARD_W = 34.0         # mm
BOARD_H = 40.0         # mm
CORNER_R = 2.0         # mm, rounded corners

PITCH = 2.54
XIAO_ROW_GAP = 15.24   # VERIFY with calipers when the XIAO arrives
XIAO_CENTER_Y = BOARD_H - 11.5   # preview: pins from 3.88 mm below the top edge, centre 11.5 mm down

# part: (x, y, rotation) of the part's origin (its centre for these headers).
# Rotation is chosen so the headers run the way the preview shows; step 4 reads the pads back and
# reports where pin 1 ended up.
PLACE = {
    "J1":  (BOARD_W / 2 - XIAO_ROW_GAP / 2, XIAO_CENTER_Y, "R270"),   # x 9.38, pins run top->bottom
    "J2":  (BOARD_W / 2 + XIAO_ROW_GAP / 2, XIAO_CENTER_Y, "R270"),   # x 24.62
    "J3":  (BOARD_W / 2, 11.5, "R0"),                                  # preview y 28.5
    "J4":  (8.6 + PITCH / 2, 4.6, "R0"),                               # preview y 35.4
    "JP1": (BOARD_W - 8.6 - PITCH / 2, 4.6, "R0"),
}

HOLE_DRILL = 2.7       # M2.5 clearance, non-plated
HOLE_INSET = 3.2
HOLES = [(HOLE_INSET, HOLE_INSET), (BOARD_W - HOLE_INSET, HOLE_INSET),
         (HOLE_INSET, BOARD_H - HOLE_INSET), (BOARD_W - HOLE_INSET, BOARD_H - HOLE_INSET)]

# Traces. Through-hole pads exist on both layers, so two nets that would cross go on different
# layers and no vias are needed. GND has no traces: the ground pour on both layers connects it.
# Waypoints are in mm. In a waypoint, 's' means "the start pad's coordinate" and 'e' means
# "the end pad's coordinate", so the path follows the pads if a part moves.
TRACE_SIGNAL = 0.3
TRACE_POWER = 0.5
ROUTES = [
    # (net, layer, width, from (part, pin), [waypoints], to (part, pin))
    ("SDA",      "Top",    TRACE_SIGNAL, ("J1", "5"),  [(12.0, "s"), (12.0, 15.0), ("e", 15.0)], ("J3", "3")),
    ("SCL",      "Bottom", TRACE_SIGNAL, ("J1", "6"),  [(11.2, "s"), (11.2, 13.3), ("e", 13.3)], ("J3", "4")),
    ("3V3",      "Top",    TRACE_POWER,  ("J2", "3"),  [("e", "s")],                            ("JP1", "1")),
    ("3V3",      "Top",    TRACE_POWER,  ("JP1", "1"), [("s", 7.6), ("e", 7.6)],                ("J4", "1")),
    ("3V3_SENS", "Bottom", TRACE_POWER,  ("JP1", "2"), [("s", 8.4), ("e", 8.4)],                ("J3", "2")),
]

POUR_ISOLATE = 0.4     # mm gap between the ground pour and other copper
POUR_INSET = 0.3       # mm from the board edge

SILK = [
    # (text, x, y, size mm, layer). Silkscreen prints tPlace and the part names (J1...), not values,
    # so every label that must be on the board is here. Text is centred on (x, y).
    ("HiveTag v0", BOARD_W / 2, BOARD_H - 22.0, 1.2, "tPlace"),   # preview had 26.0; moved off the J3 label
    ("NO USB WITH PPK2", BOARD_W / 2, 1.0, 0.8, "tPlace"),
    # STEMMA QT cable colours under the SENSOR pins (J3 pins 1-4 at x 13.19 .. 20.81)
    ("BLK", BOARD_W / 2 - 1.5 * PITCH, 9.7, 0.7, "tPlace"),
    ("RED", BOARD_W / 2 - 0.5 * PITCH, 9.7, 0.7, "tPlace"),
    ("BLU", BOARD_W / 2 + 0.5 * PITCH, 9.7, 0.7, "tPlace"),
    ("YEL", BOARD_W / 2 + 1.5 * PITCH, 9.7, 0.7, "tPlace"),
    ("SENSOR", 9.4, 11.5, 0.8, "tPlace"),
    ("+ PPK2 -", 8.6 + PITCH / 2, 2.7, 0.7, "tPlace"),
    ("SENS JMP", BOARD_W - 8.6 - PITCH / 2, 2.7, 0.7, "tPlace"),
]
