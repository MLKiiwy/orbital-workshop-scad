# Tuning and troubleshooting

Clutch power and snap force are the things a render cannot tell you. Everything in the
tables below is a private parameter: edit it in
[`lego-duplo-bakfiets.scad`](../lego-duplo-bakfiets.scad) (they all sit after
`/* [Hidden] */`) or override it per export:

```sh
./scripts/export.sh projects/lego-duplo-bakfiets/lego-duplo-bakfiets.scad 3mf \
    -D 'stud_rescale=1.03'
```

[parameters.md](parameters.md) says what each one does.

## Fit against real DUPLO

| Symptom | Fix |
|---------|-----|
| Box is loose on the deck | Raise `stud_rescale` in 0.01 steps (1.02–1.04 is typical) |
| Box is too tight / will not seat | Lower `stud_rescale`, or lower `wall_splines_rescale` |
| Sockets bind on real DUPLO | `wall_splines_rescale = 0.3` — the LEGO.scad author notes this value for Bambu + PETG |
| Tent falls off the box | Raise `tent_grip` |
| Tent will not go on | Lower `tent_grip` |

## Wheels, bearings and the axle

| Symptom | Fix |
|---------|-----|
| Bearing will not press into W4 | Raise `bearing_fit` in 0.02 steps, or run an 8 mm drill through the seat by hand. It went from 0 to 0.1 after the v2 print, where it would not go in at all |
| Bearing is loose in W4 | Lower `bearing_fit` toward -0.1; a drop of retaining compound also works |
| Wheel binds when the screw is tight | The bearing is not centred in its seat — press it to 4 mm below the face. Failing that, raise `fork_gap`, or `cap_proud` if a flange is bearing on its cheek |
| Wheel sits against one fork cheek | Same cause, other direction: press the bearing the other way |
| Wheel rocks on its axle | Lower `pilot_gap`; check the collar lands on the inner race, not the shield |
| Wheel will not go in between the cheeks | Nothing should stand proud of a cheek's inner face. If something does, the caps are the only thing that may reach the bearing |
| Cap will not go into its hole | The flat on its boss faces up, and it only fits that way round. Still tight: raise `cap_fit` |
| Cap turns when the screw is tightened | Raise `cap_key` so the flat bites more — but keep it under the assert, or the flat starts eating the pilot |
| Wheel spins but feels gritty | The collar is touching the bearing's shield: lower `bearing_race_d` |
| Wheel wobbles side to side | Lower `fork_gap` |
| Hub boss split on the press | Raise `hub_d`, print the wheels with more walls, or raise `bearing_fit` |
| Screw bottoms out before it is tight | Use the next length up; the assert names the minimum |
| Nut spins in its pocket | Lower `nut_fit` |
| Nut will not go into its pocket | Raise `nut_fit` |
| Screw head will not sit in its counterbore | Raise `head_fit`; it is cut for a 5.5 mm socket cap head |
| Head stands too proud for your liking | It cannot: a screw longer than the caps need makes the head-end cap's flange thicker by the excess (7.2 mm at `screw_len = 30`), so the head always sits flush or below. Up to 25.8 mm the head is counterbored instead, buried 0.8 mm at 25 |
| W6 dish floor sags on the first layer over it | Raise `web_t` to shallow the dish, or turn bridging up |
| Tread looks too coarse / too fine | Lower / raise `tread_tex_size`; `wheel_texture` switches the pattern or turns it off |

## Frame, rider and handlebar

| Symptom | Fix |
|---------|-----|
| A fork leg cracked where it meets the beam | `fork_window = false`, raise `cheek_t` (and `beam_w`, `rack_w` with it), or raise `fork_fillet` |
| Steering column snapped at its base | More walls on the frame; `column_d` has room to go to 12 mm |
| Figure will not straddle the wall | Lower `rider_wall_t`, or `rider_wall_h` |
| Figure's feet will not reach the studs | Adjust `rider_z`; the stud spacing is fixed to the DUPLO pitch |
| Rider fouls the steering column | Raise `column_x`/`deck_x`/`wheelbase`, or lower `rider_x` or `column_rake` |
| Figure's hands will not close on the grips | Lower `bar_d` in 0.1–0.2 steps; 6.4 and 5.4 mm were both too thick |
| Figure's hands do not reach the grips | `bar_z` moves the whole handlebar up and down, `bar_x` fore and aft (with `column_x` under it). Leave `bar_grip_span`: it is the figure's hand spacing, 38 mm |
| Hand closes on the grip but hits a bend or the arch | Raise `bar_grip_len` for more straight grip, or lower `bar_bend_r` |
| Hand will not fit inside the arch | Widen `bar_arch_w`, up to 10.5 mm |
| Hand will not fit in front of a grip | The tent's back wall is 4.5 mm in front ("F5 hand room"): lower `bar_x`, or raise `deck_x` |
| The handlebar snapped at a bend | More walls on the frame; then a shorter `bar_grip_len`. `bar_d` cannot grow without losing the hand |
| Bike tips over too easily | `kickstand = true`, or raise `wheel_w` — diameter will not help |

## Box, tent and badge

| Symptom | Fix |
|---------|-----|
| Box fouls the handlebar | Raise `deck_x`, or lower `bar_x` |
| Box front does not clear the wheel | Lower `box_flare_front`, or raise `wheelbase` |
| Tent window edges sag | Narrow that pair (`tent_window_side_w` / `tent_window_fb_w`), or keep `tent_window_cross = true` — the cross halves the bridge |
| Side windows too small | Raise `tent_window_side_w`; the assert message names the maximum, and `echo` prints it every render |
| Mullion cross looks heavy | Lower `tent_window_bar_t`, or `tent_window_cross = false` |
| Badge does not fit its face (assert) | Lower `badge_size` / `badge_roof_size`, shorten the name, or correct `badge_em` for your font |
| Badge fits but the assert says it does not | `badge_em` is too high for your font — it is only an estimate, lower it |
| Outline traces each letter instead of the whole word | Raise `badge_gap` |
| A crumb of outline sits inside a letter like "C" | Raise `badge_gap` past the point where the outer offset closes that counter |
| Lettering too faint to read | Raise `badge_depth`; on the roof it may not exceed `tent_wall - 0.4` |

## Open questions for the next test print

- Whether `bearing_fit = 0` lands as a press fit or a slip fit on this printer. Printed
  holes usually come out undersize, which is the bet; the table above has both directions.
- How the W6 dish floor bridges on the bed-facing face. It is cosmetic, on the inside of
  the wheel, and 1.5 mm up, so a little sag is tolerable — `web_t` is the knob if not.
- Clutch power against real DUPLO bricks (`stud_rescale`).
- Whether `rider_wall_t = 3` and `rider_wall_h = 15` actually fit between a DUPLO figure's
  legs. I had no figure to measure, so both are estimates.
- Whether a figure's hands close around `bar_d = 5.2` mm. 6.4 and 5.4 mm were both too
  thick on a print; 5.2 is 0.2 mm under the last one, not a measurement.
- Whether the vertical grips sit at a height the hands reach. The grips are 38 mm apart,
  the figure's measured hand spacing, but the hand height has never been measured: the
  straight grip runs from 31.3 to 43.6 mm above the footrest. See
  [duplo-figure.md](duplo-figure.md).
- Whether 4.8 mm between the two legs of an arch is room enough for the hand's fingers
  as it closes round the outer leg.
- Whether 4.5 mm between each grip and the tent's back wall is room enough for a hand.
- Whether a 5.2 mm handlebar printed upright is strong enough. Its layer lines run
  across the legs of the arches, and the bar is loaded every time the figure is pulled
  off the bike.
- Whether 6 mm lettering is legible printed in PETG. At that size a Liberation Sans Bold
  stem is about 0.8 mm — two extrusion lines at a 0.4 mm nozzle — so it is right at the
  edge of what the printer can resolve. The box side has 6.5 mm of spare wall each side,
  so `badge_size` can go up if it reads badly; the roof has much less and
  `badge_roof_size` is already near its limit.
