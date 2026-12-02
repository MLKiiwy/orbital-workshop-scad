// LEGO DUPLO bakfiets — part W, the wheel: tread, dished web, hub boss and bearing seat
// SPDX-License-Identifier: CC-BY-NC-SA-4.0
// =====================================================================
//  Part W — Wheel (x2, two sizes). wheel_part(d) builds either one:
//  the rear at wheel_d, the front at front_wheel_ratio of it.
//
//    W1  tread ring      the only part that touches the floor
//    W2  web             the disc between tread and hub, with lightening holes
//    W3  hub boss        full width, and thick enough to hold the bearing
//    W4  bearing seat    the bore a 693ZZ presses into, with a lead-in each end
//    W5  tread pattern   a BOSL2 texture cut into W1's outer face
//
//  Print orientation: axis = Z, lying flat. Either face may go down.
//
//  The wheel is symmetric about its own mid-plane: W2 sits CENTRED in the
//  tread rather than at one end, so each face is dished between the tread
//  ring and the hub boss, and W4 runs straight through the middle. There is
//  no right way round and no overhang anywhere -- every surface is either a
//  vertical wall, the bed, or a 45-degree chamfer into the dish.
//
//  The wheel does not touch the fork at all. It runs on a steel bearing
//  pressed into W4, whose inner race part F7 clamps; the outer race turns
//  with the wheel and nothing presses on it.
//
//  Part of lego-duplo-bakfiets.scad, which owns the parameters and the
//  library includes. Included, not used — it reads the parameters from
//  the main file's scope and so cannot be rendered on its own.
// =====================================================================

// --- derived ---------------------------------------------------------
// W2 is centred, so what is left either side of it is the dish. Its 45-degree chamfer is
// what keeps the bed-facing one printable: see the bridge note under part W in README.md.
dish_depth = (wheel_w - web_t) / 2;
// W5: BOSL2 takes the texture name or undef for a plain cylinder, so "none" maps to undef
// rather than branching the geometry. tex_inset keeps the pattern entirely inside the
// nominal radius: the blocks' tops sit at wheel_d/2 and the grooves go in from there.
tread_tex  = wheel_texture == "none" ? undef : wheel_texture;

// One module makes both wheels, so everything that depends on the diameter has to be
// worked out from it. The small front wheel has no room for lightening holes.
function wheel_hub_r() = hub_d / 2;
function wheel_rim_r(d) = d / 2 - tread_t;
function wheel_hole_d(d) = min(spoke_hole_d, wheel_rim_r(d) - wheel_hub_r() - 2 * spoke_web_min);
function wheel_hole_r(d) = (wheel_hub_r() + wheel_rim_r(d)) / 2;
function wheel_holes(d) =
    let (hd = wheel_hole_d(d), hr = wheel_hole_r(d))
    spoke_holes < 1 || hd < 3 || (spoke_holes > 1 && 2 * hr * sin(180 / spoke_holes) < hd + spoke_web_min)
        ? 0
        : spoke_holes;

// --- validation ------------------------------------------------------
assert(
    wheel_d >= 32,
    "wheel_d must be >= 32 mm: a smaller rear wheel fits the 31.7 mm small-parts test cylinder. The front wheel is deliberately smaller than that -- see the README on who this bike is for"
);
assert(
    front_wheel_d >= hub_d + 2 * tread_t + 2,
    "the front wheel is too small to hold a bearing: raise front_wheel_ratio, or lower hub_d or tread_t"
);
assert(front_wheel_ratio <= 1, "front_wheel_ratio above 1 makes the front wheel the big one: swap wheel_d instead");
assert(
    hub_d >= bearing_od + 3.2,
    "hub_d leaves under 1.6 mm of wall around the bearing seat, which will split on the press: raise hub_d"
);
assert(web_t <= wheel_w, "web_t cannot exceed wheel_w: the web is inside the tread, not wider than it");
assert(
    web_t >= 1.6,
    "web_t must be >= 1.6 mm: the web is all that carries the wheel load from the tread into the hub"
);
assert(
    dish_depth == 0 || dish_depth >= 0.4,
    "the dish is too shallow to print as anything but a blur: raise it past 0.4 mm or close it up with web_t = wheel_w"
);
assert(
    bore_band >= bearing_t + 0.4,
    "the straight part of the bearing seat is shorter than the bearing: lower bore_lead_in or raise wheel_w"
);
assert(
    bore_d + 2 * bore_lead_in < hub_d - 1.6,
    "the bearing seat's lead-in cone opens out wider than the hub boss can take: lower bore_lead_in or raise hub_d"
);
assert(
    wheel_texture == "none" || tread_tex_depth <= tread_t - 1,
    "tread_tex_depth cuts the tread ring down to under 1 mm at the bottom of the grooves: deepen tread_t or shallow the texture"
);

echo(
    str(
        "W wheels: rear ",
        wheel_d,
        " mm with ",
        wheel_holes(wheel_d),
        " holes, front ",
        front_wheel_d,
        " mm (",
        front_wheel_ratio * 100,
        "% of it) with ",
        wheel_holes(front_wheel_d),
        "; both ",
        wheel_w,
        " mm wide, each face dished ",
        dish_depth,
        " mm"
    )
);
echo(
    str(
        "W4 bearing seat: ",
        bore_d,
        " mm bore with a ",
        bore_band,
        " mm straight band in a ",
        hub_d,
        " mm boss. Press each bearing ",
        wheel_w / 2 - bearing_t / 2,
        " mm below the face to centre it"
    )
);

// --- part W ----------------------------------------------------------
// d is the wheel's outside diameter: wheel_d for the rear, front_wheel_d for the front.
module wheel_part(d) {
    n  = wheel_holes(d);
    hd = wheel_hole_d(d);
    difference() {
        union() {
            // W1 + W5: tread ring, with the tread pattern cut into its outer face.
            // A textured cylinder is faceted by the texture's own sampling, not by $fn,
            // so the bore is cut separately and keeps the full $fn.
            difference() {
                cyl(
                    d = d,
                    h = wheel_w,
                    chamfer = bottom_chamfer,
                    texture = tread_tex,
                    tex_size = [tread_tex_size, tread_tex_size],
                    tex_depth = tread_tex_depth,
                    tex_inset = true
                );
                cyl(d = d - 2 * tread_t, h = wheel_w + ovr, $fn = $fn);
            }
            // W2: web, centred in the tread and overlapping into the ring. The chamfer at
            // its rim is the outer wall of the dish on both faces -- 45 degrees, so the
            // bed-facing one starts its bridge off a slope instead of a step.
            cyl(d = d - 2 * tread_t + 1, h = web_t, chamfer = dish_depth > 0 ? dish_depth : undef);
            // W3: hub boss, full width, so the bearing seat has material all the way
            cyl(d = hub_d, h = wheel_w);
        }
        // W4: the bearing seat, straight through -- which is what keeps the wheel
        // symmetric -- with a conical lead-in at each end so the bearing starts square
        // and only has to be pressed over the straight band in the middle.
        cyl(d = bore_d, h = wheel_w + ovr);
        zflip_copy()
            up(wheel_w / 2 - bore_lead_in)
                cyl(d1 = bore_d, d2 = bore_d + 2 * bore_lead_in, h = bore_lead_in + eps, anchor = BOTTOM);
        // W2: lightening holes, straight through both dishes and the web
        if (n > 0)
            zrot_copies(n = n) right(wheel_hole_r(d)) cyl(d = hd, h = wheel_w + ovr, chamfer = 0.4);
    }
}
