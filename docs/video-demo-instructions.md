# Video demo instructions — 30-second vertical (TikTok) concept video

**Purpose:** paste this whole file into a video-generating LLM (e.g. Gemini /
Veo) to produce a ~30-second vertical concept video of the finished product:
an Ender-3 3D printer that plays chess against you, moving pieces with an
electromagnet, with an AI coach in the loop.

Reference images in this repo (attach them if the tool accepts image input):
- `docs/ender3-chess-machine.png` — concept rendering of the full machine
- `docs/electromagnet-gripper-hero.png` — close-up of the magnetic gripper
- `3d-models/electromagnet_gripper.png` — the printed gripper part

---

## Master prompt (copy from here)

Create a 30-second vertical video, 9:16 aspect ratio (1080×1920), photorealistic
but warm and slightly cinematic, like a maker-project reveal on TikTok.
No people faces; hands only. Bright workshop, soft daylight, shallow depth
of field. Smooth camera moves, no jump cuts inside a scene. Every chess
piece has the SAME height with a small round steel disc visible on top;
one army is warm gold, the other deep red; the board squares are cream and
dark walnut, printed on the printer bed.

**The machine:** a Creality Ender-3 Pro 3D printer (black aluminium frame,
gantry that moves left-right and up-down, bed that slides front-back).
Clipped under the print head is a small blue 3D-printed holder carrying a
round silver electromagnet with a cone-shaped centering guide underneath.
A chessboard sits on the print bed. A Raspberry Pi with a small touchscreen
and an overhead camera arm sits beside the printer.

**Scene 1 (0–4s) — Hook.** Fast push-in from a wide workshop shot to the
printer. A human hand moves a gold pawn forward two squares, then withdraws.
On-screen text, bold, lower third: "My 3D printer plays chess."

**Scene 2 (4–10s) — The machine answers.** The gantry glides over the board,
descends precisely over a red knight, a soft *click* as the electromagnet
switches on, lifts the piece cleanly, travels in a smooth arc, sets it down
on its new square, magnet off, gantry parks. Camera: slow orbit, close
enough to see the steel disc meet the magnet face. On-screen text:
"One electromagnet. No claw. No strings."

**Scene 3 (10–17s) — How it sees.** Cut to the overhead camera view of the
board with a subtle digital overlay: squares highlight as the human moves a
gold bishop; a small label reads "e2 → e4 detected". Cut to the Pi
touchscreen showing a chess position and the words "Lichess · Stockfish
1200". On-screen text: "A camera watches. A Raspberry Pi thinks."

**Scene 4 (17–24s) — The AI coach.** The human hand hesitates over a piece.
A friendly chat bubble appears from the touchscreen: "Careful — your queen
is hanging. Want a hint?" The hand moves a different piece instead; the
machine immediately captures a red pawn, carrying it to a small tray beside
the board. On-screen text: "An AI coach in the loop."

**Scene 5 (24–30s) — Payoff.** Slightly wider shot, game in progress, both
armies mid-battle, gantry mid-move with a red rook suspended under the
magnet. Warm light. Final on-screen text, centered: "Ender-3 Chess Machine"
then smaller: "Open source · electromagnet edition". Hold 1 second, fade out.

**Narration (optional, calm male voice, conversational):**
"This is my 3D printer — and it plays chess. I move a piece, a camera sees
it, and the printer answers, picking up its pieces with a single
electromagnet. It can play Stockfish at home, or real games on Lichess —
and an AI coach watches over my shoulder. Open source, built on a
brilliant 2021 project."

**Audio:** soft mechanical stepper-motor hum and gentle clicks when the
magnet engages; light upbeat background music, low in the mix; no dramatic
trailer sounds.

**Avoid:** claw grippers, strings, robot arms, humanoid robots, distorted
or melting chess pieces, pieces of different heights, extra fingers, text
other than the specified on-screen text, logos other than a generic
"Ender-3" style frame, dark or horror lighting, fast chaotic cuts.

**Accuracy notes for the model:**
- The magnet holder is BLUE printed plastic; the magnet itself is a small
  silver cylinder, face down, with a cone guide below it.
- Pieces are chunky, modern, Bauhaus-like — recognisable pawn/knight/rook
  silhouettes, all exactly the same height, steel disc on top.
- The printer bed slides front-back while the gantry moves left-right and
  up-down — both motions combine to reach any square.
- Captured pieces go to a tray beside the board, never dropped randomly.

## (end of master prompt)

---

## Credits to include in the post caption

Concept video for the electromagnet edition of
[matou/3d-printer-chess](https://github.com/matou/3d-printer-chess)
(original 2021 project by Matthias Matousek) —
fork: https://github.com/marcocaggioni/3d-printer-chess
This is a concept rendering of the finished machine, not footage of a
completed build.
