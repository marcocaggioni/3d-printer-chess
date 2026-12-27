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

## Phase 6 — Second game: Hex ⬡
Hex may be the platform's best-fitting game: pure placement — a stone is put
down and never moves, is never captured, never flips. The magnet's whole job
is dropping one disc per turn, and the camera only has to spot which cell
filled. Connect your two opposite sides of a rhombus of hexagonal cells;
draws are impossible.
- [ ] Rhombus board, ~11×11 hex cells (~18 mm pitch), printed in one layer
      on the bed like the chessboard
- [ ] Magnetic discs with steel tops (same height as chess piece tops, so
      the same fixed pickup Z works)
- [ ] Camera occupancy detection per cell; software tracks the position
- [ ] Opponent: open-source Hex engine, or Monte Carlo tree search on the Pi
- *Exit: a full Hex game vs the printer, discs placed by the gantry.*

### The disc reservoir
Hex needs ~60 discs per side within the gantry's reach — but the rhombus
board leaves the square bed's corners free, and that is exactly where the
reservoir goes:
- **Printed tray grids in the free triangular corners** beside the rhombus,
  one tray per colour. Each disc sits in its own shallow pocket at known
  coordinates; the controller picks them sequentially, pocket by pocket —
  no searching, no singulation problem, and the camera can verify a pocket
  is empty after each pick.
- Pockets can hold **short stacks** (e.g. 3–4 discs) if corner area is
  tight, with pickup Z stepping down by one disc thickness per pick from
  that pocket.
- Alternative considered: a **vertical magazine tube** the magnet dips
  into. Compact, but the magnet can lift two discs at once (double-pick)
  and a stuck disc jams the tube — the flat tray grid is dumber and more
  reliable, so it wins.
