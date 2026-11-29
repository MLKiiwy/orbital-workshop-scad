# Ideas

Staging area for projects **before** they become real projects in [`projects/`](../projects/).

An idea lives here while it is still a sketch: what we would build, why, what the
constraints are, which libraries and standards it depends on, and what the
competition already does. No `.scad` geometry here — once an idea is understood
well enough to model, it is **promoted** to `projects/<name>/` and its row here is
set to `promoted` with a link.

## Structure

```
ideas/<kebab-case-name>/
  README.md              the idea: what, why, concept, open questions, next steps
  research-*.md          research notes, one file per topic (specs, competitors, parts…)
  refs/                  optional: saved reference material (datasheets, measurements, photos)
  sketches/              optional: napkin sketches, screenshots, dimension drawings
ideas/_template/README.md  starting point for a new idea
```

Rules — **please respect them**:

1. **One directory per idea**, `kebab-case`, named after the object, not the brand.
2. **Every idea directory has a `README.md`**, started from
   [`_template/README.md`](_template/README.md), with the same sections in the
   same order.
3. **All research for an idea stays in its directory** — notes as
   `research-<topic>.md`, bigger material under `refs/` or `sketches/`. Never
   scatter idea research into `docs/` or a project.
4. **Cite sources.** Every external fact (a standard's dimension, a competitor's
   model, a price) carries its URL, and says whether it is official, measured by
   us, or a guess.
5. **Units are metric / SI**, exactly as in [CLAUDE.md](../CLAUDE.md) — millimetres
   for every dimension, even in prose and research notes.
6. **Update the table below on every change**: a new idea, a status change, a
   research session that changed the conclusion, or a promotion. Bump
   *Updated* to the date of that change (`YYYY-MM-DD`).
7. **Promoting an idea** does not delete it: copy what is needed into
   `projects/<name>/README.md`, keep the research here, set the status to
   `promoted` and link the project.

## Status values

| Status | Meaning |
|--------|---------|
| `raw` | Captured, not researched yet. |
| `research` | Being researched: specs, libraries, competitors, feasibility. |
| `ready` | Understood well enough to model; waiting for a slot. |
| `promoted` | Now a project in `projects/` — see the link in the row. |
| `parked` | Still interesting, blocked on something (season, hardware, a decision). |
| `dropped` | Not doing it; the README says why, so we don't re-research it. |

## Ideas

| Idea | Description | Status | Created | Updated |
|------|-------------|--------|---------|---------|
| [multiboard-diorama-system](multiboard-diorama-system/) | Multiboard-mounted diorama kit: ceiling star/sky face plates, hooks and nylon-line props for in-flight and space scenes | `research` | 2026-11-29 | 2026-11-29 |
| [motorised-integral-blind-mech](motorised-integral-blind-mech/) | Battery/solar motor driving the magnetic pull-cord head of a ScreenLine integral blind, through the glass | `research` | 2026-11-29 | 2026-11-29 |
| [gridfinity-planter-diorama](gridfinity-planter-diorama/) | Parametric Gridfinity windowsill planter and diorama system: joinable baseplates, plant bins, figurine and scenery tiles | `research` | 2026-11-29 | 2026-11-29 |
| [sinterklaas-shoe-laser](sinterklaas-shoe-laser/) | Laser-cut 3 mm / 5 mm plywood Sinterklaas shoe (and matching chimney), parametric kerf and engraved names | `parked` | 2026-11-29 | 2026-11-29 |
| [yoyo-stroller-hanger](yoyo-stroller-hanger/) | Holder for a folded Babyzen YOYO buggy: wall hanger first, then a bike rear-rack adapter sharing the same cradle | `research` | 2026-11-29 | 2026-11-29 |
