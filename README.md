# 3D Printer Chess — Electromagnet Edition

![Concept rendering: Ender-3 Pro chess machine with electromagnet gripper](docs/ender3-chess-machine.png)

*Concept rendering (OpenSCAD, [`docs/ender3-chess-machine.scad`](docs/ender3-chess-machine.scad)): the board on the print bed, same-height pieces with steel discs in their tops, and the blue electromagnet gripper on the gantry, mid-move.*

**Play chess against your 3D printer.** A human moves pieces on a board that
sits on the print bed; a camera watches, a chess engine thinks, and the
printer's gantry picks up its own pieces and moves them. Tactile chess,
against a machine that physically reaches across the board.

🌐 **Project site:** https://marcocaggioni.github.io/3d-printer-chess/ — the story, an animated move demo, architecture and [roadmap](docs/ROADMAP.md).

## Where this comes from

This is a fork of the wonderful
[matou/3d-printer-chess](https://github.com/matou/3d-printer-chess) project
(2021) by Matthias Matousek, who turned a Creality Ender-3 Pro into a
chess-playing robot: a printed claw gripper over the print head, closed by a
string pulled by the extruder motor, webcam vision to detect the human's
move, a chess AI, and OctoPrint on a Raspberry Pi to move the gantry.
It is a clever, joyful build — go watch
[his video](https://youtu.be/6b2As388-Ro) and read the
[Hackaday write-up](https://hackaday.com/2021/03/06/print-chess-pieces-then-defeat-the-chess-playing-printer/).

## What we are changing, and why

The original gripper has one hard requirement: a **direct-drive extruder**
mounted on the print head, because the extruder motor is the claw's actuator.
Our printer is a **stock Bowden Ender-3 Pro** — the extruder motor sits on
the frame, so there is no string to pull. The claw also means six printed
parts, a printed spring, string stretch, cold-extrusion (`M302 P1`) with the
filament removed, and captured pieces dropped in the corner.

So this fork simplifies the gripper to an **electromagnet**:

- **One printed part, no moving parts.** A holder clips/bolts to the hotend
  shroud and carries a small 5 V electromagnet
  ([P20/15, 20 × 15 mm](https://www.adafruit.com/product/3872), 0.22 A,
  2.5 kg holding force — real pickup ≈ 250–500 g, plenty for printed pieces).
- **Pieces designed for it.** Every piece has the same top height and a
  steel disc glued into its top, so one fixed Z picks up anything from pawn
  to queen. A centering cone under the magnet registers over the piece cap
  and centres the disc under the magnet face.
- **The extruder is never touched.** No cold extrusion, no filament removal,
  no firmware change. Unclip the holder and the printer prints again.
- **One GPIO pin** on the OctoPrint Raspberry Pi switches the magnet through
  a MOSFET (with a flyback diode — never drive the coil from a GPIO directly).

A move is just: descend → magnet ON → lift → travel → descend → magnet OFF.

![Electromagnet gripper close-up](docs/electromagnet-gripper-hero.png)

## Status

Early, honest work in progress (started December 2026):

- [x] Design notes: [`docs/electromagnet-design.md`](docs/electromagnet-design.md)
- [x] Parametric OpenSCAD gripper:
      [`3d-models/electromagnet_gripper.scad`](3d-models/electromagnet_gripper.scad)
      (+ rendered STL; socket for a 20 × 15 mm magnet, centering cone,
      slotted mounting plate — slot spacing still to be measured against
      the real shroud)
- [x] Controller with the upstream interface (`from_to` / `remove` / `park`):
      [`src/magnet_gripper.py`](src/magnet_gripper.py)
- [ ] Chess pieces with same-height tops and steel-disc pockets
- [ ] Mounting plate fitted to the Ender-3 Pro shroud
- [ ] Magnet + MOSFET wiring on the Pi, first pickup test
- [ ] Move detection: reuse upstream OpenCV, or track board state in
      software and detect only square-occupancy changes
- [ ] First full game

Everything upstream — board, Bauhaus-style pieces, vision, engine glue —
remains in the tree and is the starting point we build on.

## Safety

This is a hobby build. The gantry moves where software tells it; keep hands
clear while it plays, verify Z heights before the first pickup, and use a
proper driver with kick-back protection for the coil. Use at your own risk.

## Credit

Original project, models and code: Matthias Matousek ([@matou](https://github.com/matou)),
2021. This fork's electromagnet redesign: Marco Caggioni, with Muse.
