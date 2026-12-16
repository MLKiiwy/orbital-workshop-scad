# Parameters

Every parameter lives in [`lego-duplo-bakfiets.scad`](../lego-duplo-bakfiets.scad). None
live in the part files, because OpenSCAD's Customizer only reads the root file.

**Three are public** — they are the only ones the Customizer shows:

| Parameter | Default | What it does |
|---|---|---|
| `part` | `"plate"` | Which piece to render: the print plate, the assembled bike, or one piece on its own |
| `show_badge` | `true` | Mould the name onto the box sides and the tent roof. Off leaves all three faces plain. |
| `badge_text` | `"Celeste"` | The name itself |

**Everything below is private.** It sits after `/* [Hidden] */`, so the Customizer does not
show it, but it is still a normal top-level parameter: override any of it on the command
line.

```sh
./scripts/export.sh projects/lego-duplo-bakfiets/lego-duplo-bakfiets.scad 3mf \
    -D 'wheel_texture="ribs"' -D 'kickstand=true'
```

To put a group back in the GUI, move its block above `/* [Hidden] */`. The `[range]`
comments left on each one are the bounds it was designed within.

## Quality

| Parameter | Default | What it does |
|---|---|---|
| `fn_preview` | `48` | Facets for curved surfaces in preview (higher = smoother, slower) |
| `fn_render` | `128` | Facets for curved surfaces in the final render/export |
| `badge_fn` | `32` | Facets per curve in the lettering. The outline around the word is the same word offset twice, so this is what the badge costs; the letters are small and 32 is already smooth. |
| `show_hardware` | `true` | Draw the bearings, screws and nuts in the "assembled" view. They are never printed. |

## Bike

| Parameter | Default | What it does |
|---|---|---|
| `wheelbase` | `116` | Distance from rear axle to front axle, mm |
| `ground_clearance` | `4` | Gap between the underside of the frame and the ground, mm |
| `beam_w` | `22.6` | Width of the main frame beam (Y), mm. It should be exactly as wide as the fork cheeks (2 x fork_y1 = 22.6 mm at the defaults), so the cheeks are the beam's own outer edges: narrower and they stand proud of it as fins, wider and the beam stands proud of them. Both are asserted, and the F6 echo prints the two widths side by side. |
| `deck_x` | `74` | X position of the centre of the 2x2 cargo-box mounting deck, mm. 74 rather than 70 moves the box, and the tent's back wall with it, 4 mm away from the rider: room for F5's handlebar to sweep back from the column to the grips. The box's front still clears the front tyre (asserted); past about 77 it would not. |

## Steering column and handlebar (F5)

One column up from the beam, a long flat oval across the bike, and on top of it one
handlebar: a stem up from the middle of the column, a flat top bar out to each side, and at
each end a grip that turns straight down to a free end. A DUPLO figure's hands only close
on a vertical bar, and they hold it at its free end, so each grip hangs straight down with
nothing under it. Seen from above the top bar sweeps back from the stem to the grips in a V
that opens toward the rider.

| Parameter | Default | What it does |
|---|---|---|
| `column_t` | `7` | Thickness of the column fore and aft (X), mm. The column is an oval with round ends. |
| `column_w` | `22` | Width of the column across the bike (Y), mm. It stands on the beam, so at most `beam_w`. |
| `column_x` | `49.5` | X position of the column's centre, mm, and of the handlebar's stem on its top. Behind it is the rider's footrest, in front of it the cargo box and the tent's back wall; it has to clear all three (asserted). |
| `column_z` | `48` | Height of the top of the column above the ground, mm. The handlebar's stem rises from it. |
| `bar_stem_w` | `9` | Width of the handlebar's stem across the bike (Y), mm: the post between the column and the top bar, an oval `bar_d` thick. At `bar_d` it is one round bar. |
| `bar_x` | `43` | X position of the two grips, mm. Behind the column, so the top bar sweeps back from the stem to each grip, and that sweep is the V seen from above. |
| `bar_grip_z` | `52` | Height of the lower end of each grip's straight part above the ground, mm: where a hand takes hold. The grip's round tip hangs `bar_d` / 2 lower. |
| `bar_grip_span` | `38` | Distance between the centres of the two grips, mm. A DUPLO figure's hands are 35 mm apart centre to centre; the grips are 3 mm wider than that, and the bike's owner kept them at 38 after looking at this design. [duplo-figure.md](duplo-figure.md) has everything known about the figure. |
| `bar_d` | `5.2` | Diameter of the handlebar, mm. This is what a DUPLO figure's hands close around, so it is the first thing to change if the figure will not hold on. LEGO does not publish one: 6.4 mm (System's 3.18 mm bar at DUPLO's 2x scale) was too thick on a print, and so was 5.4 mm. 5.2 is the next try. |
| `bar_grip_len` | `12` | Length of the straight part of each grip, mm, up from `bar_grip_z`. Above it the grip bends over into the top bar. |
| `bar_bend_r` | `3` | Radius of the bend between each grip and the top bar, mm, on the bar's centreline. Just over half of `bar_d` is a nearly square corner; larger rounds it off toward an arch. |

## Rider

| Parameter | Default | What it does |
|---|---|---|
| `rider_x` | `32` | X position of the rider's two foot studs, mm |
| `rider_z` | `22` | Height of the rider's footrest platform above the ground, mm |
| `rider_len` | `16` | Length of the footrest platform (X), mm |
| `rider_w` | `34` | Width of the footrest platform (Y), mm |
| `rider_wall_t` | `3` | Thickness of the wall the DUPLO figure straddles, mm |
| `rider_wall_h` | `15` | Height of that wall above the footrests, mm. Tall enough to reach a figure's hips is what stops it rocking off the studs. |

## Rear rack

| Parameter | Default | What it does |
|---|---|---|
| `rear_rack` | `true` | Add a rack over the back wheel with two studs, for luggage or a passenger |
| `rack_x` | `0` | X position of the centre of the rack, mm |
| `rack_z` | `48` | Height of the rack's top surface above the ground, mm |
| `rack_len` | `32` | Length of the rack (X), mm |
| `rack_w` | `26` | Width of the rack (Y), mm, at the top surface. Must be at least as wide as the two stays carrying it (2 x fork_y1 = 23.8 mm at the defaults) so the platform covers them instead of letting them stick out past its edges. |
| `rack_t` | `3` | Thickness of the rack platform, mm |
| `rack_base_inset` | `9` | How far in from each end of the rack its side plates meet the fork, mm |

## Wheels

| Parameter | Default | What it does |
|---|---|---|
| `wheel_d` | `42` | Rear wheel outside diameter, mm. Keep >= 32 so the rear wheel cannot pass the 31.7 mm small-parts test cylinder. |
| `front_wheel_ratio` | `0.67` | Front wheel diameter as a fraction of the rear one: 0.67 is a third smaller, the Long John look — small enough to tuck under the cargo box, big enough to still read as a wheel. |
| `wheel_w` | `12` | Wheel tread width, mm |
| `tread_t` | `3.6` | Radial thickness of the tread ring, mm |
| `hub_d` | `13` | Diameter of the hub boss, mm. It holds the bearing, so it has to be the bearing's outside diameter plus enough wall to take a press fit. |
| `web_t` | `9` | Thickness of the wheel web, mm. The web sits CENTRED in the tread, so each face of the wheel is dished by (wheel_w - web_t) / 2 between the tread ring and the hub boss. |
| `spoke_holes` | `6` | Number of lightening holes in the web. A wheel with no room for them comes out solid. |
| `spoke_hole_d` | `7` | Diameter of each lightening hole, mm |
| `spoke_web_min` | `1.6` | Material left between neighbouring lightening holes, and between them and the rim, mm |
| `wheel_texture` | `"trunc_diamonds"` | Tread pattern moulded into the tyre. "none" leaves it a smooth cylinder. |
| `tread_tex_size` | `5` | Target size of one tread block, mm. BOSL2 stretches it a little to fit a whole number of them around the wheel, so the pattern closes instead of leaving a seam. |
| `tread_tex_depth` | `0.7` | How deep the tread pattern cuts into the tyre, mm. It is cut inward from the nominal surface, so wheel_d stays the true outside diameter and the toy-safety check still holds. |

## Fork and axle

| Parameter | Default | What it does |
|---|---|---|
| `bearing_od` | `8` | Bearing outside diameter, mm. A 693ZZ is 8. |
| `bearing_id` | `3` | Bearing bore, mm. A 693ZZ is 3, which is also the screw: M3. |
| `bearing_t` | `4` | Bearing width, mm. A 693ZZ is 4. |
| `bearing_race_d` | `4.8` | Outside diameter of the bearing's inner race, mm. About 4.8 on a 693ZZ. A1's thrust collar is kept inside this, so it can only ever touch the inner race. |
| `bearing_fit` | `0.1` | Allowance on the bearing seat in the wheel, mm. Negative is interference. A printed hole comes out undersize on its own, so this is not the whole story: 0 was too tight to press a 693ZZ into at all, and 0.1 is what it took to get one in without splitting the boss. |
| `bore_lead_in` | `1` | Depth of the conical lead-in at each end of the bearing seat, mm |
| `screw_len` | `30` | Length of the axle screw, mm: M3 x 30. Everything else follows from it. The nut goes into its cap first until it is flush. A shorter screw then has the head counterbored for whatever is still missing; a longer one makes both caps' flanges thicker instead, each by half the excess, so the head sits flush. Either way the thread ends at the nut cap's face. 22 mm is the shortest the caps take; the render echoes it. |
| `screw_fit` | `"close"` | Clearance fit for the screw through the two axle caps |
| `nut_trap` | `true` | Sink the nut into a hex pocket in the outside of the left axle cap, so it sits inside the cap rather than standing on it — and so it cannot spin while the screw is tightened. |
| `nut_fit` | `0.2` | Extra width for the hex nut pocket, mm, on top of the nut's across-flats size |
| `head_fit` | `0.4` | Extra diameter for the counterbore under the screw head, mm |
| `collar_h` | `0.8` | How far A1's thrust collar stands proud of the pilot behind it, mm. This ring is the only printed surface that touches the bearing. |
| `pilot_gap` | `0.6` | Clearance between the bearing seat and the pilot that traces its profile, mm on diameter |
| `cap_t` | `3` | Thickness of an axle cap's flange, mm. The nut and the screw head sink into it and it is all that holds the cap against the cheek, so it carries the whole clamp load. Both flanges grow past this, by the same amount, when the screw is longer than the caps need (5.1 mm each at `screw_len = 30`). |
| `cap_proud` | `0.1` | How far an axle cap's flange floats off the cheek's outer face, mm. Small and deliberate: this gap is what keeps the clamp inside the cap-bearing-cap stack instead of letting it squeeze the two fork cheeks together onto the wheel. |
| `cap_fit` | `0.15` | Clearance between an axle cap's boss and the hole in the cheek it plugs into, mm on diameter |
| `cap_key` | `0.7` | How much the flat on an axle cap's boss shaves off its radius, mm. That flat is what keys the cap so the nut buried in it cannot spin, and it gives the printed hole a flat roof. |
| `axle_style` | `"screw"` | Which axle caps the print plate and the assembled view use. "screw" is the tested build: an M3 screw and nut clamp the bearing's inner race between a nut cap and a head cap. "pin" is an experiment, with no hardware but the bearing: a screwless cap pushes into each cheek and a short printed pin on its tip goes into the bearing's bore. The frame and the wheels are the same for both. |
| `pin_fit` | `0.1` | Allowance on a pin cap's pin in the bearing's bore, mm on diameter. Negative is interference. The pin is what centres the inner race and, with the boss in its hole, what keeps the cap in. |
| `pin_gap` | `0.4` | Gap left between the tips of the two pins in the middle of the bearing, mm |
| `pin_cap_t` | `2` | Thickness of a pin cap's flange, mm. No nut, no head and no clamp load to carry, so it is much thinner than a screw cap's flange: it only gives a finger something to push on. |
| `axle_boss_wall` | `2.2` | Material left around the cap hole in each fork cheek, mm. The hole is as fat as the pilot, so this is the main strength knob on the cheek — and the boss it leaves must still fit inside the fork leg (asserted against fork_tail). |
| `fork_window` | `true` | Cut a lightening window in each fork leg |
| `cheek_t` | `5` | Thickness of each fork cheek, mm. The cheeks carry the whole wheel load into the beam, so this is the main strength knob; raise beam_w and rack_w to match. |
| `fork_fillet` | `2` | Radius of the fillet in the corner where the beam's end meets the inside of a fork cheek, mm. That corner is the most loaded notch on the frame. 0 leaves it square. |
| `fork_gap` | `0.3` | Gap between a wheel's face and the fork cheek beside it, mm |

## Cargo box

| Parameter | Default | What it does |
|---|---|---|
| `box_h` | `20` | Height of the box walls above the floor plate, mm |
| `box_wall` | `2` | Box wall thickness, mm |
| `box_flare_front` | `23` | How far the box leans out toward the front wheel, bottom to rim, mm. The back wall stays vertical so the box can tuck right up against the handlebar. |
| `box_flare_y` | `3` | How far the box flares outward left and right, bottom to rim, mm |
| `box_collar_h` | `4` | Height of the straight collar at the top of the box the tent grips, mm |
| `box_round` | `3` | Corner rounding radius of the box, mm |

## Rain tent

| Parameter | Default | What it does |
|---|---|---|
| `tent_h` | `26` | Height of the tent above the box rim, mm |
| `tent_wall` | `2` | Tent wall thickness, mm |
| `tent_skirt_h` | `4` | How far the tent skirt reaches down over the box collar, mm. Must not exceed box_collar_h. |
| `tent_fit` | `0.05` | Gap per side between the tent skirt and the box collar, mm. Negative is interference. Higher = looser. -0.25 (a press fit) would not go on; 0.15 went on but was a bit loose. |
| `tent_ledge` | `1` | Width of the ledge inside the tent that rests on the box rim, mm. With a gap round the collar nothing else holds the tent up. It has to land on the flat part of the rim, inside the box wall minus the rim's 0.8 mm inner chamfer. |
| `tent_mirror` | `1` | How much of the box's lean the tent mirrors. 1 makes it an exact mirror: vertical at the back, leaning in toward the front by as much as the box leans out. |
| `tent_window_fb_w` | `30` | Width of the windows in the front and back walls, mm. 0 leaves both solid. The limit here is the tent's width, which is why these are narrower than the side windows. |
| `tent_window_fb_h` | `18` | Height of the front and back windows, mm |
| `tent_window_side_w` | `34` | Width of the windows in the left and right walls, mm. 0 leaves both solid. These look along the length of the tent, so there is far more room for them. |
| `tent_window_side_h` | `18` | Height of the side windows, mm |
| `tent_window_z` | `12` | Height of every window's centre above the box rim, mm |
| `tent_window_cross` | `true` | Put a cross of mullions in the middle of each side window, like a house window |
| `tent_window_bar_t` | `2.4` | Thickness of those mullion bars, mm |

## Kickstand

| Parameter | Default | What it does |
|---|---|---|
| `kickstand` | `false` | Add a kickstand stub so the bike parks leaning instead of falling flat |
| `kickstand_y` | `14` | How far the kickstand foot reaches out to the left, mm |
| `kickstand_t` | `4` | Thickness of the kickstand stub, mm |
| `kickstand_x` | `30` | X position of the kickstand, mm |

## Lettering

The word itself (`badge_text`) and its on/off switch (`show_badge`) are the public
parameters at the top of this page. These shape it:

| Parameter | Default | What it does |
|---|---|---|
| `badge_font` | `"Liberation Sans:style=Bold"` | Font for that word, as "family:style=...". Liberation Sans ships with OpenSCAD itself, so it is the one family that resolves on any machine; anything else must be installed. |
| `badge_size` | `6` | Size of the lettering on the cargo box, mm. This is the font's em, so the capitals come out at roughly 0.7 of it and the whole badge is badge_size + 2 x (gap + outline) tall. |
| `badge_roof_size` | `5` | Size of the lettering sunk into the tent roof, mm. The roof is the smaller of the two faces, so this is normally the smaller number. |
| `badge_gap` | `2` | Gap between the letters and the outline around them, mm. Open it far enough and the outline stops tracing each letter and closes into one rounded shape around the whole word; too tight and it can leave a crumb inside a closed letter like "C". |
| `badge_frame_t` | `1.2` | Thickness of that outline, mm |
| `badge_depth` | `0.8` | How far the cargo-box lettering stands proud of the wall, and how deep the tent-roof lettering is sunk into the roof, mm |
| `badge_z` | `14` | Height of the lettering's centre above the bottom of the cargo box, mm |
| `badge_em` | `0.7` | Average glyph width as a fraction of badge_size. OpenSCAD cannot measure text, so this is the only way the model can check the word fits its face. Liberation Sans Bold is about 0.7; a condensed font wants less, a wide one more. |

## Fit

| Parameter | Default | What it does |
|---|---|---|
| `stud_rescale` | `1` | Resize the DUPLO studs only, to tune clutch power for your printer. 1.03 = 3% wider. |
| `wall_splines_rescale` | `1` | Resize the length of the socket wall splines. The LEGO.scad author notes 0.3 for Bambu + PETG. |

## Printing

| Parameter | Default | What it does |
|---|---|---|
| `bottom_chamfer` | `0.6` | Chamfer on bed-facing edges (helps against elephant foot), mm |
| `plate_gap` | `8` | Gap between pieces in the "plate" layout, mm |
