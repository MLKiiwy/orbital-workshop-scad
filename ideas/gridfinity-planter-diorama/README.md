# Gridfinity Planter Diorama

> A parametric Gridfinity windowsill planter **and** diorama system: baseplates that clip
> together into any shape, plant bins, and scenery tiles for figurines — a jungle or desert
> you build up over time.

- **Status:** `research`
- **Created:** 2026-11-29
- **Updated:** 2026-11-29
- **Process:** 3D print (FDM)
- **Promoted to:** —

## What

Inspired by the [Gridfinity Modular Planter System](https://makerworld.com/fr/models/776514-gridfinity-modular-planter-system)
(MakerWorld 776514), but taken further in the direction we actually want:

1. **Parametric baseplates**, sized in Gridfinity units, shaped to the **vensterbank**
   (Dutch: windowsill) — any X × Y, with a watertight tray floor and a drainage channel.
2. **Plate-to-plate joining**, so several plates make one continuous landscape along a long
   sill, or turn a corner, without one giant unprintable print.
3. **Plant bins** — Gridfinity-footprint pots: cachepot style (a nursery pot drops in) and
   direct-planting style (with drainage into the tray).
4. **Diorama elements** on the same grid: figurine sockets, rock and dune tiles, a path, a
   bridge, a water feature, a mini greenhouse frame — so the sill is not just pots but a
   scene the plants grow through.

The point is that the planter and the diorama are the *same system*: anything with a
Gridfinity base goes anywhere on any plate.

## Why

- A **vensterbank** is prime plant real estate and always a mess: pots of mismatched sizes,
  water rings on the sill, nothing can be moved without moving everything.
- Gridfinity already solves "modular footprint with a standard base". It is also the standard
  we already have tooling for in this repo
  ([gridfinity-rebuilt-openscad](../../libs/gridfinity-rebuilt-openscad/)).
- The inspiration model is a **fixed-size tray that holds a 5×5 baseplate** — one shape, one
  size, 27.2 h print. Our sill is not 5×5, and nobody's is. Parametric + joinable is the
  obvious missing half.
- Adding scenery turns a plant shelf into something the kids will keep rearranging, which is
  the real goal: a slowly growing jungle/desert diorama with plants in it.

## Concept

```
 vensterbank
 ┌───────────────────────────────────────────────────────────────┐
 │ plate A (4×2)  ══clip══  plate B (4×2)  ══clip══  plate C     │
 │  ┌────┬────┐              ┌────┐  ┌────┐           ┌────┐     │
 │  │pot │pot │              │rock│  │fig.│           │pond│     │
 │  └────┴────┘              └────┘  └────┘           └────┘     │
 │  └ drainage channel ─────────────────────────────────────┘    │
 └───────────────────────────────────────────────────────────────┘
       42 mm grid · 7 mm height units · watertight tray floor
```

Parameters:

| Parameter | Why |
|-----------|-----|
| plate size in grid units (X, Y) | fit the sill, fit the build plate |
| tray depth (in height units) | how much spilt water it holds |
| join type (`dovetail`, `pin`, `magnet`, `none`) and edge (`N/E/S/W`) | compose long runs and corners |
| drainage: channel, sump position, plug | empty the tray without lifting it |
| bin type (`cachepot`, `planter`, `socket`, `terrain`) | one generator, many parts |
| bin footprint (X × Y) and height units | match real nursery pots (Ø 60/80/105/120 mm) |
| wall thickness, bottom thickness | watertightness vs filament |
| `clearance` | bin-in-baseplate fit on our printer |
| theme (`jungle`, `desert`) | which terrain tiles and textures |

## Standards and ecosystems

Gridfinity (Zack Freedman's open standard), as encoded in the library already in this repo —
[`libs/gridfinity-rebuilt-openscad/src/core/standard.scad`](../../libs/gridfinity-rebuilt-openscad/src/core/standard.scad):

| Fact | Value | Source |
|------|-------|--------|
| Grid | `GRID_DIMENSIONS_MM = [42, 42]` — 42 × 42 mm per unit | *library source* |
| Height unit | `BASE_HEIGHT = 7` — 7 mm per unit (1U) | *library source* |
| Magnet pocket | radius 6.5/2 mm, 2 mm deep (refined variant 5.86/2, press-fit crush ribs) | *library source* |
| Screw hole | radius 3/2 mm (M3), 4.8 mm from the bottom edge, 8 mm from the side | *library source* |
| Minimum wall | `d_wall = 0.95` mm | *library source* |
| Spec reference | <https://gridfinity.xyz/specification/> | *official* |

The library gives us baseplates (`gridfinity-rebuilt-baseplate.scad`), bins
(`gridfinity-rebuilt-bins.scad`), a lite/thin-wall variant and a spiral-vase variant — the
last one is interesting for pots, since vase mode is how you get a thin watertight wall.

To measure before modelling: the **vensterbank depth and length** (and whether the sill is
level — many Dutch sills slope slightly), and the real diameters of the nursery pots we plan
to drop in.

## Libraries

| Need | Library | Notes |
|------|---------|-------|
| Baseplates, bins, the Gridfinity profile | **gridfinity-rebuilt-openscad** | already in [`libs/`](../../libs/); `use <../../libs/gridfinity-rebuilt-openscad/src/core/bin.scad>` + `standard.scad`. Also **bundled by MakerWorld's Customizer**, so a customizable listing is possible. |
| Joins, rounding, textures, organic rock shapes | **BOSL2** | `rounding.scad`, `distributors`, and the texture/`vnf` tooling for terrain surfaces |
| Rock / dune profiles with per-vertex radii | **Round-Anything** | if BOSL2 rounding gets awkward on 2D terrain outlines |
| Figurine compatibility | **LEGO.scad** | if the figurine sockets should take DUPLO/LEGO figures — we already have a DUPLO project in this repo |

All four are MakerWorld-safe except LEGO.scad and Round-Anything (not bundled) — keep those
out of anything destined for the Customizer, or inline them.

## Competition

Details and links in [research-competition.md](research-competition.md). Summary:

| Model | What it does | What it does not |
|-------|--------------|------------------|
| [Gridfinity Modular Planter System](https://makerworld.com/fr/models/776514-gridfinity-modular-planter-system) (the inspiration) | Tray whose base platform holds a **5×5** Gridfinity baseplate; stable, well-liked; ~27.2 h print | one fixed size, not parametric, plates don't join, no scenery |
| [A1 Mini Edition](https://makerworld.com/en/models/787382-gridfinity-modular-planter-a1-mini-edition) | same designer, **4×4** for small build plates, adds locator pins on internal supports | still fixed-size |
| [2x2 Gridfinity Cachepot Planter](https://makerworld.com/en/models/1673438-2x2-gridfinity-cachepot-planter) | 2×2 cachepot + a 2U insert acting like a 100 mm (4") nursery pot for drainage/airflow; ~3 h in PETG | single size, no plate, no system |
| [IKEA ÅKERBÄR gridfinity baseplate](https://makerworld.com/en/models/1066075-ikea-akerbar-akerbar-gridfinity-for-plant-pots) | baseplate with integrated drainage gaps, support-free, sized to that greenhouse | tied to one IKEA product |
| [Plantfinity](https://makerworld.com/en/models/545108-plantfinity-plant-pot-for-multiboard-gridfinity) | pot with a Gridfinity base for a Multiboard 3×3 shelf; takes pots ≤ ~105 mm high, ~100 mm wide | wall-mounted pot, not a landscape |
| [RPGfinity](https://makerworld.com/en/models/1288958-rpgfinity-gridfinity-modular-dnd-system) / [Gridfinity Dungeon Kit](https://thangs.com/m/1072800) | modular tabletop terrain on Gridfinity, "endlessly expandable by joining multiple baseplates" | terrain only, no plants, no water handling |

**Differentiator:** the only system that is (a) fully parametric to a real windowsill,
(b) joinable plate-to-plate into a long or cornered run, (c) water-handling by design, and
(d) planter *and* diorama on one grid. Each half exists; the combination does not.

Note the overlap with [multiboard-diorama-system](../multiboard-diorama-system/): both are
"grid standard + diorama". Shared vocabulary (prop modules, terrain textures, figurine
sockets) should be written once and reused — a candidate for `libs/common/`.

## Hardware (BOM sketch)

| Qty | Item | Notes |
|-----|------|-------|
| n | Nursery pots Ø 60 / 80 / 105 / 120 mm | measure the real ones before fixing the cachepot sizes |
| opt. | Ø 6 × 2 mm magnets | Gridfinity's standard pocket — holds plates to each other or to a metal sill |
| opt. | M3 screws | the standard baseplate screw option |
| opt. | Silicone sealant / a rubber plug | for the drain sump, if printed walls leak |
| — | Potting soil, gravel, moss, small figurines | the actual diorama |

## Open questions

- [ ] **Watertightness.** Will a PETG baseplate tray hold standing water long-term, and at
      what wall/bottom thickness? Vase-mode pots, or solid walls with extra perimeters?
      Test a small tray and leave it full for a week.
- [ ] **Drainage philosophy.** Drain into the tray (pretty, risks root rot and smell), or
      cachepot with a removable nursery pot (practical, less of a continuous landscape)?
      Probably: support both, default to cachepot.
- [ ] Sill dimensions and slope — measure. Does the plate need adjustable feet to sit level?
- [ ] Join geometry: printed dovetails are fragile in PETG at 42 mm pitch; magnets may be
      better, and Gridfinity's magnet pockets are already there.
- [ ] UV. A south window will bleach and embrittle PLA fast. PETG is better but not great —
      say so in the README, and consider ASA for the long term.
- [ ] Weight: wet soil is ~1.5 kg/litre. What does a full 4×2 plate weigh, and can the sill
      and the joins take it?
- [ ] Scale for the diorama: DUPLO figures (~50 mm), LEGO minifigs (~40 mm), or 28 mm
      wargame minis? That decides socket sizes and terrain proportions.
- [ ] Is a 42 mm square grid actually right for terrain, or does the scenery want to read as
      organic (hidden grid, irregular top surfaces)? Probably: grid underneath, organic on top.

## Next steps

1. Measure the vensterbank (length, depth, slope) and the nursery pots we own; record in
   `refs/`.
2. Print a 2×2 test tray in PETG at two wall thicknesses and leak-test both for a week.
3. Prototype the join: magnets vs printed dovetail, on two 2×2 plates.
4. Write the plate generator first (it unblocks everything else), then one cachepot bin, then
   one terrain tile.
5. Promote to `projects/gridfinity-planter-diorama/` once the plate and one bin print well;
   split per file (plate, bins, terrain) since this will outgrow one `.scad`.

## Research notes

- [research-competition.md](research-competition.md) — existing Gridfinity planters, terrain
  systems and what each one leaves open; plus the Gridfinity numbers taken from our library.
