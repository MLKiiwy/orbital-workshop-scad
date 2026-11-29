# Research — YOYO buggy hangers and bike rack mounting

Date: 2026-11-29. Facts are marked *official* (manufacturer), *secondary* (reviews, retailers),
*community* (maker listings) or *to measure*.

## 1. The buggy: Babyzen YOYO / YOYO²

Numbers agreed across nine independent reviews (*secondary* — Babyzen's own spec sheet was not
read, and would be the better source):

| Fact | Value |
|------|-------|
| Folded | **52 × 44 × 18 cm** (≈ 20.5 × 17.3 × 7.1 in) |
| Mass (6+ seat) | **6.2 kg** (one comparison table says 6.1 kg) |
| Mass (0+ newborn pack) | 6.6 kg |
| Mass (with bassinet) | 8.1 kg |
| Frame width | 44 cm — "very slimline frame" |
| Materials | aluminium alloy, stainless steel, glass-fibre-reinforced technical plastics |
| Folding | the bassinet must be removed to fold; with the newborn pack or the 6+ seat it folds in place |

Sources: [Wanderlust Chloe review](https://www.wanderlustchloe.com/babyzen-yoyo2-review/),
[Strollberry specs](https://strollberry.com/strollers/babyzen-yoyo-2-2/),
[MadeForMums](https://www.madeformums.com/reviews/babyzen-yoyo2-pushchair-review/),
[Mother&Baby](https://www.motherandbaby.com/reviews/pushchairs-buggies-strollers/babyzen-yoyo-lightweight-pushchair-review/).

**Not published anywhere found: the frame or handlebar tube diameter.** No review gives it. So:
*to measure* with calipers on our own buggy, along with whether the tubes are round or oval
(YOYO frames look oval/profiled in places, which matters for a saddle profile).

Also *to measure*: which generation we own (YOYO+, YOYO², YOYO³) — folded dimensions shifted
between generations, and a hanger built to the wrong one will be loose or won't close.

## 2. Existing YOYO hangers

### YOYO BABYZEN Stroller Accessories Wall Mount — the only direct hit

<https://makerworld.com/en/models/1412202-yoyo-babyzen-stroller-accessories-wall-mount>
(Nautilus Forge, free). Mirrored at [3dgo](https://3dgo.app/models/makerworld/1412202), which
dates it to **2025-05-13**. The same design appears on Printables as *"YOYO BABYZEN stroller
Accessories wall/ceiling hanger"*.

- Designer's description: it "can be used with 2 screw to hang the yoyo stroller accessory to a
  wall or under a plank".
- Print profile: **0.2 mm layers, 4 walls, 15 % infill, ~57 min, ~21 g PLA**, one plate.
- No ratings or reviews found.
- **It is for the stroller *accessories*** (the bag/board add-ons), not for the folded buggy, and
  21 g of PLA is not a part that carries 6.2 kg. Fixed geometry, wall/plank only.

→ Conclusion: the wall niche is *touched* but not *served*. A proper cradle sized to the folded
buggy, in PETG, with a sane load path, is a clear improvement rather than a duplicate.

### Other YOYO / stroller parts

- [Stroller Hanger](https://www.printables.com/model/821038-stroller-hanger) (TheFallenOak) —
  printed "storage for on-the-go use"; generic, not YOYO-specific, not a wall system.
- [Babyzen Yoyo: Extension for Stroller](https://makerworld.com/en/models/542192-babyzen-yoyo-extension-for-stroller)
  and a "Hook for Babyzen YoYo" in the [MakerWorld stroller collection](https://makerworld.com/en/collections/14367793-stroller)
  — small add-ons, not hangers.
- The [`strollerhook` tag on Printables](https://www.printables.com/tag/strollerhook) and
  [STLFinder's babyzen yoyo results](https://www.stlfinder.com/3dmodels/babyzen-yoyo/) are worth
  a second pass later; both are mostly hooks to hang *bags on* strollers, which is the opposite
  problem.

## 3. Bike rear-rack mounting

### No stroller carrier exists

Searched for printable or commercial carriers for a folded buggy on a rear rack: **nothing**.
The closest printable results are light mounts, rack adapter brackets for frames with a single
mounting hole, and bag hooks:

- [Bike rear rack hooks](https://www.printables.com/model/399287-bike-rear-rack-hooks) (Earl
  Siachongco) — sized for a **10 mm** rack tube, folding-bike compatible, and explicitly for
  "light loads like backpacks". Useful as a reference for the tube saddle geometry, useless as a
  load-bearing precedent.
- [Btwin Elops 900 Rack Folding Bike Adapter](https://cults3d.com/en/3d-model/gadget/cargo-utility-adapters)
  — a front-rack adapter listed as "can carry 10KG loads". The only printed-rack-part load claim
  found, and it is a vendor-style claim with no test behind it.
- [Fully 3D Printed Rear Bike Rack Adapter Plate for MIK and MIK-HD Racks](https://www.youtube.com/watch?v=pMLB_F95nHk)
  (YouTube) — demonstrates that the proprietary MIK/MIK-HD interface can be printed. Not read in
  detail; worth watching before deciding on a MIK variant.
- [Rear Bike Rack Adapter](https://makerworld.com/en/models/2713518-rear-bike-rack-adapter) —
  for frames with only one rear mounting hole; unrelated but shows the genre.
- [Rear carrier rack for a folding bicycle](https://patents.justia.com/patent/7341270) — patent,
  background reading only.

### Rack interface dimensions (*official*, from the adapter makers)

There is **no single rack-tube standard**. The commercial adapters' fit ranges are the practical
design envelope:

| Adapter | Tube diameter | Rack width | Load |
|---------|---------------|-----------|------|
| [Basil MIK Carrier Plate](https://voltbikes.co.uk/accessories/bags-storage/mik-carrier-plate) | **8–16 mm** | **100–170 mm** | **15 kg max**, or the rack's own limit if lower |
| [Topeak Omni QuickTrack Adapter (TA2406)](https://www.topeak.com/us/en/product/1323-OMNI-QUICKTRACK-ADAPTER) | 10–12 mm | 90–120 mm | — |
| Topeak Omni QuickTrack Large (TA3001) | 12–16 mm | 120–160 mm | — |
| [NEWRACK UNI AVS Adapter](https://harobikes.com/products/newrack-uni-avs-adapter) | — | 90–135 mm (X-Wide 125–165 mm) | — |
| A third-party listing | 10 mm | 90–120 mm | — |

Caveats worth keeping: [REI's listing](https://www.rei.com/product/248408/topeak-omni-quicktrack-adapter-large)
for the Large Topeak repeated the standard version's tube range, which a reviewer flagged as an
error — trust the manufacturer page. And a "MIK" label does not mean every MIK accessory fits
every rack ([Basil adapter guide](https://blog.sherwoodebikes.ca/post/basil-adapter-guide-how-a-mik-adapter-plate-works-with-bike-racks)).

**Design conclusion:** clamp to the tubes with a parametric split clamp covering 8–16 mm and
90–170 mm, and treat MIK/AVS compatibility as an optional later variant. That avoids copying a
proprietary interface and fits far more bikes.

### Load reality check

- A commercial 15 kg plate limit vs a 6.2 kg buggy leaves a 2.4× margin **before** dynamic loads.
  A bike rack over a cobbled Dutch street sees several g of vertical acceleration, so the static
  margin is the wrong number to design to — the clamp and the strap matter more than the cradle.
- Dutch rules: the rear light and red reflector must stay visible, and a load must not project
  unsafely. A 52 × 44 cm object on a rack will cover a rack-mounted light → plan for either an
  upright orientation or a relocated light.
- Nothing here is certified and nothing should claim to be. The project README must say so, and
  the strap must be presented as required, not optional.

## 4. Still to find

- [ ] Babyzen's official spec sheet (dimensions and, ideally, a frame drawing).
- [ ] Watch the printed MIK/MIK-HD adapter video; note whether the author published dimensions.
- [ ] Search in Dutch — *"bagagedrager buggy meenemen"*, *"kinderwagen op bagagedrager"* — the
      Dutch cycling scene may have a commercial strap-based solution we have not seen.
- [ ] Check whether YOYO sells an official travel bag with straps; its geometry would tell us
      where Babyzen themselves think the buggy can be gripped.
- [ ] Our own rack's rated load (usually stamped or in the bike's manual).
