# W4 + F7 + A — the wheel mount

Each wheel runs on one **693ZZ ball bearing** (3 x 8 x 4 mm) pressed into W4. The
**M3 screw through it is the axle**, and what reaches from the fork to the bearing is a
separate printed part: **A, the axle cap**, two per wheel.

```
   right half of one axle, from the bike's midplane outward (mm)

   0 ─── 2 ─── 2.8 ──── 5 ── 6 ─ 6.3 ─────────── 11.3  11.4 ──── 16.5
    bearing  collar    pilot   cone │   boss, in the hole   │   flange
     (steel)  4.6       7.5   ->9.5 │         9.5           │ 14.05 x 5.1
                                    │                       │
                              cheek inner face      cheek outer face
                                                      0.1 mm of air ┘

   ┌─────── one axle cap ───────┐ ┌─ 693ZZ ─┐ ┌─────── the other ───────┐
   [head]  FLANGE  boss  pilot  collar | collar  pilot  boss  flange  [nut]
   <────────────────── M3 x 30, 33 mm cap to cap ────────────────────>
```

Both halves are the same: each flange is 5.1 mm thick, `cap_t`'s 3 mm plus 2.1, so each
face is at 16.5 mm. Those two extra 2.1 mm are what take up an M3 x 30 (see below).

- **W4** runs straight through the wheel — which is what keeps it symmetric — as a 10 mm
  straight band at 8.1 mm with a 45-degree conical lead-in at each end, so the bearing
  starts square and only has to be pressed over the band.
- **F7 is a plain hole**, 9.65 mm, straight through each cheek, in a 14.05 mm boss that
  leaves 2.2 mm of wall. Nothing stands proud of a cheek's inner face.
- **A carries the collar.** Its tip is a 4.6 mm ring that lands on the bearing's **inner
  race and nothing else** — not the shield, not the outer race, which turns with the
  wheel. Behind that ring the pilot traces W4's own profile a constant 0.3 mm off it,
  straight where the seat is straight and 45 degrees out with its lead-in cone.

## Why the collar is its own part

The fork is a closed arch with no dropout, so **a wheel can only come in sideways between
the two cheeks**, and the screw goes in after it. All of part A used to be moulded onto
the cheeks, reaching 4.3 mm inboard of each — which left 4.0 mm of gap for a 12 mm wheel
to pass through. The first build could not be assembled at all.

Moving the collar onto the wheel instead does not work, and the reason is worth writing
down: **anything moulded on the wheel turns with the wheel**, so clamping it would lock
the wheel to the fork. A collar on the wheel could only ever be a running face with a gap,
and something would still have to bridge the 9.4 mm from each cheek to the inner race.

So the collar belongs to neither piece. It is its own part, and it arrives with the screw
once the wheel is already in place. That leaves the cheeks dead flat, and the wheel drops
into a 12.6 mm gap with 0.3 mm to spare per side. Rendering the whole volume a wheel
sweeps coming up into the fork against the frame returns an empty intersection; against
the old frame it returned 529 mm³ of collar.

## Why the flange does not touch the cheek

The two caps and the inner race between them come to 22.8 mm, which is exactly the
cheek-to-cheek outer span — so each flange ends up floating **0.1 mm off its cheek**
(`cap_proud`). That gap is the whole trick. The clamp runs

```
   nut -> cap -> inner race -> cap -> head
```

and closes on itself. The cheeks are not in that path, so tightening the screw cannot pull
them inward onto the wheel's faces, however hard it is done up. Make the caps a hair short
instead and the flanges would bear on the cheeks and squeeze the fork shut on the wheel.

The cheeks still carry the wheel, just not through the screw: **each boss bears against
the wall of its hole in shear**, over the cheek's full 5 mm thickness and 9.5 mm of
diameter. That is why the boss is as fat as the pilot rather than as thin as the screw,
and why the hole needs `axle_boss_wall` of material around it — the echo prints how much
of the fork leg is left over (0.975 mm at the defaults, and an assert catches 0).

## The flat on the boss

One flat is shaved off the top of each boss, down to 4.05 mm from the axis, and the hole
in the cheek matches it. It does three things:

```
   looking down an axle           the cap, from the collar end

      ____________                      _________
     /     flat    \   <- 4.05 mm      /   flat   \
    |              |                  |     ()     |   <- M3
    |      ()      |                  |            |
     \____________/                    \__________/
                                        9.5 mm boss
```

1. **It stops the cap turning**, so the nut buried in the left one cannot spin and the
   whole axle goes together with a hex key and no second spanner.
2. **It gives the printed hole a flat roof.** The frame prints standing on its beam, so
   these holes are horizontal: a 9.65 mm round hole would have to bridge an arch, and this
   one bridges a 5 mm flat instead.
3. It makes the cap go in one way round only.

The flat has to stop short of the straight pilot or it would stop tracing the bearing
seat — asserted, with 0.3 mm to spare at the defaults.

## Why an M3 x 30 fits

A bare screw and nut would need 31.2 mm to span two plain caps (28.8 mm cap to cap) and
still reach the far face of the nut. Sinking the nut is what keeps that hardware out of
the way: it goes into a hex pocket in the left cap until it is flush. What happens to
the head then depends on the screw's length:

- **A shorter screw** has the head counterbored into the right cap for whatever it is
  still short by. 22 mm is the shortest the caps take, and at 25 mm the head was buried
  0.8 mm down its counterbore.
- **A longer screw** would leave the head standing proud, so instead both caps' flanges
  grow thicker, each by half the excess, and the two caps stay identical but for their
  pocket. With both plain caps, the screw that sits flush at both ends is 25.8 mm; an
  **M3 x 30** is 4.2 mm longer, so each flange is 3 + 2.1 = **5.1 mm** and the caps are
  33 mm apart.

```
   left cap, M3 x 30       right cap, M3 x 30
   ===========             ===========
   | [nut]   |             |  [head] |
   | 5.1 mm  |             | 5.1 mm  |
   | flange, |             | flange, |
   | nut     |             | head    |
   | flush   |             | flush   |
   ===========             ===========
```

None of that is chosen: `recess_total` is what the chosen screw is short by, the nut takes
as much of it as its own thickness allows, and the head counterbore takes the rest;
`cap_extra` is half of what it is too long by, and each cap's flange takes that half.
Either way **the thread ends flush with the left cap's outer face** and no metal stands
outside the bike. An assert names the shortest screw the caps can take (22 mm), and the
render echoes every one of these numbers.

A pocket may run from a cap's outer face down through its flange and into its boss, but no
further: past the boss the cap tapers into the pilot and then the collar, neither of which
has the girth to be hollowed out around a nut. That is what `recess_max` means.

## Why a cone behind the collar

One 4 mm bearing cannot stop a 42 mm wheel rocking on its own. A cone inside a cone can,
and unlike a close sliding fit it self-centres and does not rub: at rest there is 0.3 mm
of clearance per side and the wheel has to tilt before anything touches. Rendering the
frame against both wheels, the caps against both wheels, and the caps against both
bearings' outer races all return empty intersections, so collar-on-inner-race really is
the only contact.

The hole and the pocket are both sized by **BOSL2's `screws.scad`** from one spec string
derived from `bearing_id`, rather than by hand-written diameters, so the ISO clearance
tables decide the fit. `show_hardware = true` with `part = "assembled"` draws the real
screw, nut and bearing in place; the caps are drawn whatever it says, because they are
printed parts rather than hardware.

## Without the screw: the pin cap (try-out)

After the first assembly the wheels turned well even with the screw left out, so
`cap_pin_part()` tries that on purpose. It is an **option**, picked with
`axle_style = "pin"` or exported alone with `part = "cap_pin"`; the screwed caps stay the
default, and the frame and the wheels are the same for both.

```
   right half of one axle, pin cap (mm)

   0 ─ 0.2 ──── 2 ─── 2.8 ──── 5 ── 6 ─ 6.3 ─────────── 11.3  11.4 ── 13.4
     gap  pin   collar    pilot   cone │   boss, in the hole   │  flange
          2.9    4.6       7.5   ->9.5 │         9.5           │ 14.05 x 2
```

It is the screw cap with no hole in it, built from the same `cap_solid()` and
`cap_key_cut()` modules, so the collar, pilot, boss and flat are the same numbers and it
fits the same hole. Three things change:

- **No hole, no pocket, no counterbore.** The cap is solid.
- **A 2 mm flange** (`pin_cap_t`) instead of 5.1 mm. A screw cap's flange holds a
  sunk nut or head and carries the clamp; this one only has to give a finger something to
  push on. Each pin cap stands 3.1 mm less proud.
- **A5, a pin on the tip**: 2.9 mm (`bearing_id - pin_fit`) and 1.8 mm long, from the
  collar into the inner race's bore, stopping `pin_gap / 2` short of the midplane so the
  two pins never touch. The pin does what the screw did for the inner race, holding it
  on the axis; the boss in the cheek still carries the load into the fork.

What the screw also did, and nothing does now, is **clamp the stack**. The collar still
lands on the inner race and the flange still floats 0.1 mm off the cheek, but the cap is
held in only by friction: the keyed boss in its hole, and the pin in the bearing's bore.
`pin_fit` is the knob for that. If the caps fall out, tighten it toward a press fit in the
bearing's bore. The test print will tell. Rendering the pin caps against both wheels and
the frame returns empty intersections; against the bearings only the collars' faces touch
the inner races, with zero volume.

## Why it is bolted at all

The first test print's snap-in wheels were not strong enough: the peg's petals had to flex
past a barb once and then hold forever, and the dropout neck had to yield exactly once.
Both are gone. That buys strength at a real cost in loose metal parts — see the safety note
in the [README](../README.md#who-this-is-for).
