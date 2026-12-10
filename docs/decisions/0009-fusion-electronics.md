# 0009. Design schematics and PCBs in Fusion Electronics

- **Date:** 2026-12-10
- **Status:** Accepted
- **Informed by:** the first board, the tag v0 carrier ([hardware/tag-v0-carrier](../../hardware/tag-v0-carrier/))

## Context
The plan was to use KiCad for schematics and PCBs. The owner already designs enclosures and mechanical parts in Autodesk Fusion. Fusion Electronics keeps the schematic, the board and the 3D model of the PCB in one project, so an enclosure can be modelled around the real board. Fusion can also be scripted (schematic and board commands from Python), which lets the board be generated and checked from code instead of only by hand.

## Decision
Design HiveTag schematics and PCBs in Fusion Electronics, starting with the tag v0 carrier. KiCad stays a possible future choice, not the default.

## Consequences
- One tool for boards and enclosures: the board's 3D model goes straight into the enclosure design.
- Fusion files live in the Autodesk cloud, not in git. Each board folder in `hardware/` must hold the exported files that matter: schematic PDF, BOM, Gerbers for ordering, and the EAGLE-format `.sch`/`.brd` when Fusion can export them.
- The EAGLE files are also the way out: KiCad can import them if this decision is reversed.
- Fusion's free tiers limit board size and layer count. The current licence has no such limit, but a later licence change could bring them back. Small 2-layer boards (everything up to Phase 5) fit the free limits anyway.
