# Roadmap — Electromagnet Edition

🌐 Project site: https://marcocaggioni.github.io/3d-printer-chess/

A fork of [matou/3d-printer-chess](https://github.com/matou/3d-printer-chess)
(2021) by Matthias Matousek. We keep his idea — board on the print bed,
camera watches the human, engine thinks, gantry moves pieces — and change
the gripper: an **electromagnet** instead of the extruder-driven claw, so it
works on a stock Bowden Ender-3 Pro. The Raspberry Pi is also a **Muse
Gadget**, putting Muse in the loop as coach and mechanic (see
[`architecture-muse-gadget.md`](architecture-muse-gadget.md)).

## Phase 0 — Design ✅ done (Dec 2026)
- [x] Electromagnet design notes ([`electromagnet-design.md`](electromagnet-design.md))
- [x] Parametric OpenSCAD gripper + STL ([`../3d-models/`](../3d-models/))
- [x] Controller with upstream interface ([`../src/magnet_gripper.py`](../src/magnet_gripper.py))
- [x] Architecture doc + project site
- *Exit: design is written down and buildable.*

## Phase 1 — Fit & wire ⏭ next
- [ ] Measure/photograph the real Ender-3 Pro hotend shroud; set slot spacing
- [ ] Print the holder (PETG)
- [ ] Buy [Adafruit 3872 P20/15, 5 V](https://www.adafruit.com/product/3872)
- [ ] MOSFET + flyback diode on a Pi GPIO; bench pickup test
- *Exit: magnet picks up a steel disc reliably, on command, from the Pi.*

## Phase 2 — Pieces & board
- [ ] Same-height piece tops, 16 mm caps, steel-disc pockets
- [ ] Print test pawn → full army; 27 mm squares; captured-piece tray
- *Exit: gantry picks and places any piece on any square, repeatably.*

## Phase 3 — Vision
- [ ] Overhead camera mount; square-occupancy change detection
- [ ] Software tracks position (python-chess); Muse snapshot checks via Gadget
- *Exit: human move detected and validated without touching a keyboard.*

## Phase 4 — Opponents
- [ ] Lichess Board API: play AI / BOT accounts (fair-play rules in architecture doc)
- [ ] Local Stockfish strength ladder (400 / 800 / 1200 …) for offline games
- [ ] Muse conversational layer: setup, hints vs bots, explanations, recovery
- *Exit: a full game vs a Lichess bot, hands only on your own pieces.*

## Phase 5 — First full game 🎉
- [ ] Captures, castling, en passant, promotion — all physical
- [ ] Marco vs the printer, Muse commentating
- *Exit: game finishes; printer unclips back to printing.*
