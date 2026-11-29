# Research — competition for a Multiboard diorama / hanging-scene system

Date: 2026-11-29. Searched MakerWorld, Printables, Thangs, Thingiverse (via yeggi), Etsy and
the open web. Verdict first: **no existing model combines a wall/ceiling grid standard with
diorama scenery or with line-hung models.** The three ingredients exist separately.

## A. Multiboard accessories that are display-ish

| Model | What it is | What it is not |
|-------|------------|----------------|
| [Parametric Miniature Display with Multiconnect](https://makerworld.com/de/models/1620000-parametric-miniature-display-with-multiconnect) | "Fully parametric and filament-efficient modular display & tray system" for miniatures with custom base sizes; supports Multiconnect for Multiboard **and openGrid**. | Shelves and trays. No scenery, no backdrop, nothing hanging. **Closest competitor in spirit** and proof that parametric + Multiconnect is well received. |
| Multiboard Round Display Shelves (MakerWorld) | Round shelf plates for the board. | Storage, not a scene. |
| [Multiboard multiconnect mount](https://www.printables.com/model/965387-multiboard-multiconnect-mount) | Lets you hang a whole board from a wall mount or from another board; whole board removable. | Mounting hardware. Useful **input** for a removable ceiling panel. |
| [Multiboard drawer/container organizer (no supports)](https://www.printables.com/model/943582-multiboard-drawer-container-organizer-system-no-su) | Organiser bins. | Unrelated except as a style reference. |

No decorative *face plate* / cover plate for Multiboard tiles turned up at all — the tiles
are always left visible. That is a second, smaller gap worth owning even outside dioramas.

## B. Ceiling hanging hardware

| Model | What it is | Weakness |
|-------|------------|----------|
| [RC Plane Ceiling Hangars / Hooks](https://makerworld.com/en/models/785376-rc-plane-ceiling-hangars-hooks) | Free, simple hooks with two screw holes each. | Single-purpose hooks, screwed straight into the ceiling; reviewers report "smaller size not for heavier rc planes". No line management. |
| [Flyer Building Block — Ceiling Hanging Bracket](https://www.etsy.com/listing/1770746121/flyer-building-block-ceiling-hanging) (Etsy, paid STL) | Bracket styled to look like a small LEGO brick when screwed up. | Paid, single bracket, no system. |
| Generic "ceiling hanger" STLs (Etsy market) | Assorted hooks. | Same. |

Hobbyist practice, from scale-modelling forums ([FineScale](https://cs.finescale.com/fsm/modeling_subjects/f/2/t/50503.aspx),
[TFW2005](https://www.tfw2005.com/boards/threads/hanging-star-wars-ships.1105841/),
[Hornby](https://community.hornbyhobbies.com/forums/topic/21265-hanging-model-aircraft-for-display/)):
fine nylon monofilament tied to a thumbtack, ~3 lines per model for attitude control,
3–4 hooks for anything heavy, tight double knots, loop the line around the hull fore and aft
to hold a flying pose. → Confirms the real pain points we should solve: **adjustable line
length without re-knotting**, **multi-point suspension so the model sits at a chosen angle**,
and **not making new holes in the ceiling for every change**.

## C. Dioramas and display bases

| Model | What it is | What it is not |
|-------|------------|----------------|
| [Diorama display board](https://www.printables.com/model/117458-diorama-display-board) (Printables) | Simple miniature display board, tagged diorama/display stand. | Fixed, tabletop, not modular. |
| [3D Printable Miniature Display Dioramas](https://www.kickstarter.com/projects/unchainedgames/3d-printable-miniature-display-dioramas) (Unchained Games) | Support-free, FDM-ready scenic displays, sold as a Kickstarter set. | Scenic *bases*. Paid, non-parametric, horizontal. |
| [Miniature Diorama Displays](https://printableaccessories.com/products/miniature-diorama-displays) | 12 themed dioramas (0.4 mm nozzle, 0.2 mm layers). | Paid STL packs, fixed geometry. |
| Etsy "3d print display diorama" market | Many one-off scenes. | Fixed. |

## D. Grid-standard modular scenery (the pattern we are copying, horizontally)

These matter because they prove the *concept* sells on a different grid:

- [RPGfinity — Gridfinity Modular DnD System](https://makerworld.com/en/models/1288958-rpgfinity-gridfinity-modular-dnd-system)
  — tabletop system on Gridfinity squares, "endlessly expandable by joining multiple
  baseplates together", floor bases swappable mid-game.
- [Gridfinity Dungeon Kit for Tabletop RPGs](https://thangs.com/designer/CC0hort%2520Club/3d-model/Gridfinity%2520Dungeon%2520Kit%2520for%2520Tabletop%2520RPGs%2520-%2520Modular%2520Building%2520System-1072800)
  — corner, wall, doorway + four floor tile designs on Gridfinity.
- [Asteroid Themed Mini Bases](https://www.myminifactory.com/object/3d-print-asteroid-themed-mini-bases-844017)
  — "fully modular, 3D-printable sci-fi asteroid-themed GridForge terrain", support-free,
  28–40 mm wargames, base grid shipped in **7 tolerances** to suit different printers.
  → Good precedent for shipping a tolerance parameter, which we do anyway.

Also noted: no "starfield" / "star field wall panel" model surfaced on MakerWorld in these
searches. Perforated-panel star maps and constellation lamps exist as lamps, not as
mountable plates.

## Conclusion — where we fit

| Ingredient | Exists? | Ours |
|------------|---------|------|
| Multiboard connector ecosystem | yes, mature | reuse (QuackWorks / BOSL2) |
| Multiboard decorative face plates | **no** | cosmos + sky plates, square and hex, any MU size |
| Line hooks with adjustable nylon line | **no** (only screw-in hooks) | hook with a cleat/drum, Multiboard-mounted |
| Clip-on space/sky props (planet, sun, asteroid, cloud) | **no** | parametric props on stand-off posts |
| Grid-standard modular scenery | yes, horizontal only | the same idea, vertical and overhead |

Risks to watch, not blockers:

- Multiboard's own roadmap could add decorative plates; the ecosystem moves fast.
- MakerWorld's Customizer does not bundle a Multiboard library, so a customizable listing
  needs inlined connector code (see [research-multiboard-system.md](research-multiboard-system.md)).
- Filament cost of covering a ceiling in plates is real: 8×8 MU tile ≈ 80 g, so a face plate
  should be thin and ideally printed in a single pass of mostly perimeters.

## To check later

- [ ] Search MakerWorld/Printables for "openGrid diorama" — openGrid (28 mm) is newer and
      growing; the same kit could serve both grids via a spacing parameter.
- [ ] Watch *Parametric Miniature Display with Multiconnect* for a scenery add-on.
- [ ] Look for commercial hanging-diorama kits (museum / model-shop suppliers) for load and
      line-hardware ideas.
