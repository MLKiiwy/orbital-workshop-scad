# W4 + F7 — the wheel mount

Each wheel runs on one **693ZZ ball bearing** (3 x 8 x 4 mm) pressed into W4, and the
**M3 screw through it is the axle**.

```
   section through an axle, seen from above

        left cheek              wheel             right cheek
      |===========|                             |===========|
      |[nut]      |-collar-> ||bearing|| <-collar-|    [head]|
      |===========|   pilot  ||  693  ||  pilot  |===========|
      <--------- M3 x 20 screw, head on the right ---------->
         y=-11.3    -6.3    -2    0    2     6.3      11.3
          ^ sunk 2.4 mm, flush            sunk 2.6 mm ^
```

- **W4** runs straight through the wheel — which is what keeps it symmetric — as a 10 mm
  straight band with a 45-degree conical lead-in at each end, so the bearing starts square
  and only has to be pressed over the band.
- **F7 carries a stepped collar** on each cheek. Its tip is a 4.6 mm ring that lands on the
  bearing's **inner race and nothing else** — not the shield, not the outer race, which
  turns with the wheel. Behind that ring the pilot traces W4's own profile a constant
  0.3 mm off it, straight where the seat is straight and 45 degrees out with its lead-in
  cone.
- Tightening the screw clamps *inner race — collar — cheek* on both sides. The inner race
  is the only spacer in the stack, so the clamped stack is 22.6 mm and a bare
  screw-and-nut would need 25 mm of thread to reach across it.

## Why an M3 x 20 reaches

Sinking both ends is what gets it down to 20 mm — and it is also what keeps the hardware
out of the way. The nut goes into a hex pocket in the left cheek until it is flush, and
whatever length the screw is still short by is counterbored under the head on the right:

```
   left cheek              right cheek
   ===========             ===========
   | [nut]   |             |   [head] |
   |  2.4 mm |             |  2.6 mm  |
   | sunk,   |             |  sunk,   |
   | flush   |             |  0.4 mm  |
   | 2.6 mm  |             |  proud   |
   | floor   |             |          |
   ===========             ===========
```

None of that is chosen: `recess_total` is simply what the chosen screw is short by, the
nut takes as much of it as its own thickness allows, and the head counterbore takes the
rest. Because the head's seat moves inboard by exactly the shortfall, **the thread ends
flush with the cheek's outer face** — nothing sharp stands proud of the fork. The only
metal outside the frame is 0.4 mm of the head's dome. An assert names the shortest screw
the fork can take (20 mm) and the render echoes every one of these numbers.

The pocket also stops the nut spinning, so the whole axle goes together with a hex key and
no second spanner.

```
   left cheek, seen from outside

        ( O )     <- F7 screw hole, 3.15 mm close fit
       /     \
      |  hex  |   <- F7 nut pocket, 2.4 mm deep: a vertex
       \     /       points up so its roof is two steep
        -----        slopes and prints without support
```

Both recesses leave at least 1.5 mm of plastic behind them to take the clamp load — 2.6 mm
behind the nut and 2.4 mm under the head at the defaults — and both are asserted to fit
inside the axle boss.

## Why a cone behind the collar

One 4 mm bearing cannot stop a 42 mm wheel rocking on its own. A cone inside a cone can,
and unlike a close sliding fit it self-centres and does not rub: at rest there is 0.3 mm
of clearance per side and the wheel has to tilt before anything touches. Rendering the
frame against both wheels and against both bearings' outer races returns an empty
intersection, so collar-on-inner-race really is the only contact.

The hole and the pocket are both sized by **BOSL2's `screws.scad`** from one spec string
derived from `bearing_id`, rather than by hand-written diameters, so the ISO clearance
tables decide the fit. `show_hardware = true` with `part = "assembled"` draws the real
screw, nut and bearing in place.

## Why it is bolted at all

The first test print's snap-in wheels were not strong enough: the peg's petals had to flex
past a barb once and then hold forever, and the dropout neck had to yield exactly once.
Both are gone. That buys strength at a real cost in loose metal parts — see the safety note
in the [README](../README.md#who-this-is-for).
