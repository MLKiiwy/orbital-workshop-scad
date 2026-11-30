// LEGO DUPLO bakfiets — part W, the wheel: tread, web, hub boss and captive snap peg
// SPDX-License-Identifier: CC-BY-NC-SA-4.0
// =====================================================================
//  Part W — Wheel (x2, identical).
//
//    W1  tread ring      the only part that touches the floor
//    W2  web             the disc between tread and hub, with lightening holes
//    W3  hub boss        stands proud of the tread and rubs on the fork cheek
//    W4  snap peg        shaft + flat-shelved barb, split by a cross slot
//    W5  tread pattern   a BOSL2 texture cut into W1's outer face
//
//  Print orientation: axis = Z, tread on the bed, peg pointing up.
//
//  The peg is longer than the gap between the fork cheeks, so the wheel can
//  never be slid in sideways: it is fed up into the fork from below and the
//  axle pressed past the dropout neck (part F7). After that it is permanent.
//
//  Part of lego-duplo-bakfiets.scad, which owns the parameters and the
//  library includes. Included, not used — it reads the parameters from
//  the main file's scope and so cannot be rendered on its own.
// =====================================================================

// --- derived ---------------------------------------------------------
hub_h      = wheel_w + hub_proud;
peg_barb_z = cheek_t + snap_play; // barb underside, measured from the hub top
peg_len    = peg_barb_z + barb_cone_h;
peg_top    = hub_h + peg_len; // absolute tip height, for the echo
spoke_r    = (hub_d / 2 + (wheel_d / 2 - tread_t)) / 2;
// W5: BOSL2 takes the texture name or undef for a plain cylinder, so "none" maps to undef
// rather than branching the geometry. tex_inset keeps the pattern entirely inside the
// nominal radius: the blocks' tops sit at wheel_d/2 and the grooves go in from there.
tread_tex  = wheel_texture == "none" ? undef : wheel_texture;

// --- validation ------------------------------------------------------
assert(
    wheel_d >= 32,
    "wheel_d must be >= 32 mm: a smaller wheel fits the 31.7 mm small-parts test cylinder and is a choking hazard for under-3s"
);
assert(axle_hole_d > axle_d, "axle_hole_d must be larger than axle_d so the wheel can spin");
assert(barb_d > axle_hole_d + 0.4, "barb_d must exceed axle_hole_d or the wheel will not stay on");
assert(barb_d < hub_d, "barb_d must be smaller than hub_d");
assert(slot_depth < hub_h - web_t, "slot_depth must not cut through the wheel web");
assert(
    wheel_texture == "none" || tread_tex_depth <= tread_t - 1,
    "tread_tex_depth cuts the tread ring down to under 1 mm at the bottom of the grooves: deepen tread_t or shallow the texture"
);

echo(
    str(
        "W peg: hub top ",
        hub_h,
        " barb at ",
        hub_h + peg_barb_z,
        " tip ",
        peg_top,
        " mm"
    )
);
echo(
    str("W snap: petal length ", slot_depth + peg_barb_z, " mm must flex ", (barb_d - axle_hole_d) / 2, " mm per side")
);

// --- W4: snap peg ----------------------------------------------------
// Shaft, flat retaining shelf, lead-in cone. The flex slot is cut in wheel_part(),
// so that it can run on down into the hub and give the petals room to bend.
module wheel_snap_peg() {
    cyl(d = axle_d, h = peg_barb_z, anchor = BOTTOM);
    up(peg_barb_z) cyl(d1 = barb_d, d2 = axle_d, h = barb_cone_h, anchor = BOTTOM);
}

// --- part W ----------------------------------------------------------
module wheel_part() {
    difference() {
        union() {
            // W1 + W5: tread ring, with the tread pattern cut into its outer face.
            // A textured cylinder is faceted by the texture's own sampling, not by $fn,
            // so the bore is cut separately and keeps the full $fn.
            difference() {
                cyl(
                    d = wheel_d,
                    h = wheel_w,
                    chamfer = bottom_chamfer,
                    anchor = BOTTOM,
                    texture = tread_tex,
                    tex_size = [tread_tex_size, tread_tex_size],
                    tex_depth = tread_tex_depth,
                    tex_inset = true
                );
                cyl(d = wheel_d - 2 * tread_t, h = wheel_w + ovr, anchor = BOTTOM, $fn = $fn);
            }
            // W2: web, overlapping into the ring
            cyl(d = wheel_d - 2 * tread_t + 1, h = web_t, chamfer1 = bottom_chamfer, anchor = BOTTOM);
            // W3: hub boss
            cyl(d = hub_d, h = hub_h, chamfer2 = 0.6, anchor = BOTTOM);
            // W4: snap peg
            up(hub_h - eps)
                wheel_snap_peg();
        }
        // W2: lightening holes
        if (spoke_holes > 0)
            zrot_copies(n = spoke_holes)
                right(spoke_r)
                    cyl(d = spoke_hole_d, h = web_t + ovr, anchor = BOTTOM, chamfer = 0.4);
        // W4: cross slot — four petals, rooted slot_depth down inside the hub
        up(hub_h - slot_depth)
            for (a = [0, 90])
                zrot(a)
                    cuboid([slot_w, barb_d + ovr, slot_depth + peg_len + ovr], anchor = BOTTOM);
    }
}
