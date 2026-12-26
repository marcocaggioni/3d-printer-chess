# Electromagnet gripper variant

Goal: play chess on a **stock Bowden Ender-3 Pro** (OctoPrint on a Raspberry Pi)
without the upstream string-and-claw gripper, which assumes a direct-drive
extruder mounted on the print head.

## Idea

Replace the claw with one small electromagnet in a printed holder that clips to
the hotend shroud. Every piece carries a steel disc in its top, and **all piece
tops sit at the same height**, so one fixed Z works for every pickup.

A move is: descend to the piece top -> magnet ON -> lift -> travel ->
descend -> magnet OFF -> park.

## Why

- One printed holder instead of six gripper parts; no moving parts, no string,
  no printed spring to fatigue.
- Never touches the extruder: no cold-extrusion (`M302 P1`), no filament
  removal, no firmware change. Unclip the holder and the printer prints again.
- Grip force does not drift with string stretch.

## Trade-offs

- Alignment matters: the magnet face must land centered on the steel disc.
  Mitigation: a printed centering cone around the magnet, 27 mm squares
  (upstream board), and pieces with a shallow recess the cone registers into.
- A strong magnet can tug a neighbouring piece. Mitigation: small magnet
  (20 mm class), travel height well above piece tops, descend only over the
  target square.
- Needs one GPIO-switched power stage (below). The claw needed none.

## Parts (to verify on the bench)

- Electromagnet, 5 V, ~20 mm diameter (e.g. P20/15 class, rated holding
  force >> piece weight; pieces are tens of grams).
- Logic-level MOSFET module or IRLZ44N + flyback diode across the coil.
  Do not drive the coil from a GPIO pin directly.
- Steel discs/washers ~12 mm diameter, ~1.5 mm thick, one per piece,
  glued into a printed pocket in the piece top.
- Printed holder: clip for the Ender-3 Pro hotend shroud + centering cone.
  Dimensions TBD after measuring the shroud; keep the magnet face a known
  offset below the nozzle tip and record it as `magnet_z_offset`.

## Pieces

- Same top height for every piece (start: 45 mm); differentiate pieces by
  silhouette below the top cap, Bauhaus-style like upstream.
- Top cap: 16 mm square, pocket for the 12 mm steel disc, shallow recess
  for the centering cone.
- Base <= 22 mm so pieces clear each other on 27 mm squares.

## Software

`src/magnet_gripper.py` mirrors the upstream `Octoprint` interface
(`from_to`, `remove`, `park`) so `main.py` / move detection can be reused,
but replaces extruder commands with magnet on/off through a callback
(GPIO on the Pi by default; injectable for testing). Captured pieces go to
a tray position instead of being dropped at (0,0).

## Open questions

1. Exact shroud clip geometry on Marco's Ender-3 Pro (measure / photo).
2. Magnet model on hand or to order; coil current at 5 V.
3. Piece top height vs. Z travel and camera view.
4. Whether move detection (upstream OpenCV) is reused as-is, or board state
   is tracked in software and only square occupancy changes are detected.
