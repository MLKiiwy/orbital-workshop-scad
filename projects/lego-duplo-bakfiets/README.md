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
| **W** | Wheel | 2 | `"wheel"` | [parts/wheel.scad](parts/wheel.scad) | `wheel_part()` |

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
     |  ()  |                    |  ()  |  F   Frame         x1
     \      /____________________\      /      F1 beam, F6 fork legs, F7 dropouts
       ----                        ----    W   Wheel         x2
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
| | F7 | dropouts | Axle hole + pinch neck + lead-in slot, cut in the right cheek only |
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
| | W2 | web | The disc between tread and hub, with lightening holes |
| | W3 | hub boss | Stands proud of the tread and rubs on the **F6** cheek |
| | W4 | snap peg | Shaft + flat-shelved barb, split by a cross slot; snaps into **F7** |
| | W5 | tread pattern | A BOSL2 texture cut into **W1**'s outer face (`wheel_texture`) |

### How the pieces mate

```
      T  Rain tent     T1 skirt presses down over the B2 collar
          |
          v
      B  Cargo box     B3 sockets click down onto the F2 deck studs
          |
          v
      F  Frame         F7 dropouts hold the W4 pegs, one per axle
          ^
          |
      W  Wheel  x2     fed up from below, then permanent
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

        [ ]  <- F3 straddle wall, 4 mm thick,
      ( [ ] )      11 mm tall, rounded on top
     (O)[ ](O) <- F3 one DUPLO stud per foot,
      |_____|      16 mm apart (one DUPLO pitch)
```

The two foot studs are exactly one DUPLO pitch apart, so a figure's feet clip straight
onto them, and the wall between fits in the 6.6 mm gap the studs leave.

**Why the bike is 128 mm long.** A DUPLO stud is 9.4 mm wide on a 16 mm pitch, so its
inner edge sits only 3.3 mm from the centreline — inside the 12 mm rear tyre. The foot
studs therefore cannot pass over the tyre at any height below its top, which pins the
rider between the rear wheel and the steering column. There was not 9.4 mm of room there
at the original 104 mm wheelbase, so the wheelbase was stretched and the box and
handlebar moved forward to open the gap; going to 42 mm wheels stretched it again, since
a taller tyre pushes the rider further forward while the box has to stay clear of the
front wheel. The studs now clear the foot of the steering column by 3.4 mm, and an
assert keeps them clear if you move either.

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
gap between them. They deliberately start above the dropout slot, so cutting the dropout
does not slice them in half.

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
**0.9 mm clear of the tent** at its own height — about 4 mm of bar proud of it on each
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

**`bar_d = 6.4` mm is an estimate.** LEGO publishes no DUPLO bar diameter; this is
System's 3.18 mm bar at DUPLO's nominal 2x scale. It is the first thing to adjust after a
test print if the figure will not hold on.

### Key dimensions (defaults)

| | | |
|---|---|---|
| | Assembled envelope | 170 x 52 x 69.2 mm (the handlebar is the widest part) |
| | Wheelbase | 128 mm |
| **W** | Wheel | 42 mm diameter, 12 mm tread, centred on the bike midplane |
| **W5** | Tread pattern | `trunc_diamonds`, 5 mm blocks, 0.7 mm deep, cut inward |
| **F6** | Fork | cheeks at +/-6.9 to +/-11.9 mm, 5 mm thick each, flush with the 24 mm beam |
| **F6** | Fork root | 99 mm2 minimum section between axle and beam, 2 mm corner fillet |
| **F3** | Rider foot studs | 16 mm apart, top at z = 22 mm, 3.0 mm clear of the column |
| **F4** | Rear rack | two studs 16 mm apart, 26 mm platform covering its 23.8 mm stays |
| **F5** | Handlebar | 6.4 mm straight bar, 52 mm tip to tip, 10 mm bare grip each end |
| **B** | Cargo box | 58.8 x 41.8 mm at the rim, 35.8 mm square at the floor |
| **B4** | Side badge | "Celeste" at 6 mm, about 35.8 x 12.4 mm, 0.8 mm proud, on 42.4 mm of flat wall |
| **T** | Headroom under the tent | 44 mm above the box floor |
| **T3** | Tent windows | 30 x 18 mm front and back, 34 x 18 mm each side with a 2.4 mm cross |
| **T5** | Roof badge | "Celeste" at 5 mm, about 30.9 x 11.4 mm, 0.8 mm deep, on a 39.8 mm square roof |
| | Print plate | 229.6 x 105.8 x 51.2 mm, all five pieces at once |
| | Solid volume | F 46.1, B 15.3, T 10.0, W 7.9 cm3 each |
| | Mass (upper bound, solid x 1.27) | ~111 g for all 5 pieces; far less at 15% infill |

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
- **Toddler-safe.** The wheels are the only pieces small enough to matter, so they are
  `>= 32 mm` (asserted) — below that a wheel fits the 31.7 mm small-parts test cylinder —
  **and** they are captive: once snapped into the fork they cannot be pulled back off.
- **No supports, anywhere — with one knowing exception.** Every piece is modelled in its
  print orientation and the default `part = "plate"` exports all five already laid out on
  the bed. The only overhang left is each handlebar grip, 10 mm of straight horizontal
  bar that has to be bare for a hand to hold (see [F5](#f5--the-steering-column-and-handlebar)).
- **A two-wheeler falls over.** Hence the wide tread and the kickstand stub (see below).

## W4 + F7 — the wheel mount

Each wheel sits in a **symmetric fork**, centred on the bike's midplane with a cheek on
each side. Only the right-hand cheek is cut; the left one stays solid and stops the wheel
tilting under a sideways shove.

**Both forks are legs, not slabs**: a low run along the beam, a haunch climbing to the
arch over the axle, and a foot wide enough to straddle the dropout. Keeping them clear of
the box is what lets the cargo box lean out over the front wheel.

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

- **The cheeks are flush with the beam.** `beam_w` is 24 mm against cheeks that span
  23.8 mm, so the fork legs are the beam's own outer edges rather than fins standing
  0.9 mm proud of a narrower beam. `beam_w >= 2 * fork_y1` is asserted.
- **Each leg leaves the beam as a deep haunch.** Its top edge climbs in one straight line
  from the beam's top surface to the arch over the axle, instead of running flat and then
  jumping. Nothing sits outboard of the tyre, so that depth is free — it costs 2.7 cm³ of
  filament across the whole frame. The section is 200 mm² at the arch against 96 mm² where
  it meets the beam.
- **The window moved up out of the way** and shrank, so it sits in the haunch rather than
  across the full-depth band at beam height. `fork_window = false` still fills both in.

The cheeks are thicker too: `cheek_t` went from 4 to 5 mm, with `beam_w` following to
24 mm to stay flush. The worst section is now **99.1 mm²** at both ends, **2.8x** the old
35.7 mm²; because the material also moved to the extremes of a deeper section, bending
strength at that station is better again by more than that. Both ends of the beam now
stop the same distance from their tyre, so the two fork roots are equally strong — the
front one used to be 1 mm shorter.

Finally, the corner where the beam's end face meets the inside of a cheek is a square
reentrant notch sitting directly in the load path, which is exactly where a crack starts.
It gets a 2 mm fillet (`fork_fillet`), asserted not to reach off the end of the beam into
the tyre.

The right cheek is a real **bicycle dropout** — an axle hole with a slot running down out
of its bottom edge, and a **neck** between them that is deliberately narrower than the
axle:

```
   right cheek, seen from outside

        ( O )     <- F7 axle hole, 6.3 mm, wheel spins here
         ) (      <- F7 neck, 5.7 mm: axle must be pressed past it
         | |
         | |      <- F7 lead-in slot, 6.3 mm
       --+ +--       open at the bottom edge
```

This is what makes a captive wheel possible at all. The peg is longer than the gap between
the cheeks, so the wheel can never be slid in sideways — instead it is fed **up from
below**, with the barb already outboard of the cheek, and the axle pressed past the neck.
After that:

- the **barb** (flat-shelved, 7.6 mm against a 6.3 mm hole) stops it coming out sideways,
- the **neck** stops it dropping back down the slot,
- and the bike's own weight seats the axle in the hole.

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


## How it goes together

1. For each wheel: hold it between the fork cheeks with the barb outboard of the right
   cheek, push the axle up the slot and press it past the neck — 0.15 mm per side — until
   it snaps into the hole. It then spins on 0.15 mm of radial clearance and is permanent.
2. Press the cargo box down onto the 2x2 deck studs.
3. Drop the rain tent over the box collar. The taper self-centres it.

### F8 — the kickstand, and standing up without one

**`kickstand = false` is the default.** The silhouette is cleaner without it, and the
wheels were enlarged to 42 mm diameter on a 12 mm tread to compensate.

Be clear about what that buys, though: **wheel diameter does nothing for tipping over.**
A two-wheeler falls sideways regardless of how big its wheels are, and the loaded cargo
box puts the centre of gravity well above both axles. What actually resists a nudge is
tread width, which is why `wheel_w` went from 9 mm to 12 mm along with the diameter. On a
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
| **Quality** | | |
| `fn_preview` | `48` | Facets for curved surfaces in preview (higher = smoother, slower) |
| `fn_render` | `128` | Facets for curved surfaces in the final render/export |
| `badge_fn` | `32` | Facets per curve in the lettering. The outline around the word is the same word offset twice, so this is what the badge costs; the letters are small and 32 is already smooth. |
| **Bike** | | |
| `wheelbase` | `128` | Distance from rear axle to front axle, mm |
| `ground_clearance` | `4` | Gap between the underside of the frame and the ground, mm |
| `beam_w` | `24` | Width of the main frame beam (Y), mm. Must be at least as wide as the fork cheeks (2 x `fork_y1`, 23.8 mm at the defaults), asserted, so the cheeks are the beam's own outer edges. |
| `deck_x` | `70` | X position of the centre of the 2x2 cargo-box mounting deck, mm |
| `bar_x` | `43` | X position of the handlebar, mm |
| `bar_z` | `52` | Height of the handlebar above the ground, mm |
| `bar_w` | `52` | Total handlebar width, mm, tip to tip. The floor on this is the rain tent: below about 51 mm the grips stop standing proud of it. The render echoes the clearance. |
| `bar_d` | `6.4` | Diameter of the handlebar itself, mm. This is what a DUPLO figure's hands close around, so it is the first thing to change if the figure will not hold on. LEGO does not publish a DUPLO bar diameter; 6.4 mm is System's 3.18 mm bar at DUPLO's 2x scale. |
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
| `rider_wall_t` | `4` | Thickness of the wall the DUPLO figure straddles, mm |
| `rider_wall_h` | `11` | Height of that wall above the footrests, mm |
| **Rear rack** | | |
| `rear_rack` | `true` | Add a rack over the back wheel with two studs, for luggage or a passenger |
| `rack_x` | `0` | X position of the centre of the rack, mm |
| `rack_z` | `48` | Height of the rack's top surface above the ground, mm |
| `rack_len` | `32` | Length of the rack (X), mm |
| `rack_w` | `26` | Width of the rack (Y), mm, at the top surface. Must be at least as wide as the two stays carrying it (2 x `fork_y1`, 23.8 mm at the defaults) so the platform covers them instead of letting them stick out past its edges. |
| `rack_t` | `3` | Thickness of the rack platform, mm |
| `rack_base_inset` | `9` | How far in from each end of the rack its side plates meet the fork, mm |
| **Wheels** | | |
| `wheel_d` | `42` | Wheel outside diameter, mm. Keep >= 32 so a wheel cannot pass the 31.7 mm small-parts test cylinder. |
| `wheel_w` | `12` | Wheel tread width, mm |
| `tread_t` | `3.6` | Radial thickness of the tread ring, mm |
| `hub_d` | `13` | Diameter of the hub boss that rubs on the frame, mm |
| `hub_proud` | `0.6` | How far the hub boss stands proud of the tread, mm |
| `web_t` | `2.4` | Thickness of the wheel web, mm |
| `spoke_holes` | `6` | Number of lightening holes in the web |
| `spoke_hole_d` | `7` | Diameter of each lightening hole, mm |
| `wheel_texture` | `"trunc_diamonds"` | Tread pattern moulded into the tyre. `"none"` leaves it a smooth cylinder. |
| `tread_tex_size` | `5` | Target size of one tread block, mm. BOSL2 stretches it a little to fit a whole number of them around the wheel, so the pattern closes instead of leaving a seam. |
| `tread_tex_depth` | `0.7` | How deep the tread pattern cuts into the tyre, mm. It is cut inward from the nominal surface, so `wheel_d` stays the true outside diameter and the toy-safety check still holds. |
| **Fork and axle snap fit** | | |
| `axle_d` | `6` | Diameter of the wheel's snap peg, mm |
| `axle_hole_d` | `6.3` | Diameter of the hole in the frame the peg snaps through, mm |
| `barb_d` | `7.6` | Diameter of the retaining barb at the tip of the peg, mm. Its underside is a flat shelf, so once it is through the cheek the wheel cannot be pulled back off. |
| `barb_cone_h` | `1.4` | Length of the barb's lead-in cone, mm |
| `fork_window` | `true` | Cut a lightening window in each fork leg |
| `cheek_t` | `5` | Thickness of each fork cheek, mm. The cheeks carry the whole wheel load into the beam, so this is the main strength knob; raise `beam_w` and `rack_w` to match. |
| `fork_fillet` | `2` | Radius of the fillet in the corner where the beam's end meets the inside of a fork cheek, mm. That corner is the most loaded notch on the frame. 0 leaves it square. |
| `fork_gap` | `0.3` | Axial gap between the wheel hub and each fork cheek, mm |
| `dropout_pinch` | `0.3` | How much the dropout slot narrows at its neck, so the axle snaps in and stays, mm |
| `dropout_neck_h` | `1.6` | Height of that neck, mm. Taller = harder to press in, harder to ever come out. |
| `snap_play` | `0.3` | Axial slack between the hub boss and the frame cheek, mm |
| `slot_w` | `1.2` | Width of the cross slot that lets the peg flex, mm |
| `slot_depth` | `3` | How far the flex slot cuts down into the hub. Longer petals bend without cracking. |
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
| `badge_font` | `"Liberation Sans:style=Bold"` | Font for that word, as `"family:style=..."`. Liberation Sans ships with OpenSCAD itself, so it is the one family that resolves on any machine; anything else must be installed. |
| `badge_size` | `6` | Size of the lettering on the cargo box, mm. This is the font's em, so the capitals come out at roughly 0.7 of it and the whole badge is `badge_size + 2 x (gap + outline)` tall. |
| `badge_roof_size` | `5` | Size of the lettering sunk into the tent roof, mm. The roof is the smaller of the two faces, so this is normally the smaller number. |
| `badge_gap` | `2` | Gap between the letters and the outline around them, mm. Open it far enough and the outline stops tracing each letter and closes into one rounded shape around the whole word; too tight and it can leave a crumb inside a closed letter like "C". |
| `badge_frame_t` | `1.2` | Thickness of that outline, mm |
| `badge_depth` | `0.8` | How far the cargo-box lettering stands proud of the wall, and how deep the tent-roof lettering is sunk into the roof, mm |
| `badge_z` | `14` | Height of the lettering's centre above the bottom of the cargo box, mm |
| `badge_em` | `0.7` | Average glyph width as a fraction of `badge_size`. OpenSCAD cannot measure text, so this is the only way the model can check the word fits its face. Liberation Sans Bold is about 0.7; a condensed font wants less, a wide one more. |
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
- Infill / walls: 15% gyroid, 3 walls (the snap peg and the fork cheeks carry the load)
- Supports: **none** — every piece is modelled bottom-flat in print orientation. The two
  handlebar grips are the one unsupported overhang: 10 mm of horizontal bar each, which
  prints with some droop at the tips. Shorten `bar_grip_len` if it bothers you.
- Print plate (`part = "plate"`, the default): 229.6 x 105.8 x 51.2 mm, all five pieces
- Orientation: as exported. Frame stands upright on its beam; box sits floor-down; tent
  prints **roof-down**, opening up; wheels lie tread-down with the peg pointing up.

Print the pieces in different colours — the `plate` layout keeps them separate, or export
each one on its own with `-D 'part="..."'`.

## Hardware (BOM)

| Qty | Item | Notes |
|-----|------|-------|
| — | none | Everything snaps together; no screws, no glue |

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
| Wheel will not press into the dropout | Lower `dropout_pinch` or `dropout_neck_h` |
| Wheel drops back down the slot | Raise `dropout_pinch` |
| Wheel wobbles side to side | Lower `fork_gap` |
| Box fouls the handlebar | Raise `deck_x`, or lower `bar_x` |
| Box front does not clear the wheel | Lower `box_flare_front`, or raise `wheelbase` |
| Figure will not straddle the wall | Lower `rider_wall_t`, or `rider_wall_h` |
| Tent window edges sag | Narrow that pair (`tent_window_side_w` / `tent_window_fb_w`), or keep `tent_window_cross = true` — the cross halves the bridge |
| Side windows too small | Raise `tent_window_side_w`; the assert message names the maximum, and `echo` prints it every render |
| Mullion cross looks heavy | Lower `tent_window_bar_t`, or `tent_window_cross = false` |
| Bike tips over too easily | `kickstand = true`, or raise `wheel_w` — diameter will not help |
| Rider fouls the steering column | Raise `bar_x`/`deck_x`/`wheelbase`, or lower `rider_x` |
| Figure's feet will not reach the studs | Adjust `rider_z`; the stud spacing is fixed to the DUPLO pitch |
| Wheel wobbles on its axle | Lower `axle_hole_d` toward `axle_d` |
| Peg petals snapped on assembly | Raise `slot_depth` or lower `barb_d` |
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

# one part at a time; the part name lands in the filename
./scripts/export.sh $M 3mf -D 'part="frame"'   # F -> exports/lego-duplo-bakfiets-frame.3mf
./scripts/export.sh $M 3mf -D 'part="box"'     # B -> exports/lego-duplo-bakfiets-box.3mf
./scripts/export.sh $M 3mf -D 'part="tent"'    # T -> exports/lego-duplo-bakfiets-tent.3mf
./scripts/export.sh $M 3mf -D 'part="wheel"'   # W -> exports/lego-duplo-bakfiets-wheel.3mf  (print 2x)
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
- [ ] Test print
- [ ] Final

Open questions for the first test print:

- Clutch power against real DUPLO bricks (tune with `stud_rescale`, see above).
- Whether the dropout neck is the right stiffness — it has to yield once to let the wheel
  in and then never again.
- Whether `rider_wall_t = 4` and `rider_wall_h = 11` actually fit between a DUPLO
  figure's legs. I had no figure to measure, so both are estimates — they are the first
  things to adjust.
- Whether a figure's hands close around `bar_d = 6.4` mm. LEGO publishes no DUPLO bar
  diameter and none of the usual parts databases carries a measured one, so this is
  System's 3.18 mm bar scaled 2x — an inference, not a measurement. Measure a real DUPLO
  bar if you have one; otherwise this is the second thing to adjust.
- Whether the grips sit where a figure's arms actually reach. They are 52 mm apart tip to
  tip, set by clearing the rain tent rather than by any measurement of a figure. `bar_w`
  moves them.
- How badly the 10 mm grip tips droop in PETG. If it is bad, `bar_grip_len` is the knob.
- Whether 6 mm lettering is legible printed in PETG. At that size a Liberation Sans Bold
  stem is about 0.8 mm — two extrusion lines at a 0.4 mm nozzle — so it is right at the
  edge of what the printer can resolve. The box side has 6.5 mm of spare wall each side,
  so `badge_size` can go up if it reads badly; the roof has much less and
  `badge_roof_size` is already near its limit.
