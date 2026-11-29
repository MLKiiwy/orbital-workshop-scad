// LEGO DUPLO bakfiets — part F, the frame: beam, deck, rider stand, rack, handlebar, forks
// SPDX-License-Identifier: CC-BY-NC-SA-4.0
// =====================================================================
//  Part F — Frame (x1). The whole bike minus the box, the tent and the
//  two wheels, printed as one flat-bottomed piece.
//
//    F1  main beam        the flat spine, one DUPLO plate thick
//    F2  cargo deck       2x2 DUPLO studs up; part B clicks onto it
//    F3  rider stand      a stud per foot plus the wall between the legs
//    F4  rear rack        two studs over the back wheel (rear_rack)
//    F5  steering         column, handlebar fan and grips
//    F6  fork legs        one cheek each side of each wheel, mirrored
//    F7  dropouts         axle hole + pinch neck + lead-in slot, right cheek
//    F8  kickstand        optional parking stub (kickstand)
//
//  Modelled in ride position (origin = rear axle centre, on the ground);
//  the main file drops it to the bed for printing.
//
//  Part of lego-duplo-bakfiets.scad, which owns the parameters and the
//  library includes. Included, not used — it reads the parameters from
//  the main file's scope and so cannot be rendered on its own.
// =====================================================================

// --- derived ---------------------------------------------------------
// Symmetric fork: a cheek each side of the wheel, which is centred on the bike midplane.
// Only the right-hand cheek is drilled; the left one is a tilt stop.
fork_y0 = wheel_w / 2 + hub_proud + fork_gap;
fork_y1 = fork_y0 + cheek_t;
fork_yc = (fork_y0 + fork_y1) / 2;
boss_d  = axle_hole_d + 2 * 3.2;

// How far each fork plate reaches out past its axle, and so the half-width of the arch
// it throws over that axle, mm. Also what sets the printed length of the frame.
fork_tail = 8;

// Handlebar grips: a little fatter than the bar itself, so they are what the box and
// tent have to clear, not the tube.
grip_d = tube_d * 1.15;

beam_x0 = ceil(wheel_d / 2) + 2;
beam_x1 = wheelbase - ceil(wheel_d / 2) - 1;

// printed extents of the frame, used by the print-plate layout
// The rack reaches further back than the fork does once rack_len grows, so it, not the
// wheel, can set the rear end of the printed frame.
frame_x_min  = min(-fork_tail, rear_rack ? rack_x - rack_len / 2 : -fork_tail);
frame_x_max  = wheelbase + fork_tail;
frame_y_half = max(beam_w / 2, fork_y1, bar_w / 2, rider_w / 2, rack_w / 2, kickstand ? kickstand_y : 0);

// --- validation ------------------------------------------------------
assert(axle_z > ground_clearance, "wheel radius must exceed ground_clearance");
assert(beam_x1 > beam_x0 + pad_xy, "wheelbase is too short for the frame beam");
assert(deck_x - pad_xy / 2 > beam_x0 && deck_x + pad_xy / 2 < beam_x1, "the 2x2 deck must sit within the frame beam");
assert(fork_y0 > wheel_w / 2 + hub_proud, "the fork cheeks would foul the wheel hub: raise fork_gap");
assert(dropout_pinch > 0.1, "dropout_pinch must bite, or the wheel will fall back out of the slot");
assert(dropout_pinch < axle_d / 4, "dropout_pinch is so deep the axle cannot be pressed past the neck");
assert(axle_z - axle_hole_d / 2 - dropout_neck_h > beam_z0, "no room below the axle for the dropout neck");
assert(rider_wall_t < duplo_pitch - duplo_stud_d, "rider_wall_t is too thick to fit between the two foot studs");
assert(rider_z > beam_z1, "rider_z must be above the top of the beam");
assert(
    rider_x - rider_len / 2 > wheel_d / 2 + 1,
    "the rider's footrest would foul the rear wheel: raise rider_x or shorten rider_len"
);
assert(!rear_rack || rack_z - rack_t > wheel_top_z + 1, "the rear rack would foul the back wheel: raise rack_z");
assert(!rear_rack || rack_len >= 2 * duplo_pitch, "rack_len must be at least two DUPLO pitches to carry its two studs");
assert(!rear_rack || rack_w >= duplo_pitch, "rack_w is too narrow for a DUPLO piece");
assert(!rear_rack || rack_base_inset < rack_len / 2 - 2, "rack_base_inset is too large for rack_len");
assert(!rear_rack || rack_w / 2 <= fork_y1, "the rack platform overhangs its stays: reduce rack_w");
assert(
    !rear_rack || rack_x + rack_len / 2 < rider_x - rider_len / 2,
    "the rear rack runs into the rider's footrest: lower rack_x or rack_len"
);

echo(
    str(
        "F dropout: neck ",
        axle_d - dropout_pinch,
        " mm vs axle ",
        axle_d,
        " mm -> press past ",
        dropout_pinch / 2,
        " mm per side; cheeks at +/-",
        fork_y0,
        " -> +/-",
        fork_y1
    )
);
echo(
    str(
        "F3 rider: foot studs ",
        duplo_pitch,
        " mm apart at z=",
        rider_z,
        ", straddle wall ",
        rider_wall_t,
        " mm thick in a ",
        duplo_pitch - duplo_stud_d,
        " mm gap"
    )
);
echo(
    str(
        "F4 rack: two studs at x=",
        rack_x - duplo_pitch / 2,
        " and ",
        rack_x + duplo_pitch / 2,
        ", platform clears the rear tyre by ",
        rack_z - rack_t - wheel_top_z,
        " mm"
    )
);

// --- shared frame helpers --------------------------------------------
// A frame tube: a capsule between two [x, z] points, w wide in Y.
module member(p1, p2, d, w) {
    hull() {
        translate([p1[0], 0, p1[1]]) ycyl(d = d, l = w);
        translate([p2[0], 0, p2[1]]) ycyl(d = d, l = w);
    }
}

// A flat plate in the X/Z plane, extruded in Y, with rounded corners.
module xz_plate(pts, r, yc, t) {
    translate([0, yc, 0])
        xrot(90)
            linear_extrude(height = t, center = true)
                polygon(round_corners(pts, radius = r, closed = true, $fn = 16));
}

// --- F1: main beam ----------------------------------------------------
module frame_beam() {
    translate([(beam_x0 + beam_x1) / 2, 0, beam_z0])
        cuboid(
            [beam_x1 - beam_x0, beam_w, duplo_plate_h],
            chamfer = bottom_chamfer,
            edges = BOTTOM,
            anchor = BOTTOM
        );
}

// --- F2: cargo deck ---------------------------------------------------
// The 2x2 stud deck, trimmed to a 45-degree flare so it prints unsupported.
module frame_deck() {
    intersection() {
        union() {
            up(beam_z0) duplo_plate_2x2("closed");
            // guarantee a solid body under the studs
            up(beam_z0)
                cuboid([pad_xy, pad_xy, duplo_plate_h], anchor = BOTTOM);
        }
        union() {
            up(beam_z0)
                prismoid(size1 = [pad_xy, beam_w], size2 = [pad_xy, pad_xy], h = duplo_plate_h, anchor = BOTTOM);
            up(beam_z1 - eps) cuboid([pad_xy, pad_xy, duplo_stud_h + ovr], anchor = BOTTOM);
        }
    }
}

// --- F3: rider stand --------------------------------------------------
// Where the rider stands: a footrest each side carrying one DUPLO stud, with a low
// rounded wall down the middle for the figure to straddle. The studs are one DUPLO
// pitch apart, so a figure's two feet clip straight onto them.
module frame_rider_stand() {
    // platform, flaring out from the beam at well under 45 degrees
    translate([rider_x, 0, beam_z0])
        prismoid(
            size1 = [rider_len, beam_w - 0.4],
            size2 = [rider_len, rider_w],
            h = rider_z - beam_z0,
            rounding = 2,
            anchor = BOTTOM
        );
    // one stud per foot
    ycopies(n = 2, spacing = duplo_pitch)
        translate([rider_x, 0, rider_z - eps])
            duplo_stud();
    // the wall that goes between the figure's legs
    hull() {
        translate([rider_x, 0, rider_z - eps]) cuboid([rider_len, rider_wall_t, eps], anchor = BOTTOM);
        translate([rider_x, 0, rider_z + rider_wall_h - rider_wall_t / 2]) xcyl(d = rider_wall_t, l = rider_len * 0.75);
    }
}

// --- F4: rear rack ----------------------------------------------------
// Rack over the back wheel carrying TWO studs in line with the frame, so a 2x1 DUPLO
// piece sits on it. A side plate in each cheek plane carries it: narrow where it meets
// the rear fork and flaring outward going up, which both matches a real rack's stays and
// keeps every overhang well under 45 degrees, so the platform can reach out past the
// fork at each end without support. The plates are clear of the tyre in Y; the platform
// bridges the gap between them.
module frame_rear_rack() {
    base_f = rack_x + rack_len / 2 - rack_base_inset;
    base_r = rack_x - rack_len / 2 + rack_base_inset;
    base_z = axle_z + 2; // above the dropout slot, so cutting it leaves the plate whole
    yflip_copy() difference() {
        xz_plate(
            [
                [base_r, base_z], [base_f, base_z],
                [rack_x + rack_len / 2, rack_z], [rack_x - rack_len / 2, rack_z]
            ],
            3,
            fork_yc,
            cheek_t
        );
        // lightening window, apex up so its ceiling is two steep slopes
        if (fork_window)
            xz_plate(
                [
                    [rack_x - 7, base_z + 4], [rack_x + 7, base_z + 4],
                    [rack_x, rack_z - rack_t - 2]
                ],
                2,
                fork_yc,
                cheek_t + ovr * 2
            );
    }
    translate([rack_x, 0, rack_z - rack_t])
        cuboid([rack_len, rack_w, rack_t], rounding = 2, edges = "Z", anchor = BOTTOM);
    xcopies(n = 2, spacing = duplo_pitch) translate([rack_x, 0, rack_z - eps]) duplo_stud();
}

// --- F5: steering column, handlebar fan and grips ---------------------
module frame_steering() {
    member([bar_x + 3, beam_z0 + tube_d / 2], [bar_x, bar_z - bar_fan_h], tube_d, beam_w * 0.7);
    // fan from the steering column out to the bar, with a hole through the middle
    // so it reads as two arms. The hole's apex points up, so its ceiling is two
    // slopes steeper than 45 degrees and it prints unsupported.
    difference() {
        hull() {
            translate([bar_x, 0, bar_z - bar_fan_h]) ycyl(d = tube_d, l = beam_w * 0.7);
            translate([bar_x, 0, bar_z]) ycyl(d = tube_d * 0.8, l = bar_w);
        }
        if (bar_hole_w > 0) hull() {
            translate([bar_x, 0, bar_z - 3.5]) xcyl(d = 3, l = tube_d * 4);
            ycopies(n = 2, spacing = bar_hole_w)
                translate([bar_x, 0, bar_z - 3.5 - bar_hole_h])
                    xcyl(d = 3, l = tube_d * 4);
        }
    }
    // grips
    translate([bar_x, 0, bar_z])
        ycopies(n = 2, spacing = bar_w - 4)
            ycyl(d = grip_d, l = 4, rounding = 1);
}

// --- F6: fork legs ----------------------------------------------------
// One cheek each side of each wheel, mirrored about the midplane.
module frame_fork_legs() {
    yflip_copy() {
        // Rear: the same slim leg as the front -- a low run along the beam, a
        // foot wide enough to straddle the dropout, and a lightening window.
        difference() {
            xz_plate(
                [
                    [-fork_tail, beam_z0], [beam_x0 + 6, beam_z0],
                    [beam_x0 + 6, beam_z1], [12, beam_z1],
                    [fork_tail, axle_z + 3], [0, axle_z + 7], [-fork_tail, axle_z + 3]
                ],
                3,
                fork_yc,
                cheek_t
            );
            if (fork_window) xz_plate(
                [
                    [12, beam_z0 + 1.5], [23, beam_z0 + 1.5],
                    [17.5, beam_z0 + 7.5]
                ],
                1.5,
                fork_yc,
                cheek_t + ovr * 2
            );
        }
        // Front: a slim fork leg. The tall slab that used to rise alongside the
        // box is gone, so the box can lean out over the wheel; what is left is a
        // bed-contact foot wide enough to straddle the dropout slot, plus a low
        // run back along the beam.
        difference() {
            xz_plate(
                [
                    [beam_x1 - 6, beam_z0], [wheelbase + fork_tail, beam_z0],
                    [wheelbase + fork_tail, axle_z + 3], [wheelbase, axle_z + 7],
                    [wheelbase - fork_tail, axle_z + 3], [wheelbase - 12, beam_z1],
                    [beam_x1 - 6, beam_z1]
                ],
                3,
                fork_yc,
                cheek_t
            );
            // lightening window; apex up so its ceiling is two 45-degree slopes
            if (fork_window)
                xz_plate(
                    [
                        [wheelbase - 18, beam_z0 + 1.5], [wheelbase - 7, beam_z0 + 1.5],
                        [wheelbase - 12.5, beam_z0 + 7.5]
                    ],
                    1.5,
                    fork_yc,
                    cheek_t + ovr * 2
                );
        }
        // axle bosses
        for (x = [0, wheelbase])
            translate([x, fork_yc, axle_z])
                ycyl(d = boss_d, l = cheek_t);
    }
}

// --- F7: dropout ------------------------------------------------------
// A bicycle dropout: the axle hole, a neck just below it that is deliberately NARROWER
// than the axle, and a lead-in slot running down out of the bottom edge of the cheek.
// The wheel is fed up into the fork from below and the axle is pressed past the neck,
// after which it cannot drop back out; the bike's own weight seats it in the hole.
// Only the right-hand cheek is cut -- the left one stays solid and limits wheel tilt.
module frame_dropout() {
    neck_w   = axle_d - dropout_pinch; // narrower than the axle on purpose
    neck_top = axle_z - axle_hole_d / 2;
    neck_bot = neck_top - dropout_neck_h;
    slot_bot = beam_z0 - ovr; // open at the bottom edge of the cheek
    t        = cheek_t + ovr * 2;
    translate([0, fork_yc, 0]) {
        // the axle hole itself
        up(axle_z)
            ycyl(d = axle_hole_d, l = t, chamfer = 0.5);
        // the neck the axle has to be pressed through
        up((neck_top + neck_bot) / 2)
            cuboid(
                [neck_w, t, dropout_neck_h],
                rounding = min(neck_w, dropout_neck_h) / 2 - 0.01,
                edges = "Y"
            );
        // lead-in slot below the neck, open at the bottom
        up((neck_bot + slot_bot) / 2)
            cuboid([axle_hole_d, t, neck_bot - slot_bot], anchor = CENTER);
    }
}

// --- F8: kickstand ----------------------------------------------------
// Its foot is coplanar with the underside of the frame, not reaching the ground, so the
// frame stays printable as one flat-bottomed piece. The bike parks leaning on it.
module frame_kickstand() {
    hull() {
        translate([kickstand_x, -beam_w / 2 + 1, beam_z0 + duplo_plate_h - 1])
            cuboid([kickstand_t * 2, 2, 2], anchor = CENTER);
        translate([kickstand_x, -kickstand_y, beam_z0])
            cuboid([kickstand_t * 1.6, 4, 2.5], chamfer = bottom_chamfer, edges = BOTTOM, anchor = BOTTOM);
    }
}

// --- part F -----------------------------------------------------------
module frame_part() {
    difference() {
        union() {
            frame_beam();
            right(deck_x) frame_deck();
            frame_rider_stand();
            if (rear_rack) frame_rear_rack();
            frame_steering();
            frame_fork_legs();
            if (kickstand) frame_kickstand();
        }
        // F7: one dropout per axle, cut through the right-hand cheek only
        for (x = [0, wheelbase])
            right(x)
                frame_dropout();
    }
}
