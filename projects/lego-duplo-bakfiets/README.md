# LEGO DUPLO bakfiets

> A DUPLO-compatible Dutch cargo bike: frame, cargo box, rain tent and two wheels.

![The assembled bakfiets: green frame, khaki cargo box with "Celeste" moulded on the side, red rain tent, two black wheels](renders/assembled-v2.png)

A toy "bakfiets" (Dutch front-loader cargo bike) at DUPLO scale, styled after a Dolly:
long low frame, flared cargo box between the wheels, removable rain tent on top. LEGO has
never made one for DUPLO. It takes real DUPLO: the box clicks onto the frame's 2x2 studs
and a figure or a 2x2 brick clicks into the box floor.

Bakfietsen are how half of the Netherlands moves its children around, including ours. This
is so our daughter can play with the thing she actually rides in — an *inspiration*, not a
copy of any particular bike.

![The same bike from behind, showing the rear rack, the rider's foot studs and the tent windows](renders/assembled-rear-v2.png)

## Parts

**Five printed pieces, one plate.** The two wheels are different sizes — the front one is a
third smaller — but they come from one module at two diameters.

| Part | Qty | `part =` | File |
|---|---|---|---|
| Frame | 1 | `"frame"` | [parts/frame.scad](parts/frame.scad) |
| Cargo box | 1 | `"box"` | [parts/cargo-box.scad](parts/cargo-box.scad) |
| Rain tent | 1 | `"tent"` | [parts/rain-tent.scad](parts/rain-tent.scad) |
| Wheel | 2 | `"wheel_rear"`, `"wheel_front"` | [parts/wheel.scad](parts/wheel.scad) |

```
                      __________           Rain tent  x1
                      |          \         press-fits over the box rim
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
```

Open `lego-duplo-bakfiets.scad`, never a part file — the part files are `include`d and
render nothing on their own. Design notes, dimensions and the reasoning behind the shape
are in [docs/design.md](docs/design.md).

## Hardware (BOM)

| Qty | Item | Notes |
|-----|------|-------|
| 2 | **693ZZ** ball bearing, 3 x 8 x 4 mm | One per wheel. Any 3 x 8 x 4 shielded bearing works. |
| 2 | **M3 x 20** machine screw | **Socket cap head** — the counterbore is cut for one (5.5 mm head). 20 mm is the shortest this fork takes. |
| 2 | **M3 hex nut** | 5.5 mm across flats, 2.4 mm thick. Sits flush in a pocket in the left fork cheek, where it cannot spin. |

Nothing else: the box and the tent click and push on. How the bearing, the screw and the
fork work together is in [docs/wheel-mount.md](docs/wheel-mount.md).

### Who this is for

**This version is not an under-3 toy.** It has steel hardware in it: two M3 screws, two
nuts and two ball bearings, plus a 28 mm front wheel. Each of those fits inside the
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
| `part` | `"plate"` | What to render: `plate` lays all five pieces out flat ready to slice, `assembled` is the show-off view, or pick one piece on its own |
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
  hold a press fit.
- **No supports.** Every piece is modelled bottom-flat in print orientation. Two things
  need bridging rather than supports: the handlebar grips are 10 mm of horizontal bar each
  and print with some droop at the tips, and each wheel's bed-facing dish is a 1.5 mm-high
  ceiling that bridges in short spans. Make sure bridging is on.
- Print plate (`part = "plate"`, the default): 215.7 x 105.8 x 50.7 mm, all five pieces
- Orientation: as exported. Frame stands upright on its beam; box sits floor-down; tent
  prints **roof-down**, opening up; wheels lie flat, either face down.

Print the pieces in different colours — the plate layout keeps them separate, or export
each one on its own.

## Assembly

Per wheel: **1 bearing, 1 M3 x 20 screw, 1 M3 nut.** No spanner needed — the nut cannot
turn in its pocket.

1. **Press the bearing into the wheel.** It goes in from either face — the wheel is
   symmetric — and the lead-in cone guides it straight. Push it until it is centred, 4 mm
   below the face; a vice or a clamp with flat jaws is the easy way, pressing on the
   *outer* race only. It should be a firm push fit, not a hammer fit. Within about 0.3 mm
   matters: further off and the wheel ends up against one fork cheek once the screw is
   tight.
2. **Drop the nut into the hex pocket** on the outside of the left fork cheek. It sits
   flush and cannot turn.
3. **Hold the wheel between the fork cheeks** and push the screw through from the right.
   It passes cheek, collar, bearing, collar, cheek, and picks up the nut.
4. **Tighten until it stops.** The collars bottom out on the bearing's inner race and the
   wheel is then free to spin. If it binds, the screw is pulling the cheeks onto the
   wheel's faces rather than onto the race — check the bearing is centred in its seat.
5. Press the cargo box down onto the 2x2 deck studs.
6. Drop the rain tent over the box collar. The taper self-centres it.

Anything that does not fit: [docs/tuning.md](docs/tuning.md).

## Export

```sh
M=projects/lego-duplo-bakfiets/lego-duplo-bakfiets.scad

# all five pieces, laid out on the bed  ->  exports/lego-duplo-bakfiets.3mf
./scripts/export.sh $M

# one piece at a time; the part name lands in the filename
./scripts/export.sh $M 3mf -D 'part="frame"'
./scripts/export.sh $M 3mf -D 'part="box"'
./scripts/export.sh $M 3mf -D 'part="tent"'
./scripts/export.sh $M 3mf -D 'part="wheel_rear"'
./scripts/export.sh $M 3mf -D 'part="wheel_front"'
```

Set `part = "assembled"` in the OpenSCAD GUI to see the whole bike. Always export from
`lego-duplo-bakfiets.scad`: a `parts/*.scad` file renders nothing on its own.

The two images at the top are rendered by `./scripts/render.sh lego-duplo-bakfiets`
from the camera angles in [renders.conf](renders.conf) — reshoot them after a change that
alters the shape, bumping the `-v2` in the name if it is a new design version.

**No MakerWorld version.** This model needs [LEGO.scad](../../libs/README.md), which
MakerWorld's Parametric Model Maker does not bundle, so `scripts/makerworld.py` refuses it.
See [docs/makerworld-parametric.md](../../docs/makerworld-parametric.md).

## Status

- [x] Design
- [x] Test print — v1, snap-in wheels
- [ ] Test print — v2, bearing wheels
- [ ] Final

v1's snap-in wheel mount was not strong enough — the peg's petals had to flex past a barb
once and then hold forever, and the dropout neck had to yield exactly once. Both are gone:
the wheel is now bolted through a ball bearing. The renders above are v2. What is still
unknown about it is listed at the end of [docs/tuning.md](docs/tuning.md).

## Docs

| | |
|---|---|
| [docs/design.md](docs/design.md) | Why the bike is shaped the way it is, part by part, with the key dimensions |
| [docs/wheel-mount.md](docs/wheel-mount.md) | The bearing, the M3 axle and the clamped stack |
| [docs/parameters.md](docs/parameters.md) | Every parameter, public and private |
| [docs/tuning.md](docs/tuning.md) | Symptom → fix, and the open questions for the next test print |
