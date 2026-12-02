// LEGO DUPLO bakfiets — part B, the cargo box: flared shell, tent collar, DUPLO floor
// SPDX-License-Identifier: CC-BY-NC-SA-4.0
// =====================================================================
//  Part B — Cargo box (x1).
//
//    B1  shell           the flared walls, vertical at the back
//    B2  collar          the straight band at the rim that part T grips
//    B3  floor           a real 2x2 DUPLO plate: sockets down onto part F2,
//                        studs up INSIDE the box so a figure clicks in
//    B4  badge           badge_text raised on both side walls (parts/badge.scad)
//
//  Modelled in ride position, relative to the centre of the frame deck
//  (the main file puts it at x = deck_x). Prints floor-down.
//
//  The box is deliberately lopsided, the way a real bakfiets box is: the
//  back wall is vertical so it can tuck up against the handlebar, and the
//  front face leans out over the front wheel.
//
//  Part of lego-duplo-bakfiets.scad, which owns the parameters and the
//  library includes. Included, not used — it reads the parameters from
//  the main file's scope and so cannot be rendered on its own.
// =====================================================================

// --- derived ---------------------------------------------------------
box_z0        = beam_z1;
box_floor_top = box_z0 + duplo_plate_h; // top of the box's floor plate
box_rim_z     = box_floor_top + box_h;
box_flare_top_z = box_rim_z - box_collar_h;

box_bot_xy  = pad_xy + 2 * box_wall;
box_top_x   = box_bot_xy + box_flare_front;
box_top_y   = box_bot_xy + 2 * box_flare_y;
// The slope runs the full height of the box and only on the front face. box_shift is how
// far the top face's centre sits forward of the bottom face's centre.
box_shift   = box_flare_front / 2;
box_flare_h = box_flare_top_z - box_z0;
box_rear_x  = -box_bot_xy / 2; // vertical back wall, relative to deck_x
box_front_b = box_bot_xy / 2;  // bottom front corner

// B4: a prismoid's side face is planar and its normal has no X component, so the badge
// only has to be tilted back by the wall's lean to lie flush on it, whatever its X.
box_side_lean  = atan(box_flare_y / box_flare_h);
box_badge_z    = box_z0 + badge_z;
// the side wall's own surface at that height, and how much flat wall there is to play
// with between the two rounded vertical corners
box_badge_y    = box_oy(box_badge_z) / 2;
box_badge_room = box_ox(box_badge_z) - 2 * box_round;

// Fraction of the flare reached at height z, and the outer section there.
function box_t(z) = min(1, max(0, (z - box_z0) / box_flare_h));
function box_ox(z) = box_bot_xy + box_flare_front * box_t(z);
function box_oy(z) = box_bot_xy + 2 * box_flare_y * box_t(z);
function box_cx(z) = box_flare_front * box_t(z) / 2;

// Perpendicular distance from the front wheel's centre to the box's sloped front face.
// The box is meant to overhang the wheel, so this replaces a plain horizontal clearance.
front_face_d =
    abs(box_flare_front * (front_axle_z - box_z0) - box_flare_h * (wheelbase - deck_x - box_front_b)) /
        norm([box_flare_front, box_flare_h]);

// --- validation ------------------------------------------------------
assert(box_wall >= 0.9, "box_wall must be >= 0.9 mm (2 extrusion lines at 0.45 mm)");
assert(
    box_bot_xy - 2 * box_wall >= pad_xy - 1,
    "cargo box interior is narrower than a 2x2 DUPLO brick: reduce box_wall"
);
assert(box_h > box_collar_h + 4, "box_h must leave room for the flare below the collar");
assert(deck_x + box_rear_x > wheel_d / 2 + 2, "cargo box overlaps the rear wheel: increase deck_x");
assert(
    front_face_d > front_wheel_d / 2 + 1,
    "the box front face cuts into the front wheel: reduce box_flare_front or deck_x"
);
assert(
    box_flare_front <= box_flare_h,
    "the box front face leans out past 45 degrees and will not print: raise box_h or lower box_flare_front"
);
assert(
    !badge_on || badge_w(badge_size) <= box_badge_room,
    str(
        "the badge is wider than the cargo box side it sits on (about ",
        badge_w(badge_size),
        " mm against ",
        box_badge_room,
        " mm of flat wall): shorten badge_text, lower badge_size or raise badge_z into the wider part of the flare"
    )
);
assert(
    !badge_on || badge_z - badge_h(badge_size) / 2 > 0,
    "the badge hangs off the bottom edge of the cargo box: raise badge_z or lower badge_size"
);
assert(
    !badge_on || box_badge_z + badge_h(badge_size) / 2 < box_flare_top_z,
    "the badge runs up into the straight collar the tent grips, where the wall stops leaning: lower badge_z or badge_size"
);
assert(!badge_on || badge_root < box_wall, "badge_root is deeper than box_wall: the badge would break into the box");

echo(str("B interior at the studs = ", box_bot_xy - 2 * box_wall, " mm (a 2x2 DUPLO brick needs ", pad_xy, ")"));
echo(
    str(
        "B4 badge \"",
        badge_word,
        "\" is about ",
        badge_w(badge_size),
        " x ",
        badge_h(badge_size),
        " mm on ",
        box_badge_room,
        " mm of flat box side (estimated from badge_em, not measured)"
    )
);

// --- shared box helper ------------------------------------------------
// One horizontal slice of the box shell between two heights. inset1/inset2 pull the
// section in from the outer surface, which is how the interior and the under-floor
// hollow are cut. The back wall is vertical; only the front leans out.
module box_section(z0, z1, inset1 = 0, inset2 = undef) {
    i2 = is_undef(inset2) ? inset1 : inset2;
    up(z0)
        right(box_cx(z0))
            prismoid(
                size1 = [box_ox(z0) - 2 * inset1, box_oy(z0) - 2 * inset1],
                size2 = [box_ox(z1) - 2 * i2, box_oy(z1) - 2 * i2],
                shift = [box_cx(z1) - box_cx(z0), 0],
                h = z1 - z0,
                rounding = max(0.1, box_round - min(inset1, i2)),
                anchor = BOTTOM
            );
}

// --- B1 + B2: shell and collar ----------------------------------------
module box_shell() {
    // leave a floor slab between the interior and the hollow under it
    under_top = box_floor_top - box_wall;
    difference() {
        union() {
            // Chamfer on the bed-facing edge, then the sloped shell, then the straight
            // collar. These must be separate sections: a prismoid interpolates linearly,
            // so one call spanning both would leave the collar tapered and the tent
            // would have nothing parallel to grip.
            box_section(box_z0, box_z0 + bottom_chamfer, bottom_chamfer, 0);
            box_section(box_z0 + bottom_chamfer, box_flare_top_z);
            box_section(box_flare_top_z - eps, box_rim_z);
        }
        // the interior, with its floor at box_floor_top across the whole footprint
        box_section(box_floor_top, box_flare_top_z, box_wall);
        box_section(box_flare_top_z - eps, box_rim_z + ovr, box_wall);
        // hollow out the skirt under the floor, leaving the DUPLO plate's seat
        box_section(box_z0 - ovr, under_top, box_wall + 0.4);
        // rim chamfer
        up(box_rim_z - 0.8)
            right(box_shift)
                rect_tube(
                    size = [box_top_x + ovr, box_top_y + ovr],
                    isize1 = [box_top_x - 2 * box_wall, box_top_y - 2 * box_wall],
                    isize2 = [box_top_x - 2 * box_wall + 1.6, box_top_y - 2 * box_wall + 1.6],
                    h = 0.8 + eps,
                    anchor = BOTTOM
                );
    }
}

// --- B3: floor --------------------------------------------------------
// A real 2x2 DUPLO plate, sockets down, studs up inside.
module box_floor() {
    up(box_z0) duplo_plate_2x2("open");
}

// --- B4: badge --------------------------------------------------------
// The same slab on both walls. s = -1 is the left (-Y) wall, which badge_slab() already
// faces; s = +1 turns it round with zrot(180), which flips its X with it so the word
// still reads left to right seen from that side. The xrot lies it back on the lean.
module box_badge() {
    if (badge_on) for (s = [-1, 1])
        translate([box_cx(box_badge_z), s * box_badge_y, box_badge_z])
            xrot(-s * box_side_lean)
                zrot(s > 0 ? 180 : 0)
                    badge_slab(badge_size, badge_depth, badge_root);
}

// --- part B -----------------------------------------------------------
module box_part() {
    box_shell();
    box_floor();
    box_badge();
}
