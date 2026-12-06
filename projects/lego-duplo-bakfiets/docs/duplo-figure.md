# The DUPLO figure

The bike is built around a standard DUPLO figure: it stands on F3's two foot studs,
straddles the wall between them and holds F5's handlebar. LEGO publishes none of the
figure's dimensions, so this page collects what is known about it, and where each fact
came from. When one of them changes, the parameter next to it is the one to change.

## What we know

| Fact | Value | Source | Used by |
|---|---|---|---|
| Distance between the two hands, centre to centre | **35 mm** | Given by the bike's owner, 2026-12-05. 38 mm was the first figure given, earlier the same day | `bar_grip_span` stays 38 mm: the owner looked at the v4 design with the grips 38 mm apart and kept it |
| Which bar a hand can close on | **Vertical only** | Seen with a printed bike: the hands would not hold a horizontal bar | Each grip hangs straight down from the handlebar's top bar |
| Where on a bar a hand holds | **At its free end** | The bike's owner, with a drawing of the handlebar, 2026-12-05 | Each grip is a free end of the handlebar, with nothing under it |
| Diameter a hand can close round | **Under 5.4 mm** | Seen with prints: 6.4 mm too thick, then 5.4 mm still too thick | `bar_d` = 5.2 mm, not tested yet |
| Feet | One per stud, studs one DUPLO pitch (16 mm) apart | Standard DUPLO pitch; not yet confirmed with a figure on this bike | F3's foot studs; the spacing is fixed, not a parameter |
| Gap between the legs | A 3 mm wall fits, up to about the hips | Estimate, nothing measured | `rider_wall_t` = 3, `rider_wall_h` = 15 |
| Height | About 40 mm | Estimate, nothing measured | The tent's headroom echo (44 mm above the box floor) |

## The handlebar, so far

| Design | Bar | Result on a print |
|---|---|---|
| v1 | 6.4 mm | Too thick for the hands to close on |
| v2 and v3 | 5.4 mm, one straight horizontal bar, 52 mm tip to tip | Still too thick, and the hands only close on a vertical bar anyway |
| v4 | 5.2 mm, one handlebar on an oval column (a stem and a flat top bar), the grips its free ends hanging straight down, 38 mm apart | Not printed yet |

6.4 mm was System's 3.18 mm bar scaled to DUPLO's nominal 2x. It was never a measurement,
and neither is 5.2: it is 0.2 mm under the last bar that failed.

## Where the hands land on v4

Each grip — a free end of the handlebar — has 12 mm of straight bar, from z = 52 to
64 mm, with a round tip below it. The figure stands on the footrest at `rider_z` = 22, so
that is 30 to 42 mm above its soles. The hand height has never been measured; the grip
gives the hand 12 mm to find its own height. If the hands still do not reach, move the
grips with `bar_grip_z` (up and down) or `bar_x` (fore and aft). The grips are 38 mm
apart, 3 mm wider than the hands' centres; if the hands have to reach outward for them,
bring `bar_grip_span` toward 35.

Around each grip a hand has 13.1 mm to the handlebar's stem, 8.5 mm to the rain tent's
back wall in front (echoed as "F5 hand room"), and 5.4 mm to the end of the steering
column, which stops below the grip's tip.

## Still unmeasured

Worth measuring on a real figure the next time one is at hand:

- The height of the hands above the soles with the arms reaching forward, which would set
  `bar_grip_z` exactly instead of leaning on the grip length.
- The arm's reach from the shoulder, which sets how far forward of the rider the bar can
  be (`bar_x`).
- The size of a hand: how much room it needs round a grip (8.5 mm to the tent and 13.1 mm
  to the stem now) and how much straight grip it needs (12 mm now).
- The gap between the legs and the height of the hips (`rider_wall_t`, `rider_wall_h`).
- The figure's height (the tent's headroom).
