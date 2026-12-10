# Tag v0 carrier board

A 34 × 40 mm two-layer board that replaces the breadboard for the Phase 0–2 tag. The Seeed XIAO nRF52840 plugs into two sockets. The SHT40 breakout hangs on its STEMMA QT cable, so it sits in the brood nest away from the MCU's heat. Two small headers let a Nordic PPK2 power the tag and measure it. Every part is through-hole on a 2.54 mm grid: no SMD soldering.

Designed in Fusion Electronics (see [ADR 0009](../../docs/decisions/0009-fusion-electronics.md)) from small, re-runnable scripts. Every number lives in [`fusion/params.py`](fusion/params.py).

| 2D board (red = top copper, blue = bottom copper) | 3D PCB |
|---|---|
| ![Board, top view](board-2d.png) | ![3D PCB](board-3d.png) |

The 3D model shows male pin headers for J1–J3 because the library part only has those. The real board uses female sockets there (see the BOM).

## Pin map

| Net | XIAO pin | nRF pin | SENSOR socket J3 (cable wire) | Other |
|---|---|---|---|---|
| 3V3 | 3V3 (J2, 3rd from the USB end) | VDD | via jumper JP1 → pin 2, V+ (red) | PPK2 header J4 pin 1 (+) |
| GND | GND (J2, 2nd) | VSS | pin 1, GND (black) | J4 pin 2 (−), ground pour on both sides |
| 3V3_SENS | | | pin 2, V+ (red) | JP1 pin 2 |
| SDA | D4 (J1, 5th) | P0.04 | pin 3, SDA (blue) | pull-up on the breakout |
| SCL | D5 (J1, 6th) | P0.05 | pin 4, SCL (yellow) | pull-up on the breakout |

- J1 carries D0–D6 and J2 carries 5V, GND, 3V3, D10, D9, D8, D7. Pin 1 of both is at the top edge, where the XIAO's USB-C port is. The rows are 15.24 mm apart.
- J3 follows the STEMMA QT order, so the cable's jumper ends go in left to right as black, red, blue, yellow. The silkscreen prints BLK, RED, BLU and YEL under the pins.
- The other XIAO pins (5V, D0–D3, D6–D10) are not connected.

## Bill of materials

| Ref | Part | Qty | Note |
|---|---|---|---|
| J1, J2 | Female header 1×7, 2.54 mm, through-hole | 2 | Socket for the XIAO with its pins already soldered |
| J3 | Female header 1×4, 2.54 mm | 1 | SENSOR: the STEMMA QT jumper cable plugs in |
| J4 | Male header 1×2, 2.54 mm | 1 | PPK2 power input |
| JP1 | Male header 1×2 + 2.54 mm jumper cap | 1 | Sensor jumper |
| H1–H4 | M2.5 mounting holes, 2.7 mm, no copper | 4 | For the enclosure later |
| PCB | 2 layers, 1.6 mm FR-4, ground pour on both sides | 1 | Fits JLCPCB-style rules: 0.3 mm traces at the thinnest |

There are no resistors or capacitors: the breakout already has its I²C pull-ups and decoupling, and so does the XIAO. [`export/bom.csv`](export/bom.csv) is the same list as Fusion sees it.

## How to use it

| Mode | Setup | What it measures |
|---|---|---|
| Normal (Phase 0–1) | USB-C into the XIAO, jumper on JP1 | Nothing. Flash the firmware and read data. |
| Whole tag (Phase 2) | USB unplugged, PPK2 in source-meter mode on J4 (3.0 V), jumper on JP1 | Energy per reading for the whole tag: MCU, radio and sensor |
| Sensor only (Phase 2) | Tag powered as above, jumper removed, PPK2 in ammeter mode across JP1 | Current drawn by the SHT40 breakout alone |

**Never plug in USB while the PPK2 powers J4.** Two supplies would fight over the 3V3 rail. The silkscreen says so at the bottom edge.

Before Phase 2, check the breakout for a power LED or a regulator. Either one wastes energy on every reading. Adafruit boards usually have a jumper to cut the LED.

## Files

| Path | What it is |
|---|---|
| [`fusion/`](fusion/) | The build scripts (below) and the CAM job |
| [`export/schematic.pdf`](export/schematic.pdf) | Schematic |
| [`export/board.pdf`](export/board.pdf) | Board at 1:1. Print it and hold the parts against it to check the fit. |
| [`export/hivetag-tag-v0-carrier.sch`](export/hivetag-tag-v0-carrier.sch), [`.brd`](export/hivetag-tag-v0-carrier.brd) | EAGLE 9.6 files. KiCad and EAGLE can open them. |
| [`export/bom.csv`](export/bom.csv) | Parts list from the board |
| [`export/gerbers.zip`](export/gerbers.zip) | Gerber and drill files to upload to a PCB maker. One drill file holds the 22 pad holes (1.016 mm) and the 4 mounting holes (2.7 mm); when ordering, say the 2.7 mm holes need no plating. |
| [`preview.html`](preview.html) | The browser preview approved before any Fusion work |

## Rebuilding the board in Fusion

Each step is a small Python file that runs inside Fusion (the Fusion MCP connector's script tool, or Utilities → Scripts). It reads its numbers from `params.py`, runs native Electronics commands, then reads the result back and prints it. Every step is safe to re-run. To change something, edit `params.py` and re-run only the step that uses the value.

| Step | Open tab | Does |
|---|---|---|
| `step1_schematic_parts.py` | Schematic | Adds J1–J4 and JP1 and sets their values |
| `step2_schematic_nets.py` | Schematic | Wires the nets with named stubs and adds pin notes |
| (by hand) | Electronics Design | Click **New PCB**. The board comes out linked to the schematic, with all five parts. |
| `step3_board_outline.py` | 2D PCB | Replaces the default outline with 34 × 40 mm and 2 mm corners, and adds the four 2.7 mm holes |
| `step4_board_place.py` | 2D PCB | Moves and rotates each part, then checks that the XIAO rows are 15.24 mm apart with pin 1 at the top |
| `step5_board_route.py` | 2D PCB | Rips up and redraws the traces in `ROUTES` with `Signal.routing.routePath` |
| `step6_board_pour.py` | 2D PCB | Adds the GND pour on both layers, runs RATSNEST, adds the silkscreen text, and runs the DRC |
| `step7_export.py` | 2D PCB | Writes everything in `export/`; `run(cam=True)` also makes `gerbers.zip` from the saved board |

To run a step from a script runner, put the `fusion/` folder on `sys.path`, import the step and call `run()`. The result after step 6 is **0 airwires and 0 DRC errors**.

What surprised us in Fusion, so it doesn't surprise you:

- **Grid.** `MOVE` snaps to the current grid, so every board step first sets `GRID MM 0.01;`. On the default grid the XIAO rows landed 15.204 mm apart.
- **Layer numbers.** Fusion numbers the bottom copper layer **304**, not EAGLE's 16. A trace on 16 (or 2) is not on the pads' layer and leaves a zero-length airwire. `routePath` refuses a wrong layer and names the right ones. CAM jobs and EAGLE exports still use 16; Fusion maps it to 304 itself.
- **CAM job.** `carrier_2_layer.cam` is Fusion's default 2-layer job, cut down to Gerber and drill outputs. The full job also writes a Gerber job file and an assembly BOM, which carry the Fusion account owner's name, email, hub and project, so step 7 leaves them out and refuses to zip any file that names a person. A CAM job's `author` must stay a `{name, email}` object, or the whole job fails with "The CAM job failed".
- **Linked boards.** The API cannot delete a signal's wires on a board linked to a schematic, so step 5 uses the `RIPUP` command instead.
- **Silkscreen.** It prints the layout layer and the part names, not values, so every label the board needs is in `SILK`.

## Check when the parts arrive

- Measure the XIAO's row spacing (15.24 mm in Seeed's footprint) and check its pin order. If either is off, change `XIAO_ROW_GAP` or `PLACE` and re-run steps 4–7.
- Plug the sockets and the jumper cap into the 1:1 print of `board.pdf`.
