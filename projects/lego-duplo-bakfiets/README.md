# LEGO DUPLO bakfiets

> A DUPLO-compatible Dutch cargo bike: frame, cargo box, rain tent and two wheels.

![The assembled bakfiets: green frame, khaki cargo box with "Celeste" moulded on the side, red rain tent, two black wheels](renders/assembled-v4.png)

A toy "bakfiets" (Dutch front-loader cargo bike) at DUPLO scale, styled after a Dolly:
long low frame, flared cargo box between the wheels, removable rain tent on top. LEGO has
never made one for DUPLO. It takes real DUPLO: the box clicks onto the frame's 2x2 studs
and a figure or a 2x2 brick clicks into the box floor.

Bakfietsen are how half of the Netherlands moves its children around, including ours. This
is so our daughter can play with the thing she actually rides in — an *inspiration*, not a
copy of any particular bike.

![The same bike from behind, showing the rear rack, the rider's foot studs and the tent windows](renders/assembled-rear-v4.png)

## Parts

**Nine printed pieces, one plate.** The two wheels are different sizes — the front one is a
third smaller — but they come from one module at two diameters, and so do the four axle
caps.

| Part | Qty | `part =` | File |
|---|---|---|---|
| Frame | 1 | `"frame"` | [parts/frame.scad](parts/frame.scad) |
| Cargo box | 1 | `"box"` | [parts/cargo-box.scad](parts/cargo-box.scad) |
| Rain tent | 1 | `"tent"` | [parts/rain-tent.scad](parts/rain-tent.scad) |
| Wheel | 2 | `"wheel_rear"`, `"wheel_front"` | [parts/wheel.scad](parts/wheel.scad) |
| Axle cap | 4 | `"cap_nut"` x2, `"cap_head"` x2 | [parts/cap.scad](parts/cap.scad) |
| Axle cap, screwless (**try-out**) | 4 | `"cap_pin"` x4, instead of the four above | [parts/cap.scad](parts/cap.scad) |

The screwless caps are an experiment, not the default build: see
[Trying it without the screw](#trying-it-without-the-screw).

```
                      __________           Rain tent  x1
                      |          \         slips over the box rim
                 ==   |  []   []   \
     o     o      |   |             \
    _________     |   |______________\
      \     /     |   |==============|
       \   /      |   |             /      Cargo box  x1
        \ /       |   |  o      o   /      clicks onto the frame's 2x2 studs
         |    _|_ |   |____________/
         |   | o ||   |  U      U  /
         |   |___||   |__________/
       ____    |  |     ##    ##   ____    Frame      x1
     /      \____________________/      \  rider stand, rear rack, handlebar
     |  ()  |                    | ()  |
     \      /____________________\     /   Wheel      x2, two sizes
       ----                        ---     bolted on through a ball bearing

                                           Axle cap   x4, two per wheel
                                           the plug that reaches the bearing
```

Open `lego-duplo-bakfiets.scad`, never a part file — the part files are `include`d and
render nothing on their own. Design notes, dimensions and the reasoning behind the shape
are in [docs/design.md](docs/design.md).

## Hardware (BOM)

| Qty | Item | Notes |
|-----|------|-------|
| 2 | **693ZZ** ball bearing, 3 x 8 x 4 mm | One per wheel. Any 3 x 8 x 4 shielded bearing works. |
| 2 | **M3 x 30** machine screw | **Socket cap head** — the counterbore is cut for one (5.5 mm head). Both caps' flanges are 5.1 mm thick so a 30 mm screw ends flush: the head sits flush in one cap and the thread ends at the other's face. Another length works too: set `screw_len`, and both caps follow (22 mm is the shortest). |
| 2 | **M3 hex nut** | 5.5 mm across flats, 2.4 mm thick. Sits flush in a pocket in the left axle cap, where it cannot spin. |

Nothing else: the box and the tent click and push on. The screwless try-out needs only the
two bearings. How the bearing, the screw and the
two caps work together — and why the collar is a separate part rather than part of the
fork — is in [docs/wheel-mount.md](docs/wheel-mount.md).

### Who this is for

**This version is not an under-3 toy.** It has steel hardware in it: two M3 screws, two
nuts and two ball bearings, plus a 28 mm front wheel and four 14 mm axle caps. Each of those fits inside the
31.7 mm small-parts test cylinder, so if one comes loose it is a choking hazard. The rear
wheel cannot pass that cylinder (asserted); nothing is asserted about the front wheel, the
bearings or the hardware, because they are small by design. The screw and nut clamp metal
to metal, so they do not work loose the way a printed snap fit wears out — but check them,
and use a thread-locker or a nyloc nut if this is going to live in a toy box.

Treat it as a 3+ model, or supervise it. The all-plastic captive-wheel version is in the
git history if you want one with no loose metal in it; it was just not strong enough to
keep rolling.

## Parameters

Three, by design — the rest of the model is tuned and hidden.

| Parameter | Default | What it does |
|---|---|---|
| `part` | `"plate"` | What to render: `plate` lays all nine pieces out flat ready to slice, `assembled` is the show-off view, or pick one piece on its own |
| `show_badge` | `true` | Mould the name onto the box sides and the tent roof. Off leaves all three faces plain. |
| `badge_text` | `"Celeste"` | The name itself. Keep it short — the model asserts that it fits. |

Everything else is a private parameter after `/* [Hidden] */`: still overridable with
`-D 'name=value'`, just not in the Customizer. See [docs/parameters.md](docs/parameters.md).

## Printing

Printer and filament defaults: see [docs/print-setup.md](../../docs/print-setup.md).

- Slicer profile: `0.20mm Balanced Strength @BBL H2D`
- Material: SUNLU PETG High Speed Matte
- Layer height / nozzle: 0.20 mm / 0.4 mm
- Infill / walls: 15% gyroid, 3 walls (the fork cheeks carry the load). Give the
  **wheels 4 walls or more** — the hub boss around the bearing is 2.5 mm thick and has to
  hold a press fit. The **axle caps want solid infill**: each one is 14 mm across and
  carries the whole wheel load in shear where its boss meets the cheek.
- **Supports: only under the two handlebar grips.** Each grip is a free end of the
  handlebar and hangs straight down, so on the upright frame it starts in mid air: in Bambu Studio,
  paint a support under each grip's tip (tree support from the plate) and nowhere else.
  Every piece is otherwise modelled bottom-flat in print orientation. A few things need
  bridging rather than supports: each half of the handlebar's top bar (about 13 mm;
  paint a support under it too if it sags), each wheel's
  bed-facing dish, a 1.5 mm-high ceiling that bridges in short spans, and each axle hole
  in the fork, which is horizontal — its roof is the 5 mm flat that keys the cap, which is
  why that flat is there. Make sure bridging is on. The steering column and the handlebar
  print upright, so their layer lines run across them: they are the frame's most fragile
  feature.
- Print plate (`part = "plate"`, the default): 215.7 x 119.1 x 65.6 mm, all nine pieces
- Orientation: as exported. Frame stands upright on its beam; box sits floor-down; tent
  prints **roof-down**, opening up; wheels lie flat, either face down; caps stand
  flange-down with the collar up.

Print the pieces in different colours — the plate layout keeps them separate, or export
each one on its own.

## Assembly

Per wheel: **1 bearing, 2 axle caps, 1 M3 x 30 screw, 1 M3 nut.** No spanner needed — the
nut cannot turn in its pocket, and neither can the cap it sits in.

1. **Press the bearing into the wheel.** It goes in from either face — the wheel is
   symmetric — and the lead-in cone guides it straight. Push it until it is centred, 4 mm
   below the face; a vice or a clamp with flat jaws is the easy way, pressing on the
   *outer* race only. It should be a firm push fit, not a hammer fit. Within about 0.3 mm
   matters: further off and the wheel ends up against one fork cheek once the screw is
   tight.
2. **Drop the wheel in between the fork cheeks.** They are flat on the inside and 12.6 mm
   apart, so a 12 mm wheel goes straight in with nothing to clear. Line its bore up with
   the hole in each cheek.
3. **Push a cap into each hole, from the outside.** The flat on its boss faces **up**, and
   it only goes in that way round; turn it until it drops. Its pilot finds the wheel's
   bore and its collar lands on the bearing's inner race. Put the nut cap on the left and
   the head cap on the right — the nut one has a hexagon in its face, the head one a plain
   round counterbore. Both flanges are the same thickness.
4. **Drop the nut into the hex pocket** in the left cap. It sits flush and cannot turn.
5. **Run the screw in from the right** and **tighten until it stops.** The collars bottom
   out on the bearing's inner race and the wheel is then free to spin. The flanges should
   stay a whisker off the cheeks — that gap is deliberate. If the wheel binds, the screw
   is pulling on the wheel's faces rather than on the race: check the bearing is centred
   in its seat.
6. Press the cargo box down onto the 2x2 deck studs.
7. Drop the rain tent over the box collar. Its skirt slips over with a little play
   (`tent_fit`) and the ledge inside it comes to rest on the box rim.

Anything that does not fit: [docs/tuning.md](docs/tuning.md).

### Trying it without the screw

Once assembled, the wheels turned well even with the M3 screw left out, so there is a
second set of axle caps to try: **`cap_pin`, four of them, no screw and no nut.** It is an
option beside the screwed caps, not a replacement, and the frame and wheels are the same
for both — swap the caps and nothing else.

Each pin cap is the screwed cap with no hole in it: the same collar, pilot and keyed boss,
so it drops into the same hole, with a thinner 2 mm flange (instead of 5.1 mm), because
there is no nut or head to sink and no clamp to carry. On its tip a **2.9 mm pin, 1.8 mm
long,** goes into the bearing's 3 mm bore from each side; the two tips stop 0.4 mm apart in
the middle. The pin holds the inner race on the axis, as the screw did, and with the boss
in its hole it is what keeps the cap in. Each cap stands 3.1 mm less proud of the bike.

Steps 1 and 2 are the same. Then push a pin cap into each hole, flat up, until its collar
lands on the bearing's inner race; hold the wheel while you push the second one. There is
nothing to tighten. To take one out, lever the flange's edge off the cheek.

Export them with `-D 'part="cap_pin"'` (print 4), or set `axle_style = "pin"` to put them
on the print plate and in the assembled view. If the caps fall out, tighten `pin_fit`; if
a pin will not go into the bearing, loosen it ([docs/tuning.md](docs/tuning.md)).

## Export

```sh
M=projects/lego-duplo-bakfiets/lego-duplo-bakfiets.scad

# all nine pieces, laid out on the bed  ->  exports/lego-duplo-bakfiets.3mf
./scripts/export.sh $M

# one piece at a time; the part name lands in the filename
./scripts/export.sh $M 3mf -D 'part="frame"'
./scripts/export.sh $M 3mf -D 'part="box"'
./scripts/export.sh $M 3mf -D 'part="tent"'
./scripts/export.sh $M 3mf -D 'part="wheel_rear"'
./scripts/export.sh $M 3mf -D 'part="wheel_front"'
./scripts/export.sh $M 3mf -D 'part="cap_nut"'    # print 2
./scripts/export.sh $M 3mf -D 'part="cap_head"'   # print 2

# the screwless try-out, instead of the four caps above
./scripts/export.sh $M 3mf -D 'part="cap_pin"'    # print 4
```

Set `part = "assembled"` in the OpenSCAD GUI to see the whole bike. Always export from
`lego-duplo-bakfiets.scad`: a `parts/*.scad` file renders nothing on its own.

The two images at the top are rendered by `./scripts/render.sh lego-duplo-bakfiets`
from the camera angles in [renders.conf](renders.conf) — reshoot them after a change that
alters the shape, bumping the `-v4` in the name if it is a new design version.

**No MakerWorld version.** This model needs [LEGO.scad](../../libs/README.md), which
MakerWorld's Parametric Model Maker does not bundle, so `scripts/makerworld.py` refuses it.
See [docs/makerworld-parametric.md](../../docs/makerworld-parametric.md).

## Status

- [x] Design
- [x] Test print — v1, snap-in wheels
- [x] Test print — v2, bearing wheels — **would not go together**
- [ ] Test print — v3, bolt-on axle caps
- [ ] Test print — v4, oval steering column and a one-piece handlebar
- [ ] Test print — screwless pin caps (option, `axle_style = "pin"`)
- [ ] Final

v1's snap-in wheel mount was not strong enough — the peg's petals had to flex past a barb
once and then hold forever, and the dropout neck had to yield exactly once. Both are gone:
the wheel is now bolted through a ball bearing.

v2 could not be assembled. Two things were wrong, and printing it is the only way either
would have shown up: the 8.00 mm bearing seat came out undersize and would not take a
693ZZ at all, and the collar that reached in from each fork cheek left 4.0 mm of gap for a
12 mm wheel to pass through. The seat is now 8.10 mm, and the collar has become its own
part — see [docs/wheel-mount.md](docs/wheel-mount.md).

v4 changes the steering. A DUPLO figure could not hold the 5.4 mm horizontal bar: it was
too thick, the figure's hands only close on a vertical bar, and they hold it at its free
end. The steering is now a long, flat oval column carrying a one-piece 5.2 mm handlebar:
a stem up from the column, a flat top bar out to each side, and at each end a grip that
bends straight down to a free end. The two grips are 38 mm apart (the figure's hands are
35 mm apart; 38 was kept after checking the design). Seen from above the top bar sweeps
back in a V toward the rider. To make room for that V the cargo box sits 4 mm further forward
(`deck_x` 70 → 74). See [docs/duplo-figure.md](docs/duplo-figure.md). The renders above
are v4. What is still unknown is listed at the end of [docs/tuning.md](docs/tuning.md).

## Docs

| | |
|---|---|
| [docs/design.md](docs/design.md) | Why the bike is shaped the way it is, part by part, with the key dimensions |
| [docs/wheel-mount.md](docs/wheel-mount.md) | The bearing, the M3 axle, the two caps and the clamped stack |
| [docs/duplo-figure.md](docs/duplo-figure.md) | What is known about a DUPLO figure — hands, feet, legs — and where the bike uses it |
| [docs/parameters.md](docs/parameters.md) | Every parameter, public and private |
| [docs/tuning.md](docs/tuning.md) | Symptom → fix, and the open questions for the next test print |
