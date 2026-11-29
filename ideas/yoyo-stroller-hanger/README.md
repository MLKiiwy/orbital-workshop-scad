# YOYO Stroller Hanger

> A holder system for a folded Babyzen YOYO buggy: a **wall hanger** first, then a **bike
> rear-rack adapter** that uses the same cradle so the buggy rides behind you.

- **Status:** `research`
- **Created:** 2026-11-29
- **Updated:** 2026-11-29
- **Process:** 3D print (FDM)
- **Promoted to:** —

## What

One cradle, two mounts.

1. **Wall version (first).** A hanger that takes the folded YOYO and gets it off the hallway
   floor — hung on a wall, under a shelf or plank, or from a ceiling. Two or three screws,
   supports the folded buggy by its frame, and ideally keeps it from swinging into the paint.
2. **Bike version (second).** An adapter that bolts or clamps to the **rear luggage rack**
   (Dutch: *bagagedrager*) and accepts the same cradle, so the folded buggy travels on the
   bike instead of on your back.

The split that makes this a *system* rather than two models: a shared **cradle** (the part that
touches the buggy) and a swappable **mount interface** (wall plate / rack clamp). Same idea as
the Multiboard and Gridfinity ideas in this directory — one part keys into many bases.

## Why

- A folded YOYO in a hallway is in the way, and it is heavy enough (6.2 kg) that nobody
  bothers hanging it on a random hook.
- Taking the buggy *and* the bike is the normal Dutch combination: ride to the station, the
  park or grandma, then unfold the buggy. Carrying it on your shoulder while cycling is
  unpleasant and not safe.
- There are a couple of free wall mounts for YOYO *accessories* already, but (see *Competition*)
  nothing that handles the folded buggy on a bike rack, and nothing parametric.

## Concept

```
   cradle (touches the buggy)              mount interface
   ┌───────────────────────┐
   │  two frame saddles,   │   ──►  (a) wall plate: 2–3 screws, keyhole or straight holes
   │  soft-lined, with a   │   ──►  (b) rack clamp: U-bolts / printed clamps around 10–16 mm
   │  retaining strap or   │          rack tubes, 90–170 mm apart
   │  over-centre latch    │   ──►  (c) later: Multiboard / openGrid backer for the garage wall
   └───────────────────────┘
```

Parameters:

| Parameter | Why |
|-----------|-----|
| folded buggy width / depth / height | the cradle opening — measure ours, don't trust the spec sheet |
| frame tube diameter (and whether it is round or oval) | the saddle profile |
| saddle spacing | where on the folded frame the load is taken |
| `mount` (`wall`, `rack`, `multiboard`) | one generator, three bases |
| rack tube diameter (8–16 mm) and rack width (90–170 mm) | fit most racks, per commercial adapter ranges |
| screw size / hole pattern / keyhole | wall fixings we actually own |
| strap slot width (e.g. 25 mm webbing) | retention on the bike |
| wall thickness, rib count, `clearance` | strength vs filament |

## Standards and ecosystems

### The buggy — Babyzen YOYO / YOYO²

| Fact | Value | Source |
|------|-------|--------|
| Folded size | **52 × 44 × 18 cm** (520 × 440 × 180 mm) — consistent across reviews | *secondary (reviews)* |
| Mass, 6+ seat | **6.2 kg** (one table says 6.1 kg) | *secondary* |
| Mass with 0+ newborn pack | 6.6 kg; with bassinet 8.1 kg | *secondary* |
| Frame width | 44 cm, "very slimline" chassis | *secondary* |
| Frame material | aluminium alloy (plus stainless steel and glass-fibre-reinforced plastics) | *secondary* |
| **Frame / handlebar tube diameter** | **not published anywhere found** | **must measure** |

Note which YOYO we have (YOYO+, YOYO² or the newer YOYO³) — the folded dimensions differ
slightly between generations, and the whole design hangs off those numbers.

### The bike — rear luggage rack

There is **no single standard**; design for a range, which is what the commercial adapters do:

| Adapter | Tube range | Rack width range | Load |
|---------|-----------|------------------|------|
| Basil MIK Carrier Plate | 8–16 mm | 100–170 mm | 15 kg max, or the rack's limit if lower |
| Topeak Omni QuickTrack (TA2406) | 10–12 mm | 90–120 mm | — |
| Topeak Omni QuickTrack Large (TA3001) | 12–16 mm | 120–160 mm | — |
| NEWRACK UNI AVS | — | 90–135 mm (X-Wide 125–165 mm) | — |

A 10 mm round tube with ~90–120 mm spacing is the common Dutch case. **MIK**, **MIK-HD** and
**AVS** are proprietary quick-release interfaces; there is at least one fully 3D-printed MIK /
MIK-HD adapter plate shown on YouTube, so copying the interface is feasible — but reproducing a
proprietary plate is a licensing and liability question. Cleanest route: **clamp directly to the
rack tubes** and ignore MIK/AVS entirely, with a MIK-compatible variant only as a later option.

## Libraries

| Need | Library | Notes |
|------|---------|-------|
| Saddles, clamps, ribs, rounding, screw holes | **BOSL2** | already in [`libs/`](../../libs/); `rounding.scad`, `screws.scad` |
| Tube-clamp geometry | **BOSL2** | hinged/split clamps are straightforward with `cyl()` + `diff()` |
| M-size bolts / nuts for the clamp | **threads-scad** or BOSL2 `screws.scad` | M5 or M6 U-bolts likely |
| Bike-part mock-ups for fit checks | **NopSCADlib** | **GPL-3.0**, needs explicit OK and makes the project GPL — probably not worth it; a tube is a cylinder |

## Competition

Full notes: [research-competition.md](research-competition.md). Summary:

| What exists | What it does | Gap |
|-------------|--------------|-----|
| [YOYO BABYZEN Stroller Accessories Wall Mount](https://makerworld.com/en/models/1412202-yoyo-babyzen-stroller-accessories-wall-mount) (Nautilus Forge, free, May 2025; also on Printables as a wall/ceiling hanger) | "can be used with 2 screw to hang the yoyo stroller accessory to a wall or under a plank"; 0.2 mm, 4 walls, 15 % infill, ~57 min, ~21 g PLA | Small hook for **accessories**, not sized to the folded buggy; fixed geometry; wall only |
| [Stroller Hanger](https://www.printables.com/model/821038-stroller-hanger) (TheFallenOak) | printed storage hanger for on-the-go use | Generic, not YOYO-specific, not a system |
| [Hook for Babyzen YoYo](https://makerworld.com/en/collections/14367793-stroller) / [YOYO extension](https://makerworld.com/en/models/542192-babyzen-yoyo-extension-for-stroller) | small YOYO add-ons | Not hangers |
| [Bike rear rack hooks](https://www.printables.com/model/399287-bike-rear-rack-hooks) | hooks for a **10 mm** rack tube, folding-bike compatible | Explicitly "light loads like backpacks" — not 6 kg of buggy |
| [Fully 3D Printed MIK / MIK-HD adapter plate](https://www.youtube.com/watch?v=pMLB_F95nHk) | printed rack interface plate | Proves printed rack interfaces work; not a stroller carrier |
| Commercial | MIK / AVS / Topeak / Racktime adapter plates and trunk bags | No stroller carrier; the 15 kg plate limit is the useful number |

**No printable (or commercial) carrier for a folded buggy on a bike rack was found.** The wall
side is lightly served by one small accessory hook. So: the wall version is a better-executed
version of something that exists; the bike version is new.

## Hardware (BOM sketch)

| Qty | Item | Notes |
|-----|------|-------|
| 2–3 | Wall screws + plugs sized to the wall type | plasterboard needs proper anchors for 6+ kg |
| 2–4 | M5 or M6 U-bolts, or printed split clamps + bolts | rack clamping |
| 1 | 25 mm webbing strap with a cam or side-release buckle | retention on the bike — **not optional** |
| opt. | TPU or EVA foam lining, or self-adhesive felt | protect the buggy frame and stop rattles |
| opt. | Ø 6 × 2 mm magnets / rubber bumper | stop the hung buggy swinging into the wall |

## Open questions

- [ ] **Which YOYO generation do we have, and what are its *measured* folded dimensions and
      frame tube profile?** Everything else depends on this.
- [ ] Where does the folded buggy actually want to be supported? It must not hang on the fabric
      or on a moving joint — find two rigid frame tubes.
- [ ] **Bike safety.** 6.2 kg high up behind the saddle changes the handling, and Dutch rules
      require the rear light and red reflector to stay visible and the load not to stick out
      unsafely. Does the buggy go **flat on the rack** (low, stable, blocks the light) or
      **upright against a rear basket/frame** (visible, higher centre of gravity)? Decide before
      modelling, and state a clear "this is not certified" caveat in the project README.
- [ ] What is our rack's actual rated load and tube diameter/spacing? (Many Dutch racks are
      rated 25 kg, commercial adapter plates cap at 15 kg.)
- [ ] Vibration: printed clamps on a bike rack work loose. Nyloc nuts, a rubber interlayer,
      and a visual check for cracks after the first ride.
- [ ] Does the bike version need to be quick-release (on/off in seconds, left on the bike when
      not in use) or is a bolted-on permanent clamp fine?
- [ ] PETG vs ASA: a bike part lives outdoors in UV and frost. PETG is the repo default; ASA or
      PA-CF would be better for the clamp, worse to print.
- [ ] Is a Multiboard-backed garage version worth it later? (Shares work with
      [multiboard-diorama-system](../multiboard-diorama-system/)'s connector research.)

## Next steps

1. Measure the folded buggy: overall box, the two candidate support tubes, their diameter,
   their spacing, and where the centre of mass sits. Photos and a dimension sketch into `refs/`.
2. Measure the bike rack: tube diameter, inner/outer width, usable length, rated load, and where
   the light and reflector are.
3. **Wall version first**, as requested: cradle + wall plate, printed in PETG, hung and
   load-tested with the real buggy for a week (check creep at the screw bosses).
4. Then the rack clamp against the same cradle interface, with a strap, tested on a short ride
   over cobbles before anything longer.
5. Promote to `projects/yoyo-stroller-hanger/` with one `.scad` per mount plus a shared cradle
   module, once the wall version is proven.

## Research notes

- [research-competition.md](research-competition.md) — existing YOYO hangers, bike rack mounting
  interfaces and their dimension ranges, plus the load numbers.
