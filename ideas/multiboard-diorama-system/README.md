# Multiboard Diorama System

> A Multiboard-mounted diorama kit — starting with ceiling / sloped-ceiling "in-flight"
> and space scenes: sky or starfield face plates, line hooks and clip-on props.

- **Status:** `research`
- **Created:** 2026-11-29
- **Updated:** 2026-11-29
- **Process:** 3D print (FDM)
- **Promoted to:** —

## What

An extension of the [Multiboard / MultiBuild](https://multibuild.io) system that turns a
mounted board into a diorama. First specialisation: **hanging / suspended scenes** —
models (planes, rockets, spacecraft, birds) hanging on nylon line under a ceiling or a
sloped ceiling.

Parts of the kit:

1. **Face plates** — flat plates that clip onto the front of a Multiboard core tile and
   hide it. Two finishes to start: *cosmos* (dark, pierced with small holes for stars) and
   *sky* (light blue, solid). Sized in MU and also in hexagon variants of several sizes, so
   a wall or ceiling can be tiled in an irregular, organic outline instead of a rectangle.
2. **Line hooks** — a Multiboard-connected hook that holds nylon monofilament, with a way
   to adjust and lock the line length without re-tying knots (cleat, cam or a friction drum).
3. **Props** — clip-on scenery that reads as "space" or "sky": half-spheres (planet, moon,
   sun, satellite), lumpy asteroids, cloud shapes, maybe a ring planet. Mounted either flush
   on a face plate or standing off it on a short post, so they float at different depths.
4. **Backing-plate adapters** — the pieces that make 1–3 attach to the tile the way the
   Multiboard ecosystem expects (snaps into the large "Multiholes", threads into the small
   holes, or a Multipoint/Multiconnect backer).

Because everything keys off the Multiboard grid, the scene is modular: re-arrange the plates
and props without touching the ceiling.

## Why

- Hanging models from a ceiling normally means tacks, random hooks and knots — nothing is
  re-arrangeable, and the ceiling ends up full of holes.
- A Multiboard tile is already a strong, re-configurable, ceiling-mountable grid. It is just
  ugly, and nobody has built a *decorative* layer for it.
- A kid's room with planes and rockets overhead (and a starfield behind them) is a nice,
  obviously useful first scene, and it generalises later to other dioramas (terrain, city,
  undersea) using the same plate + prop + connector vocabulary.

## Concept

```
ceiling  ─── Multiboard core tile (25 mm grid)
              │  snap / thread / Multipoint backer
              ├── face plate   (cosmos: dark + star holes · sky: light blue)
              ├── line hook    + nylon line ──► hanging model
              └── prop         (half-sphere planet, sun, asteroid, cloud) on a stand-off post
```

Parametric from the start:

| Parameter | Why |
|-----------|-----|
| plate shape (`square`, `hex`) and size in MU | adapt to any tile layout |
| plate thickness | stiffness vs filament, multi-colour star layer |
| star hole diameter / count / seed | random but reproducible starfield |
| connector type (`snap`, `small_thread`, `multipoint`, `multiconnect`) | ecosystem compatibility |
| hook rating, line diameter, stand-off length | load and depth of field |
| prop diameter, prop type | planet vs asteroid vs cloud |
| `clearance` | fit into Multiboard holes on our printer |

## Standards and ecosystems

Numbers below are from the official MultiBuild docs; the full notes and the gaps are in
[research-multiboard-system.md](research-multiboard-system.md).

| Fact | Value | Source |
|------|-------|--------|
| MU (Multi Unit) | 25 mm — the Multiboard tile grid | *official* |
| CU (Cell Unit) | 50 mm; 2×2 MU = 1×1 CU (MultiBin) | *official* |
| Hole classes | Small holes (peg clicks, small threads) and large holes / "Multiholes" (snaps, large threads); all holes threaded | *official* |
| Snap types | Regular (symmetrical), Moderate Weight Bearing (one direction, inserted at an angle), Heavy Weight Bearing — **heavy only works on tiles offset from the surface** | *official* |
| Offset snap mount (DS part A) | creates a 6.25 mm offset from the surface, has a wall screw hole | *official* |
| Multipoint (now "Fix-Points") | Lite Multipoint is 1 mm thinner than Regular | *official* |
| Design tolerance | most parts designed with 0.25 mm tolerance, surfaces kept near 45° | *official* |
| Print settings | 3 perimeters, 0.20 mm layers, 15 % infill, no supports, 0.4 mm nozzle | *official* |
| Backing board (wall) | 12 mm MDF (18 mm for heavy loads), 40–60 mm screws, spaced 300–400 mm | *official* |
| 8×8 MU tile | 3 h 16 min, 80.55 g (X1C, PLA Basic) | *official* |

**Not published**: tile thickness, hole diameters, snap and thread dimensions. Those have to
come from a library's source (BOSL2-based community generators already encode them) or from
measuring a printed tile. **Also not documented**: ceiling mounting — the official mounting
guide covers wall, desk and free-standing only, even though multiboard.io advertises ceiling
use. Overhead load is our problem to solve (see Open questions).

## Libraries

| Need | Candidate | License | Notes |
|------|-----------|---------|-------|
| Multiconnect / Multipoint backers, snap connectors | [AndyLevesque/QuackWorks](https://github.com/AndyLevesque/QuackWorks) | **CC BY-NC-SA 4.0** — same as this repo | `Modules/multiconnectSlotDesignBOSL.scad`, `Modules/snapConnector.scad`, `Modules/pushFitConnector.scad`, `Modules/multiconnectGenerator.scad`. Depends on BOSL2 and wants an OpenSCAD **dev** build. The de-facto reference implementation (★252). |
| Multiboard tile / parts geometry | [haliphax/multiboard-openscad](https://github.com/haliphax/multiboard-openscad) | MIT | Small, BOSL2-based, `std.scad` + `parts/`. Unproven (★0) but permissive. |
| Tile generation (stacked tiles) | [asciipip/multiboard-parametric-stacked](https://github.com/asciipip/multiboard-parametric-stacked) | to check | Generates tiles themselves; only needed if we ever ship tiles. |
| Everything else (hex grids, rounding, spheres, threads) | BOSL2 in [`libs/`](../../libs/) | BSD-2 | Already here. |

Decision to make: adopt QuackWorks as a submodule (license matches ours exactly, and
NC-SA propagates fine), or re-implement only the connector we need from measurements.
`dennisleexyz/multiboard-openscad` has **no license** → unusable.

MakerWorld's Customizer only bundles BOSL2, threads-scad and gridfinity-rebuilt, so a
MakerWorld-customizable version of this project must inline whatever connector code it uses.

## Competition

Searched MakerWorld, Printables, Thangs and the open web (details and links in
[research-competition.md](research-competition.md)).

- **Nothing found that combines Multiboard + diorama + hanging/ceiling.** That is the gap.
- Closest in the Multiboard world: *Parametric Miniature Display with Multiconnect*
  (MakerWorld 1620000) — parametric display trays for minis, Multiboard and openGrid, but
  shelves, not scenery; *Multiboard round display shelves*; and plain Multiconnect mounts.
- Closest for hanging: *RC Plane Ceiling Hangars / Hooks* (MakerWorld 785376) and an Etsy
  LEGO-brick-styled ceiling bracket — single hooks, no system, no scenery, and reviewers
  report them failing on heavier models.
- Closest for dioramas: Printables *Diorama display board* (117458), Unchained Games'
  printable scenic displays, and themed diorama sets — all tabletop bases, none modular.
- Gridfinity/tabletop terrain systems (RPGfinity, Gridfinity Dungeon Kit, GridForge asteroid
  bases) prove that grid-standard-based modular scenery sells, on a *horizontal* grid.

**Differentiator:** a vertical/overhead diorama layer on a standard that is already on
people's walls and ceilings, parametric (any plate shape, any starfield), with proper
nylon-line hardware instead of a thumbtack.

## Hardware (BOM sketch)

| Qty | Item | Notes |
|-----|------|-------|
| n | Multiboard core tiles | printed from the official files, or bought |
| n | Multiboard snaps / threads | per face plate and hook |
| 1 roll | Nylon monofilament line, 0.2–0.5 mm | invisible; load rating to check against model mass |
| n | Ceiling fixings | depends on ceiling type — plasterboard anchors vs joist screws |
| opt. | 12 mm MDF backing board | if we go for a continuous ceiling plane |
| opt. | Glow-in-the-dark or translucent filament | stars that actually glow |

## Open questions

- [ ] **Overhead safety.** What does a 3D-printed snap hold, hanging *downwards*, long term
      (creep in PLA/PETG)? Heavy-bearing snaps need offset tiles — does the ceiling case
      always need the 6.25 mm offset mount? Define a conservative stated limit per hook.
- [ ] Tile thickness and hole geometry: take from a library, or measure a printed tile?
- [ ] Sloped-ceiling case: do plates need a gravity-aware prop angle so planets hang level?
- [ ] Face plate colour: multi-material (dark plate + white star layer) or painted / backlit?
- [ ] Starfield: random holes, or real constellations from a star catalogue?
- [ ] Does the face plate clip to the *tile* or sandwich under the snaps that hold it up?
- [ ] License knock-on if we adopt QuackWorks (NC-SA → fine) vs haliphax (MIT → simpler).

## Next steps

1. Print one official 8×8 MU tile and a couple of snaps; **measure** hole diameters, tile
   thickness and the real fit tolerance on the H2D with PETG.
2. Pull-test a snap + hook hanging downwards; record the mass at which it fails and divide.
3. Decide the connector library (QuackWorks vs haliphax vs our own) and add it to
   [`libs/`](../../libs/) + the root README Libraries table.
4. Prototype the smallest useful slice: one square face plate + one line hook, and hang
   something from the ceiling for a week.
5. Then promote to `projects/multiboard-diorama/` with the plate/hook/prop modules split per
   file.

## Research notes

- [research-multiboard-system.md](research-multiboard-system.md) — the Multiboard/MultiBuild
  standard as officially documented, the undocumented gaps, and the OpenSCAD libraries.
- [research-competition.md](research-competition.md) — what exists on MakerWorld, Printables,
  Thangs and elsewhere, and where the gap is.
