# Sinterklaas Shoe (Laser Cut)

> A laser-cut 3 mm / 5 mm plywood **Sinterklaas shoe** — the shoe kids put out for presents —
> with an optional matching chimney, parametric kerf, and engraved names.

- **Status:** `parked` — see *Timing* below
- **Created:** 2026-11-29
- **Updated:** 2026-11-29
- **Process:** laser cut / engrave (not 3D print)
- **Promoted to:** —

## What

A flat-pack wooden shoe, cut from a single sheet of 3 mm or 5 mm plywood, that assembles
without glue (finger joints and kerf-compensated slots) and is big enough to hold the kind of
small presents Sinterklaas leaves.

Scope, in order:

1. **The shoe** — a sturdy, recognisable shoe or clog (*klomp*) shape, flat-pack, with a
   personalised engraved panel (the child's name, the year, a carrot for the horse).
2. **The chimney** (*schoorsteen*) — a laser-cut fireplace/chimney surround the shoe stands in
   front of, so the whole scene is wooden and reusable each year.
3. Optional extras: a name tag, a hook or stand so the shoe can also hang, and engraved
   Sinterklaas motifs for decoration.

Everything parametric: material thickness, kerf, shoe length, joint finger width, engraving
text.

## Why

- Dutch tradition: in the run-up to 5 December, children put a shoe out by the chimney and
  Sinterklaas leaves a small present in it. Normally that is a real shoe, which is both
  unromantic and a shame about the shoe.
- A wooden one is reusable every year, personalised per child, and a nice thing to make
  *with* the kids — the engraving is the part they care about.
- Flat-pack means it stores flat for eleven months of the year.
- It is also a good excuse to establish a **laser workflow in this repo**, which does not exist
  yet (see *Repo fit*).

## Concept

Construction options, to decide after a test cut:

| Approach | How | Trade-off |
|----------|-----|-----------|
| **Box-joint shell** | Sole, two sides, heel, toe and a curved vamp, joined with kerf-compensated finger joints | Strongest and least material; the curved toe is the hard part |
| **Stacked / sliced** | Many identical-ish profile layers stacked and pinned on two dowels, like a contour model | Very easy to generate (slice a 3D shape), forgiving of the curve, but uses a lot of sheet |
| **Living hinge toe** | Flat panels plus a living-hinge strip bent over the toe | Looks great, risky in 3 mm ply, needs test cuts |

Best guess: **box-joint shell with a faceted (not curved) toe**, i.e. a clog-ish shape where
straight panels are honest rather than a compromise. The *klomp* silhouette is both more Dutch
and much easier to cut flat.

Parameters:

| Parameter | Why |
|-----------|-----|
| `material_thickness` (3 or 5 mm) | the whole joint geometry depends on it |
| `kerf` | **must** be a parameter — it changes with machine, material and power |
| shoe length / width / height | child-size vs present-size |
| finger width, finger count | joint strength vs cut time |
| engraving text, font, depth | per-child personalisation |
| sheet size | nesting the parts into one sheet |
| `tab_fit` (press / loose / glued) | demountable or permanent |

## Standards and ecosystems

Nothing to conform to here — this is the one idea without an external standard. What matters
instead is **machine and material facts**, which are not yet recorded anywhere in this repo:

| Fact | Value | Status |
|------|-------|--------|
| Laser cutter model, bed size, power | — | **unknown, must fill in** |
| Material | 3 mm and 5 mm plywood (poplar/birch) | *given* |
| Kerf for 3 mm ply | typically 0.1–0.3 mm, machine-dependent | *assumed — measure it* |
| Real thickness of "3 mm" ply | usually 2.7–3.2 mm | *assumed — measure the actual sheets* |
| Engraving settings | — | **unknown** |

The thickness point matters a lot: finger joints cut for 3.0 mm in 2.7 mm plywood are loose
and the box falls apart. Measure the sheet with calipers and feed the measured value in.

## Repo fit — needs a decision

[CLAUDE.md](../../CLAUDE.md) says **OpenSCAD only**, and the whole toolchain
([scripts/export.sh](../../scripts/export.sh), the validator, the 3MF default) is built for
3D printing. This idea is 2D cutting. Options:

1. **Parametric 2D in OpenSCAD** — draw the panels as 2D shapes and export **SVG or DXF**
   (OpenSCAD exports both from 2D geometry; `projection()` flattens 3D if needed). Keeps the
   "everything is parametric OpenSCAD" rule intact; needs an export path for SVG/DXF and a
   `docs/laser-setup.md` next to `docs/print-setup.md`. **Preferred.**
2. Generate the layout with a Python script (e.g. `boxes.py`-style) — more natural for
   kerf-compensated joinery, but breaks the OpenSCAD-only rule.
3. Keep laser projects in a separate repo.

Going with (1) means three small repo changes, which should be proposed as part of promoting
this idea: a `docs/laser-setup.md`, SVG/DXF support in `scripts/export.sh`, and a line in
CLAUDE.md allowing 2D/laser projects.

OpenSCAD text engraving note: `text()` needs a font available to OpenSCAD, and engraving is
just a separate SVG layer (a different colour/pass for the laser), so the generator should be
able to output **cut** and **engrave** layers separately.

## Libraries

| Need | Library | Notes |
|------|---------|-------|
| 2D profiles with a radius per vertex | **Round-Anything** (`polyRound`) | ideal for the shoe outline |
| 2D booleans, offsets, text, distribution | **BOSL2** | `offset()` for kerf compensation, `text()` for engraving |
| Finger joints / box joinery | none in `libs/` | there is no joinery library here. Either write a small `fingerJoint()` module ourselves (it is maybe 40 lines) or evaluate adding [lasercut.scad](https://github.com/bmsleight/lasercut) (check its license first) |

Adding a laser-joinery library is a `libs/` submodule + root README + libs/README change, per
CLAUDE.md.

## Competition

Searched for Sinterklaas-specific laser files. **None found** — the results are generic
laser-cut shoe shapes and Christmas boxes:

| Result | What it is | Gap |
|--------|------------|-----|
| [3D 3mm Christmas Shoe box](https://laser-templates.com/products/3d-3mm-christmas-shoe-box) | Paid template for a 3 mm Christmas shoe-shaped box | Christmas, not Sinterklaas; fixed size; paid |
| [Laser Cut Shoe Box Template](https://www.etsy.com/listing/720136051/laser-cut-shoe-box-template-vector-plans) (Etsy) | Vector plans for 3 mm / 6.4 mm material, ~350 × 200 × 130 mm | A shoe *box*, not a shoe; paid |
| High-heel shoe vectors (Etsy / [designbundles](https://designbundles.net/), [vectorsart](https://vectorsart.com/laser-cut-shoe-template-free-cdr-vectors-art/)) | Decorative high-heel silhouettes in DXF/SVG/AI/CDR, plywood 3 mm | Flat silhouettes and blanks, not an assembled container |
| Craft blanks (Etsy "laser cut shoes") | 1/8" (3 mm) and 1/4" (6 mm) wooden shoe shapes; sellers warn of burn marks on the back | Not a kit |
| Shoe-lacing practice boards | Children's lacing boards | Different object, but a nice idea for a younger sibling |

**Differentiator:** Dutch-specific (a *klomp*/Sinterklaas shoe, not a Christmas boot), free and
open, fully parametric including **kerf and measured material thickness**, per-child engraving,
and a matching chimney so it is a scene rather than a single object. Everything comparable is a
paid fixed-size template.

Also worth noting: nearly all the search hits were marketplace listings with restrictive
licenses — **do not trace or import any of their vectors.** Draw the outline ourselves.

## Hardware (BOM sketch)

| Qty | Item | Notes |
|-----|------|-------|
| 1–2 sheets | Plywood, 3 mm (shoe) and/or 5 mm (chimney, which wants stiffness) | measure actual thickness |
| opt. | Wood glue | only if we give up on a demountable fit |
| opt. | Ø 3 mm dowel | if we go the stacked-layer route |
| opt. | Finish: oil, wax or paint | kids will want to paint it; raw ply engraves with nice contrast |

## Timing — why this is `parked`

Sinterklaas is **5 December**. Today is 2026-11-29: six days away, with no laser workflow in
this repo, no measured kerf, and no test cuts. Shipping a well-made parametric kit for the
2026 season is not realistic.

Two honest paths:

- **A** (recommended): keep it `parked`, start the real work in **September 2027** so there is
  time for test cuts, and have it finished for the 2027 season.
- **B**: if a shoe is wanted *this week*, cut a one-off by hand-tuned numbers (no
  parameterisation, no repo changes, kerf guessed and corrected after one test cut) and treat
  it as a throwaway prototype that informs the 2027 version.

Move the status to `research` when either path starts.

## Open questions

- [ ] Which laser cutter, what bed size, what power? → fills in `docs/laser-setup.md`.
- [ ] Measured kerf in 3 mm and 5 mm ply at our cut settings.
- [ ] Measured real thickness of the sheets we own.
- [ ] Shoe or clog? (Clog is easier, more Dutch, and arguably more charming.)
- [ ] How big? Sized to a child's foot, or sized to the presents?
- [ ] Demountable (store flat) or glued (stronger)? Flat-pack is the stated goal, so press-fit
      finger joints plus maybe two screws.
- [ ] Does the chimney belong in the same project or its own? (Probably the same project, two
      `.scad`/`.svg` outputs — CLAUDE.md allows extra parts in a multi-part build.)
- [ ] Repo-fit decision above (OpenSCAD 2D + SVG/DXF export).

## Next steps

1. Write down the laser cutter's make, model and bed size.
2. Cut a **kerf and joint test strip**: a row of slots in 0.05 mm increments in both sheet
   thicknesses, and pick the fit that holds without hammering.
3. Decide the construction approach (box joint vs stacked) from that test.
4. Propose the repo changes (`docs/laser-setup.md`, SVG/DXF export, CLAUDE.md line) as their
   own small pull request, independent of this model.
5. Draw the clog outline parametrically, nest it into one sheet, cut one.
6. Promote to `projects/sinterklaas-shoe/`.

## Research notes

None yet beyond the competition table above — the open questions here are all *measurements on
our own machine*, not things to look up. Add `research-joinery.md` once the kerf tests are done
and `refs/` for the test-strip photos.
