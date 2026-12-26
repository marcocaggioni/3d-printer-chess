# Architecture: Pi as a Muse Gadget + Lichess

Question (Marco, Dec 2026): can the Raspberry Pi be a Muse Gadget so Muse
sees the human's move, connects to Lichess to decide the reply, and plays it
on the Ender-3?

Short answer: yes, with a deliberate split of responsibilities.

## The split

**On the Pi (deterministic, local, no tokens):**
- Overhead camera + occupancy detection: which squares changed after the
  human move. Board state is tracked in software, so vision only has to
  answer "what moved", never "what piece is that".
- Game state (python-chess), legality, castling/en-passant/promotion logic.
- Lichess **Board API** client (normal account; designed for e-boards):
  send the human's move, stream the opponent's reply.
- Local Stockfish for offline games and bot-strength ladder
  (UCI_Elo cap), replacing the upstream Sunfish.
- OctoPrint commands + electromagnet GPIO (MOSFET) to physically play moves.

**Muse, via the Gadget link (supervision, not per-move control):**
- See a board snapshot on request and confirm what the vision detected.
- Start/stop games, choose opponent and strength, explain moves,
  commentate, recover from a knocked-over piece or a detection mismatch.
- Update the software, tune detection, read logs.

Why not Muse in the per-move loop? Latency, cost (tokens per move), and
reliability: a chess clock should never wait on a cloud round trip. The Pi
loop is instant and free; Muse is the coach and mechanic, not the hand.

## Fair-play boundary (important)

- **Vs Lichess AI / BOT accounts, or local Stockfish:** Muse may help decide
  moves. Nobody is deceived.
- **Vs human opponents on Lichess (Board API):** engine or Muse assistance
  is forbidden by Lichess. In that mode Muse only operates the board —
  it relays the human's physical move and physically plays the opponent's
  reply, with no suggestions. The human is the player; the printer is a hand.

## Hardware already in place

Marco's Pi #3 (`pidisplay`) is already a Muse Gadget and already runs
OctoPrint for the Ender-3 Pro, with a webcam. Missing pieces: overhead
camera mount with a clear board view, electromagnet + MOSFET wiring,
and the software above.
