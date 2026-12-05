# The DUPLO figure

The bike is built around a standard DUPLO figure: it stands on F3's two foot studs,
straddles the wall between them and holds F5's handlebar. LEGO publishes none of the
figure's dimensions, so this page collects what is known about it, and where each fact
came from. When one of them changes, the parameter next to it is the one to change.

## What we know

| Fact | Value | Source | Used by |
|---|---|---|---|
| Distance between the two hands, centre to centre | **38 mm** | Measured on a real figure, 2026-12-05 | `bar_grip_span`: the grips sit exactly this far apart |
| Which bar a hand can close on | **Vertical only** | Seen with a printed bike: the hands would not hold a horizontal bar | F5 has an arch per hand: each arch's vertical outer leg is a grip |
| Diameter a hand can close round | **Under 5.4 mm** | Seen with prints: 6.4 mm too thick, then 5.4 mm still too thick | `bar_d` = 5.2 mm, not tested yet |
| Feet | One per stud, studs one DUPLO pitch (16 mm) apart | Standard DUPLO pitch; not yet confirmed with a figure on this bike | F3's foot studs; the spacing is fixed, not a parameter |
| Gap between the legs | A 3 mm wall fits, up to about the hips | Estimate, nothing measured | `rider_wall_t` = 3, `rider_wall_h` = 15 |
| Height | About 40 mm | Estimate, nothing measured | The tent's headroom echo (44 mm above the box floor) |

## The handlebar, so far

| Design | Bar | Result on a print |
|---|---|---|
| v1 | 6.4 mm | Too thick for the hands to close on |
| v2 and v3 | 5.4 mm, one straight horizontal bar, 52 mm tip to tip | Still too thick, and the hands only close on a vertical bar anyway |
| v4 | 5.2 mm, an arch per hand, the grips its vertical outer legs 38 mm apart | Not printed yet |

6.4 mm was System's 3.18 mm bar scaled to DUPLO's nominal 2x. It was never a measurement,
and neither is 5.2: it is 0.2 mm under the last bar that failed.

## Where the hands land on v4

Each grip — the outer leg of a handlebar arch — has 12.3 mm of straight bar between the
bend at its foot and the arch over its top, from z = 53.3 to 65.6 mm. The figure stands on
the footrest at `rider_z` = 22, so that is 31.3 to 43.6 mm above its soles. The hand
height has never been measured. A long vertical grip forgives that, because the hand can
close anywhere along it. If the hands still do not reach, move the handlebar with `bar_z`
(up and down) or `bar_x` and `column_x` (fore and aft). Leave `bar_grip_span` alone: it
is the figure's hand spacing.

The grips stand inside the rain tent's width, 4.5 mm behind its back wall (echoed as
"F5 hand room"). That gap is the room a hand has in front of a grip; inside the arch it
has 4.8 mm between the two legs.

## Still unmeasured

Worth measuring on a real figure the next time one is at hand:

- The height of the hands above the soles with the arms reaching forward, which would set
  `bar_z` exactly instead of leaning on the grip length.
- The arm's reach from the shoulder, which sets how far forward of the rider the bar can
  be (`bar_x`).
- The size of a hand: how much room it needs in front of a grip (4.5 mm now) and inside
  the arch (4.8 mm), and how much straight grip it needs (12.3 mm now).
- The gap between the legs and the height of the hips (`rider_wall_t`, `rider_wall_h`).
- The figure's height (the tent's headroom).
