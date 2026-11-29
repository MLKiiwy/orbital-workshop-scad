# Research — Gridfinity planters, terrain systems, and the numbers

Date: 2026-11-29.

## 1. The Gridfinity standard, from our own library

Taken from [`libs/gridfinity-rebuilt-openscad/src/core/standard.scad`](../../libs/gridfinity-rebuilt-openscad/src/core/standard.scad)
(authoritative for us, since it is the code we will actually call):

```
GRID_DIMENSIONS_MM = [42, 42]      // one grid unit
BASE_HEIGHT        = 7             // one height unit (1U)
d_wall             = 0.95          // minimum wall thickness
MAGNET_HOLE_RADIUS = 6.5 / 2       // Ø 6.5 mm pocket, MAGNET_HEIGHT = 2 mm deep
REFINED_HOLE_RADIUS= 5.86 / 2      // press-fit variant, with 8 crush ribs
SCREW_HOLE_RADIUS  = 3 / 2         // M3
HOLE_DISTANCE_FROM_BOTTOM_EDGE = 4.8
d_hole_from_side   = 8
TOLLERANCE         = 0.02          // sliver-avoidance epsilon, not a fit clearance
```

The library header cites <https://gridfinity.xyz/specification/>. Files available:
`gridfinity-rebuilt-baseplate.scad`, `gridfinity-rebuilt-bins.scad`,
`gridfinity-rebuilt-lite.scad`, `gridfinity-spiral-vase.scad`, plus `src/core/`.

**`gridfinity-spiral-vase.scad` is the interesting one for plant pots**: vase-mode
(single-perimeter spiral) walls are the classic way to get a watertight printed container,
because there are no perimeter seams to leak through. Worth testing against "solid walls with
many perimeters" before deciding.

Also relevant: this repo's [docs/print-setup.md](../../docs/print-setup.md) defaults (H2D,
0.4 mm nozzle, PETG), and the fact that gridfinity-rebuilt **is bundled by MakerWorld's
Customizer** ([docs/makerworld-parametric.md](../../docs/makerworld-parametric.md)) — so a
customizable MakerWorld listing of the plate generator is realistic.

## 2. Gridfinity planters that already exist

### The inspiration: Gridfinity Modular Planter System (Hopper_Dropper)

<https://makerworld.com/fr/models/776514-gridfinity-modular-planter-system>

- Free. The base platform is **sized to hold a 5×5 Gridfinity baseplate**; the designer's
  stated aim was a stable setup.
- A print profile of about **27.2 hours** is listed.
- **Fixed size.** No parameterisation, no plate-to-plate joining, no scenery.

### A1 Mini Edition (same designer)

<https://makerworld.com/en/models/787382-gridfinity-modular-planter-a1-mini-edition>

- A smaller variant for compact build plates: a **modified 4×4** baseplate, with **locator
  pins on internal supports** to stop the baseplate shifting.
- Confirms the build-plate-size problem that a parametric generator removes entirely, and the
  locator-pin trick is worth copying.

### 2x2 Gridfinity Cachepot Planter (Tailor F. Glad)

<https://makerworld.com/en/models/1673438-2x2-gridfinity-cachepot-planter>

- Two parts: a **2×2×10U cachepot** and a **2U-high insert**. The insert "is meant to act like
  a 4 inch nursery pot" (≈ 100 mm) for drainage and airflow.
- Best for shallow-rooted plants (the listing suggests chives). ~**3 hours in PETG**.
- → Validates the cachepot-plus-insert approach and the PETG choice. Also a reminder that
  10U ≈ 70 mm of soil depth is shallow; deeper pots need more height units.

### IKEA ÅKERBÄR baseplate (Lowart Weegk)

<https://makerworld.com/en/models/1066075-ikea-akerbar-akerbar-gridfinity-for-plant-pots>

- Baseplate for the IKEA ÅKERBÄR greenhouse with **integrated drainage gaps**, prints without
  supports, ~4.7 h in PLA.
- → Precedent for drainage designed into the baseplate rather than into the pot.

### Plantfinity (Hands on Katie)

<https://makerworld.com/en/models/545108-plantfinity-plant-pot-for-multiboard-gridfinity>

- A pot with an integrated Gridfinity base, made to sit on a **Multiboard 3×3 Gridfinity
  shelf**. Holds pots up to roughly **105 mm high × 100 mm wide**.
- → Direct evidence that the Gridfinity + Multiboard combination is already used for plants,
  which also links this idea to [multiboard-diorama-system](../multiboard-diorama-system/).

### Generic baseplates

- [Gridfinity Baseplate 2x2](https://makerworld.com/en/models/2610973-gridfinity-baseplate-2x2-grid-organizer-base) —
  "compatible with Zack Freedman's open Gridfinity standard"; recommended 0.2 mm layers,
  10 % gyroid, PLA or PETG, no supports.
- [Gridfinity Modular Baseplates](https://printables.com/model/360046-gridfinity-modular-baseplates) (Printables,
  by Akio) — magnetic and M3 screw options; plenty of remixes.
- [jeffbarr/gridfinity-catalog](https://github.com/jeffbarr/gridfinity-catalog) — a catalogue
  of Gridfinity designs, useful for checking we are not rebuilding something.

## 3. Gridfinity-based terrain and diorama systems

- **[RPGfinity — Gridfinity Modular DnD System](https://makerworld.com/en/models/1288958-rpgfinity-gridfinity-modular-dnd-system)**:
  modular tabletop system on Gridfinity squares, "endlessly expandable by joining multiple
  baseplates together", floor bases swappable mid-game, and the listing recommends printing the
  floor base for transport and looks.
  → The closest structural precedent for what we want: a landscape built from Gridfinity plates.
  It is for D&D, not plants, and not parametric.
- **[Gridfinity Dungeon Kit for Tabletop RPGs](https://thangs.com/m/1072800)** (CC0hort Club):
  corner, wall and doorway pieces plus four floor tile designs. A commenter notes stacking is
  possible with a third-party 5×5 stackable baseplate, and another reports a 1×2 base **curled
  at the edges** — warping is a real risk on large thin plates, relevant to our tray floors.
- **[Asteroid Themed Mini Bases](https://www.myminifactory.com/object/3d-print-asteroid-themed-mini-bases-844017)**
  (GridForge): "fully modular… sci-fi asteroid-themed terrain", support-free FDM, 28–40 mm
  minis, and the base grid is shipped in **7 tolerances** so it fits different printers.
  → If a commercial set needs 7 tolerance variants, our single `clearance` parameter is a
  genuine advantage.
- **[Parametric Miniature Display with Multiconnect](https://makerworld.com/de/models/1620000-parametric-miniature-display-with-multiconnect)**:
  parametric modular display/tray system for minis, Multiboard + openGrid. Shows how well
  "parametric + standard interface" is received.
- Miniature storage on Gridfinity (e.g. [Printables 544769](https://www.printables.com/model/544769-miniatures-gridfinity-holders-for-storage-and-tran/comments),
  [Gridfinity Mini Storage System](https://makerworld.com/de/models/1402115-gridfinity-mini-storage-system)) —
  useful only for base-size references: they quote 27 mm holes for 25 mm/1" bases and 52 mm for
  50 mm/2" bases.

## 4. What this tells us

1. **Nobody has made the parametric, joinable windowsill planter.** Every existing planter is
   a fixed tray for a fixed baseplate size. That alone justifies the project.
2. **Terrain-on-Gridfinity is proven** (RPGfinity, Dungeon Kit, GridForge) — but always on a
   table, never combined with living plants.
3. **Water is the unsolved part.** None of the planter models discusses watertightness
   seriously; they rely on the nursery pot. We should either solve it properly (vase-mode
   walls, thick floors, a plug) or adopt the cachepot default honestly.
4. **Warping on big flat plates is a documented failure** — keep plates small and join them,
   which is our design direction anyway.
5. **PETG is the community default** for these, matching this repo's default material.

## 5. Still to find

- [ ] Does any "Gridfinity greenhouse" / self-watering Gridfinity pot exist? (Self-watering
      would be a strong second-phase feature: a reservoir layer under the plate.)
- [ ] Search Printables and Thangs specifically for "windowsill planter gridfinity" and the
      Dutch "vensterbank" — the Dutch-language maker scene may already have something.
- [ ] Check the licence of each model we take ideas from. We are not copying geometry, but the
      inspiration should be credited in the project README (our repo is CC BY-NC-SA, and
      MakerWorld models are usually CC too — several are NC, which is fine for us).
- [ ] Look up real nursery pot standards (Ø 6/8/10.5/12 cm are the common Dutch garden-centre
      sizes) and confirm against the pots we own.
