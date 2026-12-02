# LEGO DUPLO bakfiets

> A DUPLO-compatible Dutch cargo bike: frame, cargo box, rain tent and two wheels.

## What

A toy "bakfiets" (Dutch front-loader cargo bike) at DUPLO scale, styled after a Dolly:
long low frame, flared cargo box between the wheels, removable rain tent on top.
LEGO has never made one for DUPLO.

## Parts

**5 printed pieces from 4 parts.** Every part has one letter, one name, one `part=`
value, one file and one module — and the letters are what the diagrams below are
labelled with. Sub-features are numbered within their part (`F1`, `B3`, `T4`, …).

| | Part | Qty | `part=` | File | Module |
|---|---|---|---|---|---|
| **F** | Frame | 1 | `"frame"` | [parts/frame.scad](parts/frame.scad) | `frame_part()` |
| **B** | Cargo box | 1 | `"box"` | [parts/cargo-box.scad](parts/cargo-box.scad) | `box_part()` |
| **T** | Rain tent | 1 | `"tent"` | [parts/rain-tent.scad](parts/rain-tent.scad) | `tent_part()` |
| **W** | Wheel | 2 | `"wheel_rear"`, `"wheel_front"` | [parts/wheel.scad](parts/wheel.scad) | `wheel_part(d)` |

The two wheels are **different sizes** — the front one is a third smaller — but they are
one part: `wheel_part(d)` takes the diameter, so there is one file, one module and one set
of parameters behind both. They also need hardware: see
[W4 + F7](#w4--f7--the-wheel-mount).

Two more `part=` values render groups rather than a single piece: `"plate"` (the default)
lays all five pieces out flat in print orientation, and `"assembled"` is the show-off view.

```
                      __________           T   Rain tent     x1
                      |          \         T5  "Celeste", sunk into the roof
                 ==   |  []   []   \       T3  windows, T4 mullion cross
     o     o      |   |             \
    _________     |   |______________\     T1  skirt, grips the B2 collar
      \     /     |   |==============|
       \   /      |   |             /      B   Cargo box     x1
        \ /       |   |  o      o   /      B3  studs, INSIDE the box floor
         |    _|_ |   |____________/       B4  "Celeste", raised on both sides
         |   | o ||   |  U      U  /       B3  sockets, UNDER the box floor
         |   |___||   |__________/
       ____    |  |     ##    ##   ____    F2  deck, 2x2 studs up
     /      \____________________/      \
     |  ()  |                    | ()  |   F   Frame         x1
     \      /____________________\     /       F1 beam, F6 fork legs, F7 axles
       ----                        ---     W   Wheel         x2, two sizes
         ^     ^  ^                        W5  tread pattern, cut into W1
         |     |  F5  steering column + handlebar
         |     F3  rider stand: one stud per foot
         F4  rear rack: two studs
```

### Every named feature

| Part | | Feature | What it is |
|---|---|---|---|
| **F** Frame | F1 | beam | The flat spine, one DUPLO plate thick, exactly as wide as the forks |
| | F2 | cargo deck | 2x2 DUPLO studs up — **B3** clicks onto this |
| | F3 | rider stand | A stud per foot, one DUPLO pitch apart, with a wall to straddle |
| | F4 | rear rack | Two studs over the back wheel, on flared side stays (`rear_rack`) |
| | F5 | steering | A round column, a two-strut triangular brace, and the bar itself |
| | F6 | fork legs | One cheek each side of each wheel; a deep haunch carries the load into F1 |
| | F7 | axles | Screw hole through both cheeks, nut pocket, and the collar that holds **W4**'s bearing |
| | F8 | kickstand | Optional parking stub, foot coplanar with the frame (`kickstand`) |
| **B** Cargo box | B1 | shell | The flared walls — vertical at the back, leaning out at the front |
| | B2 | collar | The straight band at the rim that **T1** grips |
| | B3 | floor | A real 2x2 DUPLO plate: sockets down onto **F2**, studs up inside |
| | B4 | badge | `badge_text` raised on both side walls, with a rounded outline around it |
| **T** Rain tent | T1 | skirt | The band that press-fits down over **B2** |
| | T2 | canopy | Walls and roof, leaning in toward the front |
| | T3 | windows | One per side; two cutting prisms do all four |
| | T4 | mullion cross | Left standing inside the side windows (`tent_window_cross`) |
| | T5 | roof badge | The same word, *sunk* into the roof — the tent prints roof-down |
| **W** Wheel | W1 | tread | The only part that touches the floor |
| | W2 | web | The disc between tread and hub, **centred** in the tread, with lightening holes |
| | W3 | hub boss | Full width, and thick enough to hold the bearing |
| | W4 | bearing seat | The bore a 693ZZ presses into, with a lead-in each end; **F7** clamps it |
| | W5 | tread pattern | A BOSL2 texture cut into **W1**'s outer face (`wheel_texture`) |
| | W6 | dished faces | What is left either side of the centred **W2** — 1.5 mm deep, 45-degree walls |

### How the pieces mate

```
      T  Rain tent     T1 skirt presses down over the B2 collar
          |
          v
      B  Cargo box     B3 sockets click down onto the F2 deck studs
          |
          v
      F  Frame         F7's collar clamps the bearing in W4, one screw per axle
          ^
          |
      W  Wheel  x2     bolted on through a steel bearing, two sizes
```

## Model layout

The model is one Customizer and five geometry files:

```
lego-duplo-bakfiets.scad    parameters, shared heights, assembly, print plate
parts/
  duplo.scad                the shared DUPLO interface (2x2 plate, single stud)
  badge.scad                the shared lettering (B4 and T5)
  frame.scad                part F
  cargo-box.scad            part B
  rain-tent.scad            part T
  wheel.scad                part W
```

`duplo.scad` and `badge.scad` are not printed parts — they are helpers that more than one
part calls, and they follow the same include rule as the rest.

Each part file owns its own derived values, its own `assert()`s and its own `echo` lines,
so a failing assert now names the file and line of the part that is wrong.

**Open `lego-duplo-bakfiets.scad`, never a part file.** The part files are pulled in with
`include`, which merges them into the main file's scope — that is how they read
`wheelbase`, `box_h` and the rest without threading fifty arguments through every module
call. The cost is that a part file produces no geometry on its own, so it cannot be
previewed or exported directly. `scripts/validate.sh` knows this and resolves any part
file you hand it to the main model that includes it.

The parameters have to live in the main file: OpenSCAD's Customizer only reads top-level
assignments from the root file, and a parameter moved into an include stops responding to
the Customizer and to `-D`.

## The DUPLO interfaces

**Two real DUPLO interfaces**, both generated by `LEGO.scad` rather than hand-modelled,
and both living in [parts/duplo.scad](parts/duplo.scad):

- **F2 frame deck** — a 2x2 DUPLO plate, studs up. The cargo box clicks onto it.
- **B3 box floor** — a 2x2 DUPLO plate, sockets down onto the deck and **studs up inside
  the box**, so a DUPLO figure or a 2x2 brick clicks in and does not fall out when the
  bike is pushed around.

## B — the cargo box

The box's bottom footprint is exactly the 31.8 mm plate and its walls lean outward going
up, so the interior stays wider than 31.8 mm all the way to the rim — which is what a 2x2
brick needs to drop in.

**The B1 shell is deliberately lopsided**, the way a real bakfiets box is:

```
      side view, +X toward the front wheel

      back                              front
       |  <- vertical, tucks up         /
       |     against the handlebar     /  <- leans out 23 mm and
       |                              /      sits over the wheel
       |_____________________________/
       |      B3  2x2 DUPLO plate    |
            ====== F2  deck ======          (OOO) front wheel
```

- The **back wall is vertical** so the box can sit as close to the handlebar as possible —
  2 mm of clearance, asserted, counting the tent skirt.
- The **front face leans out** over the front wheel. An assert checks the perpendicular
  distance from the wheel's centre to that sloped face rather than a plain horizontal gap,
  because the box is *meant* to overhang the wheel. Default clearance is 4.6 mm.
- The lean runs the full height of the box so it stays under 45 degrees and needs no
  support; `box_flare_front <= box_flare_h` is asserted.

> LEGO.scad has **no wheel module** — it only exposes `block()`, `uncenter()`, `place()`,
> `stack()` and three height functions. The wheel here is our own geometry.

### F3 — where the rider stands

There is no saddle. The rider **stands and straddles**, the way DUPLO figures ride things:

```
      seen from behind

        | |  <- F3 straddle wall, 3 mm thick,
      ( | | )      15 mm tall, rounded on top
     (O)| |(O) <- F3 one DUPLO stud per foot,
      |_____|      16 mm apart (one DUPLO pitch)
```

The two foot studs are exactly one DUPLO pitch apart, so a figure's feet clip straight
onto them, and the wall between fits in the 6.6 mm gap the studs leave. The wall is
**3 mm thick and 15 mm tall** — thin enough to pass between a figure's legs and tall
enough to reach its hips, which is what stops it rocking off the studs.

**What limits its height.** F5's column is raked back as it rises, so the taller the wall
gets the closer its rounded top comes to the column's back. At 15 mm the gap is 0.5 mm;
`echo` prints it every render. Raise `bar_x` or lower `rider_x` before raising the wall
further.

**Why the bike is 116 mm long.** A DUPLO stud is 9.4 mm wide on a 16 mm pitch, so its
inner edge sits only 3.3 mm from the centreline — inside the 12 mm rear tyre. The foot
studs therefore cannot pass over the tyre at any height below its top, which pins the
rider between the rear wheel and the steering column. There was not 9.4 mm of room there
at the original 104 mm wheelbase, so the wheelbase was stretched and the box and
handlebar moved forward to open the gap; going to 42 mm wheels stretched it again, since
a taller tyre pushes the rider further forward while the box has to stay clear of the
front wheel. It then came back *in* to 116 mm once the front wheel shrank to a third
below the rear: the box's sloped front face clears a 28 mm wheel 12 mm earlier than a
42 mm one, which is what lets the box sit over the wheel instead of behind it. The studs
clear the foot of the steering column by 3.4 mm, and an assert keeps them clear if you
move either.

### F4 — the rear rack

A rack over the back wheel carrying **two studs in line with the frame**, one DUPLO pitch
apart, so a 2x1 DUPLO piece sits on it:

```
      side view, rear of the bike

        [o]   [o]     <- F4 two studs, 16 mm apart
      |_____________|  <- F4 platform
       \           /
        \  /\     /    <- lightening window
         \/  \   /
          |___|       <- meets the F6 rear fork
           (OOO)         clear of the W1 tyre
```

A side plate in each cheek plane carries it: narrow where it meets the rear fork and
flaring outward going up. That is both what a real rack's stays look like and what keeps
every overhang well under 45 degrees, so the platform can reach out past the fork at each
end with no support. The plates sit clear of the tyre in Y and the platform bridges the
gap between them. They deliberately start above the axle boss, so the two merge into one
plate rather than meeting in a seam.

**The platform covers its stays.** Its underside is exactly as wide as the two stays
(2 x `fork_y1`) and it flares out to `rack_w` at the top, so a stay runs up into it with
no step and nothing sticking out past its edge. Printed flat that flare is a shallow
outward slope rather than an overhang; `rack_w <= 2 * (fork_y1 + rack_t)` keeps it under
45 degrees, and `rack_w >= 2 * fork_y1` keeps the stays covered. Both are asserted.

### T — the rain tent

The tent is a **mirror of the box**: vertical at the back so it stays clear of the
handlebar, leaning *in* toward the front by exactly as much as the box leans *out*, so
the two read as one shape.

```
      side view, +X toward the front wheel

       |\__________        <- T2 canopy leans in
       |           \
       |____________\      <- B2 collar / T1 skirt
       |             \
       |______________\    <- B1 shell leans out
```

Printed roof-down that lean becomes an overhang of `atan(box_flare_front / tent_h)` from
vertical — 41.5 degrees at the defaults — which is why `tent_h` has to stay large enough
to keep it under 45. `tent_mirror = 0` gives straight walls instead.

**The windows are sized in two pairs**, because the two pairs are limited by different
things. The front and back windows look across the tent's 45.8 mm width, so
`tent_window_fb_w` tops out around 33 mm. The side windows look along its 62.8 mm length,
so `tent_window_side_w` has far more room — 34 mm at the defaults, against 30 for the
front and back. Each pair has its own height as well (`tent_window_fb_h`,
`tent_window_side_h`); `tent_window_z` sets the centre height for all four.

Two cutting prisms still do all four windows: each runs clean through the tent, so it
cuts the wall at both ends. The side prism is *not* centred on the tent, though. The
front wall leans in, so a rectangle cut at a fixed X would run out of wall at its top
front corner long before its bottom one; the side windows are therefore centred on the
section at **their own top edge**, the narrowest part of the wall they have to fit
inside. An assert keeps 4 mm of wall beside every window and reports the maximum width
each pair can take, and `echo` prints both at render time.

The side windows carry a **cross of mullions**, like a house window, which splits each
one into four panes:

```
      T3 side window, left or right wall

       _____________
      |      |      |
      |______|______|   <- T4 mullion, tent_window_bar_t = 2.4 mm
      |      |      |
      |______|______|
```

It is one subtraction, not an addition: the bars are cut *out of the window cut* before
that cut is applied, so what survives is exactly the wall thickness, and the bars cannot
drift off the wall. They stop short of the front and back walls, which stay clear panes
— `tent_window_cross = false` clears the sides too.

Printed roof-down a window's lower edge becomes a bridge across its own width, so the
corners are rounded hard. The cross helps here as well: it halves the span, so each
bridge is about 14 mm rather than 28.

### F5 — the steering column and handlebar

Three separate members, not one fused web:

```
      seen from the rear, the tent drawn in dashes

      o===========================o   <- bar: one straight cylinder
      '--grip--' \         / '--grip--'
       :  :::::::  \       /  :::::::  :
       :  :: tent   \     /    tent ::  :   <- brace: two struts,
       :  ::::::::   \   /   :::::::::  :      two points on the bar
                      \ /
                       |                <- one point on the column
                       |                <- column: a plain cylinder
                      /_\               <- flared foot into the beam
```

- The **column** is a cylinder, raked back slightly, flaring at its foot where it meets
  the beam (`column_d`, `column_flare`). Printed upright, the layer lines run across it,
  so the flare is what keeps the base from snapping off.
- The **brace** is a triangle: one point on the top of the column, two on the bar
  (`bar_brace_d`, `bar_brace_h`). It stops the bar twisting without fusing it to the
  column. `bar_brace_h` is its height, so raising it narrows the triangle and stands its
  struts up — 24 mm gives struts at 56 degrees from horizontal and a 67 degree apex.
- The **bar** is one straight horizontal cylinder of `bar_d`, left bare for
  `bar_grip_len` at each end so a DUPLO figure can close its hands round it.

At 52 mm tip to tip the bar is wider than the rain tent (45.8 mm), so each grip stands
**1.4 mm clear of the tent** at its own height — about 4 mm of bar proud of it on each
side — and a figure's hands reach it with nothing in the way. `echo` prints that
clearance every render. The tent is what sets the floor on `bar_w`: below about 51 mm the
grips stop standing proud of it at all.

**The grips are the one place this model needs care when printing.** A straight
horizontal grip that is free for a hand *is* an unsupported cantilever of exactly that
length: 10 mm at the defaults, which the render echoes. The struts sit as far out as the
wanted grip length allows (±16 mm, rising at 56 degrees), so the overhang is as short as
a straight bar can make it, and the 32 mm between them is a bridge anchored at both ends,
which prints fine. If the grip tips droop, shorten `bar_grip_len` — that moves the struts
outward one-for-one. There is no way to have both a straight horizontal grip and no
overhang; an upswept grip would print clean, at the cost of not being straight.

**`bar_d = 5.4` mm is a corrected estimate.** LEGO publishes no DUPLO bar diameter. It
started at 6.4 mm — System's 3.18 mm bar at DUPLO's nominal 2x scale — and a figure could
not close its hands on that, so it is now 1 mm under the scaled figure. Still an estimate,
and still the first thing to adjust if the figure will not hold on.

### Key dimensions (defaults)

| | | |
|---|---|---|
| **F1** | Beam | 22.6 mm wide — exactly the fork, so the cheeks are its own edges |
| | Assembled envelope | 151.1 x 52 x 69.2 mm (the handlebar is the widest part) |
| | Wheelbase | 116 mm |
| **W** | Rear wheel | 42 mm diameter, 12 mm tread, 6 lightening holes |
| **W** | Front wheel | 28.1 mm diameter — two thirds of the rear — same 12 mm tread, solid web |
| **W4** | Bearing seat | 8 mm bore, 10 mm straight band, in a 13 mm hub boss |
| **W6** | Dish | 1.5 mm deep in each face, over a 9 mm web |
| **W5** | Tread pattern | `trunc_diamonds`, 5 mm blocks, 0.7 mm deep, cut inward |
| **F6** | Fork | cheeks at +/-6.3 to +/-11.3 mm, 5 mm thick each, flush with the 22.6 mm beam |
| **F7** | Axle | M3 x 20 screw + M3 nut per wheel, clamping 22.6 mm; nut sunk flush, head 2.6 mm |
| **F6** | Fork root | 99 mm2 minimum section between axle and beam, 2 mm corner fillet |
| **F3** | Rider foot studs | 16 mm apart, top at z = 22 mm, 3.4 mm clear of the column |
| **F3** | Straddle wall | 3 mm thick, 15 mm tall, top 0.5 mm clear of the column |
| **F4** | Rear rack | two studs 16 mm apart, 26 mm platform covering its 23.8 mm stays |
| **F5** | Handlebar | 5.4 mm straight bar, 52 mm tip to tip, 10 mm bare grip each end |
| **B** | Cargo box | 58.8 x 41.8 mm at the rim, 35.8 mm square at the floor |
| **B4** | Side badge | "Celeste" at 6 mm, about 35.8 x 12.4 mm, 0.8 mm proud, on 42.4 mm of flat wall |
| **T** | Headroom under the tent | 44 mm above the box floor |
| **T3** | Tent windows | 30 x 18 mm front and back, 34 x 18 mm each side with a 2.4 mm cross |
| **T5** | Roof badge | "Celeste" at 5 mm, about 30.9 x 11.4 mm, 0.8 mm deep, on a 39.8 mm square roof |
| | Print plate | 215.7 x 105.8 x 50.7 mm, all five pieces at once |
| | Solid volume | F 44.4, B 15.3, T 10.0, W 10.9 rear and 5.8 front cm3 |
| | Mass (upper bound, solid x 1.27) | ~110 g for all 5 pieces; far less at 15% infill |

## B4 + T5 — the badge

The bike carries a name. `badge_text` defaults to **"Celeste"** and appears in three
places: raised on **both sides of the cargo box**, and sunk into the **top of the rain
tent**.

It is drawn the way a wordmark is — the letters, and a rounded outline standing off them
at a constant gap all the way round:

```
        .-~~~~~~~~~~~~~~~~~~~~~~~~-.      <- badge_frame_t, the outline itself
       |  .-~~~~~~~~~~~~~~~~~~~~-.  |
       | |                        | |     <- badge_gap, letters to outline
       | |     C e l e s t e      | |
       | |                        | |
       |  `-~~~~~~~~~~~~~~~~~~~~-'  |
        `-~~~~~~~~~~~~~~~~~~~~~~~~-'
```

There is no font metric anywhere in this. The outline is just the word offset twice and
one subtracted from the other:

```openscad
difference() {
    offset(r = badge_gap + badge_frame_t) badge_glyphs(size);
    offset(r = badge_gap)                 badge_glyphs(size);
}
```

which works for any string in any font. **`badge_gap` is the knob that matters.** Open it
far enough that neighbouring letters' offsets touch and the outline stops tracing each
letter individually and closes into one smooth shape around the whole word — which is the
look this is after. Keep it tight and you get an outline per letter, and, in a letter with
a nearly-closed counter like the bowl of a "C", a stray crumb where the outer offset
bridges the opening and the inner one does not. The default `badge_gap = 2` at
`badge_size = 6` is set past that point for "Celeste" in Liberation Sans Bold; a much
larger `badge_size` wants a larger gap with it.

**The two faces take it in opposite relief, and that is not a style choice.**

- **B4**, on the box, stands **0.8 mm proud**. Those walls lean out by only
  `atan(box_flare_y / box_flare_h)` — 6.7 degrees — so on the plate they are all but
  vertical and the relief is a short ledge the slicer bridges without noticing. The badge
  is rooted 0.4 mm back into a 2 mm wall so it welds to it rather than merely touching.
- **T5**, on the tent, is **sunk 0.8 mm** instead. The tent prints *roof-down*. A raised
  roof badge would be the only thing touching the bed, and the entire roof would start
  0.8 mm up in mid-air above it. Sunk, the roof lies flat on the bed and the lettering is
  a pocket the print bridges over in its first few layers.

**The one soft spot is the fit check.** OpenSCAD cannot measure text, so the asserts that
keep the badge on its face work from `badge_em`, an average glyph width as a fraction of
`badge_size`. 0.7 is right for Liberation Sans Bold; a condensed face wants less and a
wide one more. Every render echoes the estimate next to the room available:

```
ECHO: "B4 badge "Celeste" is about 35.8 x 12.4 mm on 42.4 mm of flat box side ..."
ECHO: "T5 badge is about 30.9 x 11.4 mm on a 39.8 x 39.8 mm roof ..."
```

The tent roof is the tighter of the two, which is why `badge_roof_size` is its own
parameter and defaults smaller than `badge_size`. Set `badge_text = ""` and all three
faces go plain.

## Why

Bakfietsen are how half of the Netherlands moves its children around, including ours.
This is so our daughter can play with the thing she actually rides in. It is an
*inspiration*, not a copy of any particular bike.

Constraints that drove the design:

- **Must be real DUPLO**, not DUPLO-ish: it has to click onto and accept genuine bricks.
- **The wheels have to survive being played with.** The first test print's snap-in wheels
  were not strong enough, which is why the mount is now a steel screw through a steel
  bearing. That buys strength at a real cost — see
  [who this is for](#who-this-is-for--read-this-before-giving-it-to-a-toddler) below.
- **No supports, anywhere — with one knowing exception.** Every piece is modelled in its
  print orientation and the default `part = "plate"` exports all five already laid out on
  the bed. The only overhang left is each handlebar grip, 10 mm of straight horizontal
  bar that has to be bare for a hand to hold (see [F5](#f5--the-steering-column-and-handlebar)).
- **A two-wheeler falls over.** Hence the wide tread and the kickstand stub (see below).

### Who this is for — read this before giving it to a toddler

**This version is not an under-3 toy.** It has steel hardware in it: two M3 screws, two
nuts and two ball bearings, plus a 28 mm front wheel. Each of those fits inside the
31.7 mm small-parts test cylinder, so if one comes loose it is a choking hazard.

- `wheel_d >= 32` is still asserted, so the **rear** wheel cannot pass that cylinder.
- Nothing is asserted about the front wheel, the bearings or the hardware, because there
  is nothing to assert: they are small by design.
- The screw and nut clamp metal to metal, so they do not work loose the way a printed snap
  fit wears out — but check them, and use a thread-locker or a nyloc nut if this is going
  to live in a toy box.

Treat it as a 3+ model, or supervise it. The all-plastic captive-wheel version is in the
git history if you want one with no loose metal in it; it was just not strong enough to
keep rolling.

## W4 + F7 — the wheel mount

Each wheel runs on **one 693ZZ ball bearing** (3 x 8 x 4 mm) pressed into W4, and the
**M3 screw through it is the axle**:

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
- **F7 carries a stepped collar** on each cheek. Its tip is a 4.6 mm ring that lands on
  the bearing's **inner race and nothing else** — not the shield, not the outer race,
  which turns with the wheel. Behind that ring the pilot traces W4's own profile a
  constant 0.3 mm off it, straight where the seat is straight and 45 degrees out with its
  lead-in cone.
- Tightening the screw clamps *inner race — collar — cheek* on both sides. The inner race
  is the only spacer in the stack, so the clamped stack is 22.6 mm and a bare screw-and-nut
  would need 25 mm of thread to reach across it.

**Sinking both ends is what gets that down to an M3 x 20** — and it is also what keeps the
hardware out of the way. The nut goes into a hex pocket in the left cheek until it is
**flush**, and whatever length the screw is still short by is counterbored under the head
on the right:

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

None of that is chosen: `recess_total` is simply what the chosen screw is short by, the nut
takes as much of it as its own thickness allows, and the head counterbore takes the rest.
Because the head's seat moves inboard by exactly the shortfall, **the thread ends flush
with the cheek's outer face** — nothing sharp stands proud of the fork. The only metal
outside the frame is 0.4 mm of the head's dome. An assert names the shortest screw the fork
can take (20 mm) and the render echoes every one of these numbers.

The pocket also stops the nut spinning, so the whole axle goes together with a hex key and
no second spanner.

**Why a cone behind the collar.** One 4 mm bearing cannot stop a 42 mm wheel rocking on
its own. A cone inside a cone can, and unlike a close sliding fit it self-centres and does
not rub: at rest there is 0.3 mm of clearance per side and the wheel has to tilt before
anything touches. Rendering the frame against both wheels and against both bearings' outer
races returns an empty intersection, so collar-on-inner-race really is the only contact.

The hole and the pocket are both sized by **BOSL2's `screws.scad`** from one spec string
derived from `bearing_id`, rather than by hand-written diameters, so the ISO clearance
tables decide the fit. `show_hardware = true` with `part = "assembled"` draws the real
screw, nut and bearing in place.

**Both forks are legs, not slabs**: a low run along the beam, a haunch climbing to the
arch over the axle, and a foot wide enough to carry the axle boss. The front leg is the
lower of the two — a third smaller wheel puts its axle barely above the beam's top
surface, so the arch over it is a hump off the end of the beam rather than a climb.
Keeping it low is also what lets the cargo box lean out over the front wheel.

### F1 + F6 — the fork root

Everything the wheels do to this bike arrives at the frame through the short stretch of
fork leg between the axle and the end of the beam, so that is the piece that decides
whether it survives a toddler. Measured as cross-sectional area along the bike, the first
version collapsed there:

| x, mm (from the rear axle) | 16 | 17 | 18 | 20 | 22 |
|---|---|---|---|---|---|
| area, first version | 65.6 | 35.7 | **35.7** | 51.5 | 76.8 |
| area, now | 143.2 | 104.1 | **99.1** | 109.0 | 136.6 |

Two 4 x 9.6 mm fins is 76.8 mm² of material, and the lightening window was eating **half
of that** at the worst section — then the beam started and the area jumped 4.4x in one
step. Three things fix it:

- **The cheeks are flush with the beam.** `beam_w` is 22.6 mm against cheeks that span
  exactly 22.6 mm, so the fork legs are the beam's own outer edges rather than fins
  standing proud of a narrower beam. It is asserted in **both** directions now: a beam
  narrower than the fork leaves the cheeks standing on it, and a beam wider than the fork
  stands on the cheeks. Either way the assert names the width to use, and the F6 echo
  prints the two side by side every render.
- **Each leg leaves the beam as a deep haunch.** Its top edge climbs in one straight line
  from the beam's top surface to the arch over the axle, instead of running flat and then
  jumping. Nothing sits outboard of the tyre, so that depth is free — it costs 2.7 cm³ of
  filament across the whole frame. The section is 200 mm² at the arch against 96 mm² where
  it meets the beam.
- **The window moved up out of the way** and shrank, so it sits in the haunch rather than
  across the full-depth band at beam height. `fork_window = false` still fills both in.

The cheeks are thicker too: `cheek_t` went from 4 to 5 mm, with `beam_w` following to
stay flush — 24 mm while the wheel hub still rubbed the cheek, and 22.6 mm now the hub
runs on a bearing instead and the cheeks sit 0.6 mm further in per side. The worst section is now **99.1 mm²** at both ends, **2.8x** the old
35.7 mm²; because the material also moved to the extremes of a deeper section, bending
strength at that station is better again by more than that. Both ends of the beam now
stop the same distance from their tyre, so the two fork roots are equally strong — the
front one used to be 1 mm shorter.

Finally, the corner where the beam's end face meets the inside of a cheek is a square
reentrant notch sitting directly in the load path, which is exactly where a crack starts.
It gets a 2 mm fillet (`fork_fillet`), asserted not to reach off the end of the beam into
the tyre.

Both cheeks carry the same F7 pad: a boss thick enough to take the screw hole and the
collar that reaches in to the bearing, plus — on the left cheek — a hex pocket for the nut
and, on the right, a counterbore for the head.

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

### W5 — the tread

The tyre is not a smooth cylinder: `wheel_texture` cuts a tread pattern into it, straight
out of BOSL2's texture library rather than modelled by hand. `"trunc_diamonds"` is the
default and reads as a knobbly block tread; `"ribs"` gives straight grooves, `"none"`
leaves it plain, and the Customizer lists the rest.

Two things make it safe to turn on by default:

- **`tex_inset = true`**, so the pattern is cut *inward* from the nominal surface. The
  blocks' tops sit at exactly `wheel_d / 2` and the grooves go in from there, which means
  `wheel_d = 42` is still the true outside diameter and the 32 mm small-parts assert still
  measures the right thing.
- **The depth is asserted** against the tread ring: `tread_tex_depth` may not cut the ring
  below 1 mm at the bottom of a groove (3.6 - 0.7 = 2.9 mm at the defaults).

A textured cylinder is faceted by the texture's own sampling and ignores `$fn` entirely,
so the tread comes out as about 26 blocks around the wheel — a 0.15 mm sagitta, well under
one layer, so it still rolls. The bore is cut as a separate `cyl()` and keeps the full
`$fn`.

### W6 — the dished faces

W2 sits **centred** in the tread rather than at one end, which is what makes the wheel
symmetric for the bearing — and what is left either side of it is a dish:

```
      wheel section, axis vertical

      |<-- W1 tread: full 12 mm wide, textured
      ||
     _||___________________
    |  |                   |____
    |  |  W6 dished 1.5 mm      |   <- 45-degree walls
    |  |     each face     ____|
    |__|___________________|
       ^ W3 hub boss: full width, holds W4

```

`web_t` sets it: the web is 9 mm of the 12 mm tread, so each face is dished
`(wheel_w - web_t) / 2` = 1.5 mm between the tread ring and the hub boss. `web_t =
wheel_w` closes both dishes and goes back to a flat disc.

The dish is the **one place in the model that asks the slicer to bridge**: on the
bed-facing side its floor is a ceiling 1.5 mm up. W2's rim chamfer is 45 degrees rather
than square, so that bridge starts off a slope instead of a step, and the lightening holes
break what is left into one short span per spoke — about 7.9 mm, anchored on the tread
ring at one end and the hub boss at the other. On the front wheel there is no room for
holes, so the dish is a plain annular groove.


## How it goes together

Per wheel: **1 bearing, 1 M3 x 20 screw, 1 M3 nut.** No spanner needed — the nut cannot
turn in its pocket.

1. **Press the bearing into W4.** It goes in from either face — the wheel is symmetric —
   and the lead-in cone guides it straight. Push it until it is centred, **4 mm below the
   face**; a vice or a clamp with flat jaws is the easy way, pressing on the *outer* race
   only. It should be a firm push fit, not a hammer fit. `echo` prints that depth every
   render, because the tread width and the bearing width set it. Getting it within about
   0.3 mm matters: further off and the wheel ends up against one fork cheek once the screw
   is tight.
2. **Drop the nut into the hex pocket** on the outside of the left fork cheek. It sits
   flush and cannot turn.
3. **Hold the wheel between the fork cheeks** and push the screw through from the right.
   It passes cheek, collar, bearing, collar, cheek, and picks up the nut.
4. **Tighten until it stops.** The collars bottom out on the bearing's inner race and the
   wheel is then free to spin. If it binds, the screw is pulling the cheeks onto the
   wheel's faces rather than onto the race — check the bearing is centred in its seat.
5. Press the cargo box down onto the 2x2 deck studs.
6. Drop the rain tent over the box collar. The taper self-centres it.

### F8 — the kickstand, and standing up without one

**`kickstand = false` is the default.** The silhouette is cleaner without it, and the
wheels were enlarged to 42 mm diameter on a 12 mm tread to compensate.

Be clear about what that buys, though: **wheel diameter does nothing for tipping over.**
A two-wheeler falls sideways regardless of how big its wheels are, and the loaded cargo
box puts the centre of gravity well above both axles. What actually resists a nudge is
tread width, which is why `wheel_w` went from 9 mm to 12 mm along with the diameter — and
why it stayed at 12 when the wheels went over to bearings, even though that is what makes
the clamped stack 22.6 mm and leaves M3 x 20 as the shortest screw the fork can take. On a
flat floor the bike will stand; knocked, it will still go over.

If you want it to park reliably, set `kickstand = true` and it comes back. Its foot is
**coplanar with the underside of the frame**, not reaching the ground — deliberate, so
the frame stays printable as one flat-bottomed piece with no supports. The bike then
parks leaning about 16 degrees onto the stand, which is what a real kickstand does
anyway.

## Parameters

All of them live in `lego-duplo-bakfiets.scad`, grouped into Customizer sections. None
live in the part files, because OpenSCAD's Customizer only reads the root file.

| Parameter | Default | What it does |
|---|---|---|
| **Part** | | |
| `part` | `"plate"` | Which piece to render. "plate" lays every piece out flat in print orientation; "assembled" is the show-off view. |
| `show_hardware` | `true` | Draw the bearings, screws and nuts in the "assembled" view. They are never printed. |
| **Quality** | | |
| `fn_preview` | `48` | Facets for curved surfaces in preview (higher = smoother, slower) |
| `fn_render` | `128` | Facets for curved surfaces in the final render/export |
| `badge_fn` | `32` | Facets per curve in the lettering. The outline around the word is the same word offset twice, so this is what the badge costs; the letters are small and 32 is already smooth. |
| **Bike** | | |
| `wheelbase` | `116` | Distance from rear axle to front axle, mm |
| `ground_clearance` | `4` | Gap between the underside of the frame and the ground, mm |
| `beam_w` | `22.6` | Width of the main frame beam (Y), mm. It should be exactly as wide as the fork cheeks (2 x fork_y1 = 22.6 mm at the defaults), so the cheeks are the beam's own outer edges: narrower and they stand proud of it as fins, wider and the beam stands proud of them. Both are asserted, and the F6 echo prints the two widths side by side. |
| `deck_x` | `70` | X position of the centre of the 2x2 cargo-box mounting deck, mm |
| `bar_x` | `43` | X position of the handlebar, mm |
| `bar_z` | `52` | Height of the handlebar above the ground, mm |
| `bar_w` | `52` | Total handlebar width, mm, tip to tip. The floor on this is the rain tent: below about 51 mm the grips stop standing proud of it. The render echoes the clearance. |
| `bar_d` | `5.4` | Diameter of the handlebar itself, mm. This is what a DUPLO figure's hands close around, so it is the first thing to change if the figure will not hold on. LEGO does not publish a DUPLO bar diameter: 6.4 mm was System's 3.18 mm bar at DUPLO's 2x scale, but a figure could not close its hands on that, so this is 1 mm under it. |
| `bar_grip_len` | `10` | Length of bare bar left at each end for a hand to grip, mm. The bar is straight and horizontal, so this is also how far each end reaches past the strut holding it up: printed flat that length is an unsupported overhang, which the render echoes. |
| `bar_brace_h` | `24` | Height of the handlebar above the top of the steering column, mm. This is the height of the brace triangle: raising it narrows the triangle and stands its struts up. |
| `bar_brace_d` | `5` | Diameter of the two struts bracing the bar back to the column, mm |
| `column_d` | `9` | Diameter of the steering column, mm |
| `column_flare` | `1.3` | How much wider the foot of the steering column is than the column itself |
| **Rider** | | |
| `rider_x` | `32` | X position of the rider's two foot studs, mm |
| `rider_z` | `22` | Height of the rider's footrest platform above the ground, mm |
| `rider_len` | `16` | Length of the footrest platform (X), mm |
| `rider_w` | `34` | Width of the footrest platform (Y), mm |
| `rider_wall_t` | `3` | Thickness of the wall the DUPLO figure straddles, mm |
| `rider_wall_h` | `15` | Height of that wall above the footrests, mm. Tall enough to reach a figure's hips is what stops it rocking off the studs; the render echoes how close the top comes to F5. |
| **Rear rack** | | |
| `rear_rack` | `true` | Add a rack over the back wheel with two studs, for luggage or a passenger |
| `rack_x` | `0` | X position of the centre of the rack, mm |
| `rack_z` | `48` | Height of the rack's top surface above the ground, mm |
| `rack_len` | `32` | Length of the rack (X), mm |
| `rack_w` | `26` | Width of the rack (Y), mm, at the top surface. Must be at least as wide as the two stays carrying it (2 x fork_y1 = 23.8 mm at the defaults) so the platform covers them instead of letting them stick out past its edges. |
| `rack_t` | `3` | Thickness of the rack platform, mm |
| `rack_base_inset` | `9` | How far in from each end of the rack its side plates meet the fork, mm |
| **Wheels** | | |
| `wheel_d` | `42` | Rear wheel outside diameter, mm. Keep >= 32 so the rear wheel cannot pass the 31.7 mm small-parts test cylinder. |
| `front_wheel_ratio` | `0.67` | Front wheel diameter as a fraction of the rear one: 0.67 is a third smaller, the Long John look — small enough to tuck under the cargo box, big enough to still read as a wheel. |
| `wheel_w` | `12` | Wheel tread width, mm |
| `tread_t` | `3.6` | Radial thickness of the tread ring, mm |
| `hub_d` | `13` | Diameter of the hub boss, mm. It holds the bearing, so it has to be the bearing's outside diameter plus enough wall to take a press fit. |
| `web_t` | `9` | Thickness of the wheel web, mm. The web sits CENTRED in the tread, so each face of the wheel is dished by (wheel_w - web_t) / 2 between the tread ring and the hub boss. |
| `spoke_holes` | `6` | Number of lightening holes in the web. A wheel with no room for them comes out solid. |
| `spoke_hole_d` | `7` | Diameter of each lightening hole, mm |
| `spoke_web_min` | `1.6` | Material left between neighbouring lightening holes, and between them and the rim, mm |
| `wheel_texture` | `"trunc_diamonds"` | Tread pattern moulded into the tyre. "none" leaves it a smooth cylinder. |
| `tread_tex_size` | `5` | Target size of one tread block, mm. BOSL2 stretches it a little to fit a whole number of them around the wheel, so the pattern closes instead of leaving a seam. |
| `tread_tex_depth` | `0.7` | How deep the tread pattern cuts into the tyre, mm. It is cut inward from the nominal surface, so wheel_d stays the true outside diameter and the toy-safety check still holds. |
| **Fork and axle** | | |
| `bearing_od` | `8` | Bearing outside diameter, mm. A 693ZZ is 8. |
| `bearing_id` | `3` | Bearing bore, mm. A 693ZZ is 3, which is also the screw: M3. |
| `bearing_t` | `4` | Bearing width, mm. A 693ZZ is 4. |
| `bearing_race_d` | `4.8` | Outside diameter of the bearing's inner race, mm. About 4.8 on a 693ZZ. F7's thrust collar is kept inside this, so it can only ever touch the inner race. |
| `bearing_fit` | `0` | Allowance on the bearing seat in the wheel, mm. Negative is interference. Printed holes come out a little undersize on their own, so 0 is already a press fit. |
| `bore_lead_in` | `1` | Depth of the conical lead-in at each end of the bearing seat, mm |
| `screw_len` | `20` | Length of the axle screw, mm. How far the nut and the head sink into the cheeks follows from it: the nut goes in first until it is flush, then the head is counterbored for whatever is still missing. 20 mm is the shortest this fork takes; the render echoes it. |
| `screw_fit` | `"close"` | Clearance fit for the screw through the fork cheeks |
| `nut_trap` | `true` | Sink the nut into a hex pocket in the outside of the left fork cheek, so it sits inside the fork rather than standing on it — and so it cannot spin while the screw is tightened. |
| `nut_fit` | `0.2` | Extra width for the hex nut pocket, mm, on top of the nut's across-flats size |
| `head_fit` | `0.4` | Extra diameter for the counterbore under the screw head, mm |
| `collar_h` | `0.8` | How far F7's thrust collar stands proud of the pilot behind it, mm. This ring is the only part of the fork that touches the bearing. |
| `pilot_gap` | `0.6` | Clearance between the bearing seat and the pilot that traces its profile, mm on diameter |
| `axle_boss_wall` | `3.6` | Material left around the screw hole in each fork cheek, mm |
| `fork_window` | `true` | Cut a lightening window in each fork leg |
| `cheek_t` | `5` | Thickness of each fork cheek, mm. The cheeks carry the whole wheel load into the beam, so this is the main strength knob; raise beam_w and rack_w to match. |
| `fork_fillet` | `2` | Radius of the fillet in the corner where the beam's end meets the inside of a fork cheek, mm. That corner is the most loaded notch on the frame. 0 leaves it square. |
| `fork_gap` | `0.3` | Gap between a wheel's face and the fork cheek beside it, mm |
| **Cargo box** | | |
| `box_h` | `20` | Height of the box walls above the floor plate, mm |
| `box_wall` | `2` | Box wall thickness, mm |
| `box_flare_front` | `23` | How far the box leans out toward the front wheel, bottom to rim, mm. The back wall stays vertical so the box can tuck right up against the handlebar. |
| `box_flare_y` | `3` | How far the box flares outward left and right, bottom to rim, mm |
| `box_collar_h` | `4` | Height of the straight collar at the top of the box the tent grips, mm |
| `box_round` | `3` | Corner rounding radius of the box, mm |
| **Rain tent** | | |
| `tent_h` | `26` | Height of the tent above the box rim, mm |
| `tent_wall` | `2` | Tent wall thickness, mm |
| `tent_skirt_h` | `4` | How far the tent skirt reaches down over the box collar, mm. Must not exceed box_collar_h. |
| `tent_grip` | `0.25` | Interference per side between the tent skirt and the box collar, mm. Lower = looser. |
| `tent_mirror` | `1` | How much of the box's lean the tent mirrors. 1 makes it an exact mirror: vertical at the back, leaning in toward the front by as much as the box leans out. |
| `tent_window_fb_w` | `30` | Width of the windows in the front and back walls, mm. 0 leaves both solid. The limit here is the tent's width, which is why these are narrower than the side windows. |
| `tent_window_fb_h` | `18` | Height of the front and back windows, mm |
| `tent_window_side_w` | `34` | Width of the windows in the left and right walls, mm. 0 leaves both solid. These look along the length of the tent, so there is far more room for them. |
| `tent_window_side_h` | `18` | Height of the side windows, mm |
| `tent_window_z` | `12` | Height of every window's centre above the box rim, mm |
| `tent_window_cross` | `true` | Put a cross of mullions in the middle of each side window, like a house window |
| `tent_window_bar_t` | `2.4` | Thickness of those mullion bars, mm |
| **Kickstand** | | |
| `kickstand` | `false` | Add a kickstand stub so the bike parks leaning instead of falling flat |
| `kickstand_y` | `14` | How far the kickstand foot reaches out to the left, mm |
| `kickstand_t` | `4` | Thickness of the kickstand stub, mm |
| `kickstand_x` | `30` | X position of the kickstand, mm |
| **Lettering** | | |
| `badge_text` | `"Celeste"` | The word moulded onto both sides of the cargo box and sunk into the tent roof. An empty string leaves all three faces plain. |
| `badge_font` | `"Liberation Sans:style=Bold"` | Font for that word, as "family:style=...". Liberation Sans ships with OpenSCAD itself, so it is the one family that resolves on any machine; anything else must be installed. |
| `badge_size` | `6` | Size of the lettering on the cargo box, mm. This is the font's em, so the capitals come out at roughly 0.7 of it and the whole badge is badge_size + 2 x (gap + outline) tall. |
| `badge_roof_size` | `5` | Size of the lettering sunk into the tent roof, mm. The roof is the smaller of the two faces, so this is normally the smaller number. |
| `badge_gap` | `2` | Gap between the letters and the outline around them, mm. Open it far enough and the outline stops tracing each letter and closes into one rounded shape around the whole word; too tight and it can leave a crumb inside a closed letter like "C". |
| `badge_frame_t` | `1.2` | Thickness of that outline, mm |
| `badge_depth` | `0.8` | How far the cargo-box lettering stands proud of the wall, and how deep the tent-roof lettering is sunk into the roof, mm |
| `badge_z` | `14` | Height of the lettering's centre above the bottom of the cargo box, mm |
| `badge_em` | `0.7` | Average glyph width as a fraction of badge_size. OpenSCAD cannot measure text, so this is the only way the model can check the word fits its face. Liberation Sans Bold is about 0.7; a condensed font wants less, a wide one more. |
| **Fit** | | |
| `stud_rescale` | `1` | Resize the DUPLO studs only, to tune clutch power for your printer. 1.03 = 3% wider. |
| `wall_splines_rescale` | `1` | Resize the length of the socket wall splines. The LEGO.scad author notes 0.3 for Bambu + PETG. |
| **Printing** | | |
| `bottom_chamfer` | `0.6` | Chamfer on bed-facing edges (helps against elephant foot), mm |
| `plate_gap` | `8` | Gap between pieces in the "plate" layout, mm |

## Printing

Printer and filament defaults: see [docs/print-setup.md](../../docs/print-setup.md).

- Slicer profile: `0.20mm Balanced Strength @BBL H2D`
- Material: SUNLU PETG High Speed Matte
- Layer height / nozzle: 0.20 mm / 0.4 mm
- Infill / walls: 15% gyroid, 3 walls (the fork cheeks carry the load). Give the
  **wheels 4 walls or more** — the hub boss around the bearing is 2.5 mm thick and has
  to hold a press fit.
- Supports: **none** — every piece is modelled bottom-flat in print orientation. Two
  things need the slicer rather than supports: the handlebar grips are 10 mm of horizontal
  bar each and print with some droop at the tips (`bar_grip_len` shortens them), and each
  wheel's bed-facing W6 dish is a 1.5 mm-high ceiling that bridges in short spans. Make
  sure bridging is on.
- Print plate (`part = "plate"`, the default): 215.7 x 105.8 x 50.7 mm, all five pieces
- Orientation: as exported. Frame stands upright on its beam; box sits floor-down; tent
  prints **roof-down**, opening up; wheels lie flat, either face down.

Print the pieces in different colours — the `plate` layout keeps them separate, or export
each one on its own with `-D 'part="..."'`.

## Hardware (BOM)

| Qty | Item | Notes |
|-----|------|-------|
| 2 | **693ZZ** ball bearing, 3 x 8 x 4 mm | One per wheel, pressed into **W4**. Any 3 x 8 x 4 shielded bearing works; `bearing_od` / `bearing_id` / `bearing_t` if yours differs. |
| 2 | **M3 x 20** machine screw | **Socket cap head** — the counterbore is cut for one (5.5 mm head). 20 mm is the shortest this fork takes: it clamps 22.6 mm and the recesses make up the difference. `echo` prints the numbers and an assert names the minimum if you change the tread width or `cheek_t`. |
| 2 | **M3 hex nut** | 5.5 mm across flats, 2.4 mm thick. Sits flush in a hex pocket in the left cheek, where it cannot spin. |

Nothing else: the box and the tent still just click and push on.

## Tuning the fit

Clutch power and snap force are the things a render cannot tell you. After the first test
print:

| Symptom | Fix |
|---------|-----|
| Box is loose on the deck | Raise `stud_rescale` in 0.01 steps (1.02–1.04 is typical) |
| Box is too tight / will not seat | Lower `stud_rescale`, or lower `wall_splines_rescale` |
| Sockets bind on real DUPLO | `wall_splines_rescale = 0.3` — the LEGO.scad author notes this value for Bambu + PETG |
| Tent falls off the box | Raise `tent_grip` |
| Tent will not go on | Lower `tent_grip` |
| Bearing will not press into W4 | Raise `bearing_fit` in 0.02 steps, or run an 8 mm drill through the seat by hand |
| Bearing is loose in W4 | Lower `bearing_fit` toward -0.1; a drop of retaining compound also works |
| Wheel binds when the screw is tight | The bearing is not centred in its seat — press it to 4 mm below the face. Failing that, raise `fork_gap` |
| Wheel sits against one fork cheek | Same cause, other direction: press the bearing the other way |
| Wheel rocks on its axle | Lower `pilot_gap`; check the collar lands on the inner race, not the shield |
| Wheel spins but feels gritty | The collar is touching the bearing's shield: lower `bearing_race_d` |
| Hub boss split on the press | Raise `hub_d`, print the wheels with more walls, or raise `bearing_fit` |
| Screw bottoms out before it is tight | Use the next length up; the assert names the minimum |
| Nut spins in its pocket | Lower `nut_fit` |
| Nut will not go into its pocket | Raise `nut_fit` |
| Screw head will not sit in its counterbore | Raise `head_fit`; it is cut for a 5.5 mm socket cap head |
| Head stands too proud for your liking | A countersunk M3 x 20 sits flush, but the model cuts a flat-bottomed counterbore, not a cone |
| W6 dish floor sags on the first layer over it | Raise `web_t` to shallow the dish, or turn bridging up |
| Wheel wobbles side to side | Lower `fork_gap` |
| Box fouls the handlebar | Raise `deck_x`, or lower `bar_x` |
| Box front does not clear the wheel | Lower `box_flare_front`, or raise `wheelbase` |
| Figure will not straddle the wall | Lower `rider_wall_t`, or `rider_wall_h` |
| Figure's hands will not close on the bar | Lower `bar_d`; 5.4 mm is already 1 mm under the scaled-up System figure |
| Tent window edges sag | Narrow that pair (`tent_window_side_w` / `tent_window_fb_w`), or keep `tent_window_cross = true` — the cross halves the bridge |
| Side windows too small | Raise `tent_window_side_w`; the assert message names the maximum, and `echo` prints it every render |
| Mullion cross looks heavy | Lower `tent_window_bar_t`, or `tent_window_cross = false` |
| Bike tips over too easily | `kickstand = true`, or raise `wheel_w` — diameter will not help |
| Rider fouls the steering column | Raise `bar_x`/`deck_x`/`wheelbase`, or lower `rider_x` |
| Figure's feet will not reach the studs | Adjust `rider_z`; the stud spacing is fixed to the DUPLO pitch |

| A fork leg cracked where it meets the beam | `fork_window = false`, raise `cheek_t` (and `beam_w`, `rack_w` with it), or raise `fork_fillet` |
| Figure cannot hold the handlebar | Adjust `bar_d` first, then `bar_grip_len`; `bar_w` moves the grips in or out |
| Handlebar grips droop when printed | Shorten `bar_grip_len` — it moves the struts outward one-for-one |
| Steering column snapped at its base | Raise `column_flare`, or `column_d` |
| Badge does not fit its face (assert) | Lower `badge_size` / `badge_roof_size`, shorten `badge_text`, or correct `badge_em` for your font |
| Badge fits but the assert says it does not | `badge_em` is too high for your font — it is only an estimate, lower it |
| Outline traces each letter instead of the whole word | Raise `badge_gap` |
| A crumb of outline sits inside a letter like "C" | Raise `badge_gap` past the point where the outer offset closes that counter |
| Lettering too faint to read | Raise `badge_depth`; on the roof it may not exceed `tent_wall - 0.4` |
| Tread looks too coarse / too fine | Lower / raise `tread_tex_size`; `wheel_texture` switches the pattern or turns it off |

## Export

```sh
M=projects/lego-duplo-bakfiets/lego-duplo-bakfiets.scad

# all five pieces, laid out on the bed  ->  exports/lego-duplo-bakfiets.3mf
./scripts/export.sh $M

# one part at a time; the part name lands in the filename. The two wheels differ,
# so there are two wheel values rather than one
./scripts/export.sh $M 3mf -D 'part="frame"'   # F -> exports/lego-duplo-bakfiets-frame.3mf
./scripts/export.sh $M 3mf -D 'part="box"'     # B -> exports/lego-duplo-bakfiets-box.3mf
./scripts/export.sh $M 3mf -D 'part="tent"'    # T -> exports/lego-duplo-bakfiets-tent.3mf
./scripts/export.sh $M 3mf -D 'part="wheel_rear"'  # W -> …-wheel_rear.3mf
./scripts/export.sh $M 3mf -D 'part="wheel_front"' # W -> …-wheel_front.3mf
```

Set `part = "assembled"` in the OpenSCAD GUI to see the whole bike.

Always export from `lego-duplo-bakfiets.scad`. A `parts/*.scad` file renders nothing on
its own — see [Model layout](#model-layout).

### MakerWorld version

**None.** This model needs [LEGO.scad](../../libs/README.md), which MakerWorld's
Parametric Model Maker does not bundle, so `scripts/makerworld.py` refuses it and there is
no `makerworld.json` here. See [docs/makerworld-parametric.md](../../docs/makerworld-parametric.md).

## Status

- [x] Design
- [x] Test print — v1, snap-in wheels
- [ ] Test print — v2, bearing wheels
- [ ] Final

What v1 taught us, and what changed:

- **The snap-in wheel mount was not strong enough.** The peg's petals had to flex past a
  barb once and then hold forever, and the dropout neck had to yield exactly once. Both
  are gone: the wheel is now bolted through a ball bearing (W4 + F7).

Open questions for the v2 test print:

- Whether `bearing_fit = 0` lands as a press fit or a slip fit on this printer. Printed
  holes usually come out undersize, which is the bet; the tuning table has both directions.
- How the W6 dish floor bridges on the bed-facing face. It is cosmetic, on the inside of
  the wheel, and 1.5 mm up, so a little sag is tolerable — `web_t` is the knob if not.
- Clutch power against real DUPLO bricks (tune with `stud_rescale`, see above).
- Whether `rider_wall_t = 3` and `rider_wall_h = 15` actually fit between a DUPLO
  figure's legs. I had no figure to measure, so both are estimates — they are the first
  things to adjust.
- Whether a figure's hands close around `bar_d = 5.4` mm. LEGO publishes no DUPLO bar
  diameter and none of the usual parts databases carries a measured one. 6.4 mm was
  System's 3.18 mm bar scaled 2x, a figure could not close its hands on that, and this is
  1 mm under it — so it is a correction to an inference, still not a measurement. Measure
  a real DUPLO bar if you have one.
- Whether the grips sit where a figure's arms actually reach. They are 52 mm apart tip to
  tip, set by clearing the rain tent rather than by any measurement of a figure. `bar_w`
  moves them.
- How badly the 10 mm grip tips droop in PETG. If it is bad, `bar_grip_len` is the knob.
- Whether 6 mm lettering is legible printed in PETG. At that size a Liberation Sans Bold
  stem is about 0.8 mm — two extrusion lines at a 0.4 mm nozzle — so it is right at the
  edge of what the printer can resolve. The box side has 6.5 mm of spare wall each side,
  so `badge_size` can go up if it reads badly; the roof has much less and
  `badge_roof_size` is already near its limit.
