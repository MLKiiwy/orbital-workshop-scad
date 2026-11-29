# Research — the Multiboard / MultiBuild standard

Date: 2026-11-29. Everything below is marked *official* (from docs.multibuild.io),
*community* (third-party, unverified) or *gap* (not published anywhere we found).

## Naming

The system was renamed: **Multiboard → MultiBuild**. Docs live at
<https://docs.multibuild.io>, the product site at <https://multibuild.io> (the old
<http://multiboard.io> still resolves). "Multipoint" connectors have been renamed
**Fix-Points** in the docs, but every third-party model still says Multipoint.

Ecosystem terms worth keeping straight:

- **Multiboard tile** — the 25 mm-grid board itself.
- **Multiconnect** — the slot-and-rail attachment interface popularised by
  BlackjackDuck / Andy Levesque; works on Multiboard (25 mm) and **openGrid (28 mm)**.
- **Multipoint / Fix-Point** — MultiBuild's own point connector.
- **GOEWS** — a competing 25 mm connector, also supported by QuackWorks.
- **MultiBin** — the 50 mm (CU) bin system that sits on the tiles.

## Measurement system (*official*)

| Term | Value |
|------|-------|
| MU — Multi Unit | 25 mm (most MultiBoard parts) |
| CU — Cell Unit | 50 mm (most MultiBin parts) |
| Conversion | 2×2 MU = 1×1 CU |
| Dimension order used in the docs | Width (front) × Depth (side) × Height |

## Tiles (*official*)

- Based on a 25 mm grid (MU). Holes are on both faces; tiles are symmetrical.
- **All holes are threaded** and take a range of connection types.
- Two hole classes:
  - **Small holes** — Peg Click hooks, Small Threads, and non-printed pegboard accessories.
  - **Large holes / "Multiholes"** — Snaps and Large Threads.
- Print stats for an 8×8 MU tile: 3 h 16 min, 80.55 g, ~$1.6 (X1C, Bambu PLA Basic).
- *gap*: no overall tile width, no **thickness**, no hole diameters, no tile shape
  (octagon/hexagon is never mentioned in the docs, although Thangs listings are titled
  "MultiBoard Octagon Plate" — e.g. the 15×15 MU and 8×8 MU core tiles by MultiBuild).
- *community*: a 15×15 MU core tile listing states 25 mm hole spacing, symmetry on both
  faces, and "everything designed with a tolerance of 0.25 mm".

## Snaps (*official*)

- Click into the large holes; each snap has a **Mid Hole** for accessories.
- Variants:
  - **Regular** — clicks in, completely symmetrical.
  - **Moderate Weight Bearing** — holds a lot of weight in **one** direction, the most
    common type, must be inserted at an angle.
  - **Heavy Weight Bearing** — more than moderate, one direction, inserted at an angle, and
    **only works with tiles that are offset from the wall**.
- **Double-Sided (DS) snaps**: part A at the back, part B at the front. The *Offset Snap
  Mount (DS Part A)* creates a **6.25 mm offset** from the surface and has a screw hole for
  wall mounting.
- The Mid Hole accepts Bolt-Locked Inserts, Friction-Fit Inserts, or Mid Threads.

## Inserts, pegs, threads (*official*)

- **Bolt-Locking** insert: a Locking Bolt stops it being pulled out of the snap.
- **Friction-Fit** insert: removable, light loads only.
- **Peg Click**: connects into two small holes.
- **Threads**: Small (small holes), Mid (snap mid holes), Large (large holes / Multiholes).
- *gap*: no bolt or nut sizes given.

## Multipoint / Fix-Points (*official*)

- **Regular Multipoint** connects to a Multipoint Hole.
- **Lite Multipoint** is **1 mm thinner** than a Regular Multipoint and connects to
  Multipoint Rails (negative).
- Attaches to a tile via Small/Mid/Large Threads or Bolt-Locking.
- Rails live on MultiBin shell side walls; bin-to-bin and bin-to-tile use Rail Click
  Connectors and Rail Pop-Ins.
- *community*: QuackWorks implements Multipoint with a **4.8 mm back thickness** on a 25 mm
  spacing — needs verifying against the library source before we rely on it.

## Mounting (*official*)

- Docs: [tile mounting guide](https://docs.multibuild.io/beginner-section/tile-mounting-guide),
  plus a free [Tile Planner](https://multibuild.io/tools/plate-mounting-planner).
- Two documented paths, "Simple" and "Advanced" (shown mostly as images).
  Other supported options: adhesive mounts (renter-friendly), free-standing, cleat or pole,
  adjustable distance from the surface, removable tiles (pointer to the Advanced Knowledge Hub).
- Optional MDF backing board: **12 mm** MDF, or **18 mm** for heavier loads; secure with
  **40–60 mm** screws, spaced **300–400 mm**.
- Advanced: assemble 3×3 tile sets with Dual Snaps, then insert **Offset Pillars** into the
  back of the tiles, **4 per tile** (one in each corner hole).
- **No ceiling mounting is documented**, although the product site advertises wall, ceiling
  and under-desk use. → For our ceiling diorama, the load path (ceiling type, fixings,
  offset pillars, downward-loaded snaps) is entirely on us, and we should state a
  conservative mass limit per hook and test it.

## Print guidelines (*official*)

- 3 perimeters, 0.20 mm layer height, 15 % infill, **no supports**, 0.4 mm nozzle.
- "Most parts are designed with a tolerance of 0.25 mm and to be as close to 45 degrees as
  possible (sometimes 50 and 60)."
- Material recommendation: **Matte PLA** ("stronger than regular PLA"). Files shipped as
  .STL, orientation as provided.
- Stack printing: 0.2 mm gap between prints + ironing; multi-material stacks use PLA tiles
  with PETG spacers, flow ratio 1–1.3, same plate temperature.
- Shrinkage: scale tall MultiBins on Z (author uses 100.5 % for PLA bins over 100 mm).
- **Our repo defaults to PETG on an H2D** ([docs/print-setup.md](../../docs/print-setup.md)),
  so expect the 0.25 mm tolerance to behave differently — hence `clearance` as a parameter.

## OpenSCAD libraries

### AndyLevesque/QuackWorks — <https://github.com/AndyLevesque/QuackWorks>

- ★252, pushed 2026-08-22. **License: CC BY-NC-SA 4.0** (the repo LICENSE is the CC
  BY-NC-SA 4.0 legal code; GitHub shows it as "Other"/NOASSERTION). Same license as this
  repo → compatible, and NC-SA propagates cleanly.
- Dependency: **BOSL2**, and the README requires the OpenSCAD **developer release**
  ("the regular release will not work for most files").
- Layout: `Modules/`, `Multiconnect Mounts/`, `Underware/`, `Deskware/`, `NeoGrid/`,
  `openGrid/`, `VerticalMountingSeries/`, `ElectricalBoxes/`, `Misc/`.
- The reusable pieces for us, in `Modules/`:
  - `multiconnectSlotDesignBOSL.scad` and `multiconnectSlotDesign.scad` — the Multiconnect
    slot profile.
  - `snapConnector.scad` (+ `snapConnector.3mf`) — snap connector.
  - `pushFitConnector.scad` — push-fit connector.
  - `multiconnectGenerator.scad` + `.json` — the part generator behind
    "BJD's Multiconnect Part Generators" (MakerWorld 582260).
  - `legoCompatibleBase.scad` — unrelated but amusing.
- Documented conventions worth copying (from the README's "Multiconnect Development
  Standards"): back types as a **single module taking height and width**, all customizable
  parameters of a back type in **their own parameter section**, and **parameterised spacing**
  so the same back serves 25 mm (Multiboard) and 28 mm (openGrid). Positioning: model starts
  at X 0 going positive, back starts at X 0 going negative, centre the unit on X last.

### haliphax/multiboard-openscad — <https://github.com/haliphax/multiboard-openscad>

- ★0, pushed 2026-07-15, **MIT**. "OpenSCAD library for Multiboard model generation."
  Contents: `std.scad`, `parts/`, LICENSE, README. Requires BOSL2.
- Permissive and small; unproven. Good fallback if NC-SA is ever inconvenient.

### Others

- [asciipip/multiboard-parametric-stacked](https://github.com/asciipip/multiboard-parametric-stacked)
  — generates **stacked Multiboard tiles** from cell counts, tile types and layer thickness;
  needs the OpenSCAD CLI for STL export. License not checked.
- [Multiboard Parametric Extended (OpenSCAD)](https://printables.com/model/882280-multiboard-parametric-extended-openscad)
  — Printables remix of a Keep Making tile generator, adds multi-material / alternating-colour
  tiles; needs a recent OpenSCAD dev build for multi-colour 3MF.
- [dennisleexyz/multiboard-openscad](https://github.com/dennisleexyz/multiboard-openscad)
  — `grid.scad`, `gf.scad`, `b2b.scad`. **No license file → do not use.**
- [Multiconnect for Multiboard v2 — modeling files](https://makerworld.com/en/models/645768-multiconnect-for-multiboard-v2-modeling-files)
  — states Multiconnect still uses the 25×25 mm grid and links a connector **dimension PDF**.
  Worth downloading: it is the most likely public source of exact connector dimensions.

## MakerWorld constraint

MakerWorld's Customizer bundles only BOSL2, threads-scad and gridfinity-rebuilt-openscad
([docs/makerworld-parametric.md](../../docs/makerworld-parametric.md)). Any Multiboard
connector code must therefore be **inlined** into the MakerWorld copy, or written on BOSL2
only. QuackWorks itself ships its generators via MakerWorld's web generator, so this is a
solved problem for them — but not by including their repo.

## Still to find

- [ ] Exact tile thickness, small/large hole diameters, thread pitch → the Multiconnect v2
      dimension PDF, the QuackWorks source, or measurement.
- [ ] Tile outline geometry (the "octagon plate" shape and how tiles interfit).
- [ ] Anything official about ceiling mounting and load limits.
- [ ] Whether MultiBuild publishes terms for third-party accessory designs (none found).
