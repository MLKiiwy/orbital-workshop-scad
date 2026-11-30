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

// F5 geometry. The column stops short of the bar and two struts splay from its top out
// to two points on the bar, so column, brace and bar stay three separate members. The
// bar is straight and horizontal, so each end reaches bar_grip_len past its strut with
// nothing under it; the struts sit as far out as the wanted grip length allows.
column_x    = bar_x + 3; // where the column meets the beam
column_foot = column_d * column_flare; // diameter of its flared foot
column_top  = bar_z - bar_brace_h;
brace_y     = bar_w / 2 - bar_grip_len; // where a strut meets the bar

// The beam stops this far short of each tyre's outermost radius. Both ends use the same
// gap, so the frame is symmetric and the two fork roots are equally strong.
beam_end_gap = 2;
beam_x0      = ceil(wheel_d / 2) + beam_end_gap;
beam_x1      = wheelbase - ceil(wheel_d / 2) - beam_end_gap;

// How far a tyre reaches along X at the height of the beam's top surface. The beam stops
// short of this, and the root fillet has to stop short of it too.
tyre_reach = sqrt(pow(axle_z, 2) - pow(axle_z - beam_z1, 2));

// Where each fork leg stops once it has run back along the beam. From here the leg's top
// edge climbs in one straight line to the arch over the axle, so the wheel load reaches
// the beam through a deep haunch instead of a flat 9.6 mm stub. Nothing sits outboard of
// the tyre, so that depth costs only a little filament.
fork_root_r = beam_x0 + 6; // rear leg, inboard end
fork_root_f = beam_x1 - 6; // front leg, inboard end

// printed extents of the frame, used by the print-plate layout
// The rack reaches further back than the fork does once rack_len grows, so it, not the
// wheel, can set the rear end of the printed frame.
frame_x_min  = min(-fork_tail, rear_rack ? rack_x - rack_len / 2 : -fork_tail);
frame_x_max  = wheelbase + fork_tail;
// bar_w is the bar's full length, its round ends included, so the bar reaches exactly
// bar_w / 2 -- and that is what makes the handlebar the widest thing on the bike.
frame_y_half = max(beam_w / 2, fork_y1, bar_w / 2, rider_w / 2, rack_w / 2, kickstand ? kickstand_y : 0);

// --- validation ------------------------------------------------------
assert(axle_z > ground_clearance, "wheel radius must exceed ground_clearance");
assert(
    beam_w >= 2 * fork_y1,
    "beam_w is narrower than the fork cheeks, which would leave them standing proud of the beam: raise beam_w"
);
assert(
    beam_x0 - fork_fillet > tyre_reach + 0.5 && wheelbase - beam_x1 - fork_fillet > tyre_reach + 0.5,
    "fork_fillet reaches off the end of the beam into the tyre: reduce fork_fillet"
);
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
assert(
    !rear_rack || rack_w >= 2 * fork_y1,
    "rack_w is narrower than the stays carrying it, so they would stick out past the platform: raise rack_w"
);
assert(
    !rear_rack || rack_w <= 2 * (fork_y1 + rack_t),
    "the rack platform flares off its stays at over 45 degrees and will not print: lower rack_w or raise rack_t"
);
assert(
    rider_x + duplo_stud_d / 2 < column_x - column_foot / 2,
    "the rider's foot studs run into the foot of the steering column: lower rider_x or raise bar_x"
);
assert(
    bar_brace_h >= brace_y,
    "the brace struts lie flatter than 45 degrees and will not print: raise bar_brace_h, or move them out with a shorter bar_grip_len"
);
assert(brace_y > bar_d, "bar_grip_len leaves no straight bar between the two brace struts: shorten it or widen bar_w");
assert(
    !rear_rack || rack_x + rack_len / 2 < rider_x - rider_len / 2,
    "the rear rack runs into the rider's footrest: lower rack_x or rack_len"
);

echo(
    str(
        "F5 bar: ",
        bar_w,
        " mm tip to tip, struts at +/-",
        brace_y,
        " at ",
        atan(bar_brace_h / brace_y),
        " deg; each grip is ",
        bar_grip_len,
        " mm of bar with nothing under it, middle bridges ",
        2 * brace_y,
        " mm"
    )
);
echo(
    str(
        "F6 fork root: ",
        2 * cheek_t * (axle_z + 3 - beam_z0),
        " mm2 of leg at the arch vs ",
        2 * cheek_t * (beam_z1 - beam_z0),
        " mm2 at the beam; cheeks ",
        2 * fork_y1,
        " mm across a ",
        beam_w,
        " mm beam, corner fillet r=",
        fork_fillet
    )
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
    // The platform's underside is exactly as wide as the two stays and it flares out to
    // rack_w at the top, so a stay runs into it without a step and without poking out
    // past its edge. Printed flat that flare is a shallow outward slope, not an overhang.
    translate([rack_x, 0, rack_z - rack_t])
        prismoid(
            size1 = [rack_len, 2 * fork_y1],
            size2 = [rack_len, rack_w],
            h = rack_t,
            rounding = 2,
            anchor = BOTTOM
        );
    xcopies(n = 2, spacing = duplo_pitch) translate([rack_x, 0, rack_z - eps]) duplo_stud();
}

// --- F5: steering column, handlebar and brace ------------------------
// Three distinct members rather than one fused web: a round column up from the beam, two
// struts splaying from its top to two points on the bar, and the bar itself -- one
// straight horizontal cylinder, bare at each end so a DUPLO figure can close its hands
// round it clear of the rain tent.
module frame_steering() {
    // column: a cylinder, raked back a little, flaring into the beam at its foot
    hull() {
        translate([column_x, 0, beam_z0]) cyl(d = column_foot, h = eps, anchor = BOTTOM);
        translate([column_x, 0, beam_z0 + column_d]) sphere(d = column_d);
    }
    hull() {
        translate([column_x, 0, beam_z0 + column_d]) sphere(d = column_d);
        translate([bar_x, 0, column_top]) sphere(d = column_d);
    }
    // brace: a triangle standing on the bar -- one point on the column, two on the bar
    yflip_copy()
        hull() {
            translate([bar_x, 0, column_top]) sphere(d = bar_brace_d);
            translate([bar_x, brace_y, bar_z]) sphere(d = bar_brace_d);
        }
    // bar: one straight horizontal cylinder, bare for bar_grip_len past each strut
    translate([bar_x, 0, bar_z])
        ycyl(d = bar_d, l = bar_w, rounding = bar_d / 2 - 0.01);
}

// --- F6: fork legs ----------------------------------------------------
// One cheek each side of each wheel, mirrored about the midplane. The cheeks are exactly
// as far apart as the beam is wide, so they read as the beam's own outer edges rather
// than as fins bolted to its sides, and each leg leaves the beam as a deep triangular
// haunch: its top edge climbs in one line from the beam's top surface to the arch over
// the axle. That haunch is the whole load path from the wheel into the frame.
module frame_fork_legs() {
    yflip_copy() {
        // Rear: a low run along the beam, a haunch climbing to the arch, and a foot wide
        // enough to straddle the dropout.
        difference() {
            xz_plate(
                [
                    [-fork_tail, beam_z0], [fork_root_r, beam_z0],
                    [fork_root_r, beam_z1], [fork_tail, axle_z + 3],
                    [0, axle_z + 7], [-fork_tail, axle_z + 3]
                ],
                3,
                fork_yc,
                cheek_t
            );
            if (fork_window) frame_fork_window(0, 1);
        }
        // Front: the same leg the other way round. The tall slab that used to rise
        // alongside the box is gone, so the box can lean out over the wheel.
        difference() {
            xz_plate(
                [
                    [fork_root_f, beam_z0], [wheelbase + fork_tail, beam_z0],
                    [wheelbase + fork_tail, axle_z + 3], [wheelbase, axle_z + 7],
                    [wheelbase - fork_tail, axle_z + 3], [fork_root_f, beam_z1]
                ],
                3,
                fork_yc,
                cheek_t
            );
            if (fork_window) frame_fork_window(wheelbase, -1);
        }
        // axle bosses
        for (x = [0, wheelbase])
            translate([x, fork_yc, axle_z])
                ycyl(d = boss_d, l = cheek_t);
    }
}

// Lightening window in a fork leg, as a triangle with its apex up so its ceiling is two
// steep slopes and it prints unsupported. It sits in the haunch, clear of the full-depth
// section at beam height: that section is what carries the wheel, and the window used to
// eat half of it. s = +1 for the rear leg, -1 for the front.
module frame_fork_window(x_axle, s) {
    win_x0 = x_axle + s * 12; // nearest the axle
    win_x1 = x_axle + s * 23; // nearest the beam
    win_z0 = beam_z0 + 3;
    win_z1 = win_z0 + 6;
    xz_plate(
        [
            [win_x0, win_z0], [win_x1, win_z0],
            [(win_x0 + win_x1) / 2, win_z1]
        ],
        1.5,
        fork_yc,
        cheek_t + ovr * 2
    );
}

// Fillet in the reentrant corner where the end face of the beam meets the inside of a
// fork cheek. Printed flat, that corner is the sharpest notch on the frame and sits
// directly in the wheel's load path, so it is where a crack would start.
// s = +1 when the beam runs toward +X from x_end, -1 when it runs the other way.
module frame_fork_fillet(x_end, s) {
    if (fork_fillet > 0) yflip_copy()
        translate([x_end, fork_y0, beam_z0])
            linear_extrude(height = beam_z1 - beam_z0)
                difference() {
                    polygon([[0, 0], [-s * fork_fillet, 0], [-s * fork_fillet, -fork_fillet], [0, -fork_fillet]]);
                    translate([-s * fork_fillet, -fork_fillet]) circle(r = fork_fillet, $fn = 32);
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
            frame_fork_fillet(beam_x0, 1);
            frame_fork_fillet(beam_x1, -1);
            if (kickstand) frame_kickstand();
        }
        // F7: one dropout per axle, cut through the right-hand cheek only
        for (x = [0, wheelbase])
            right(x)
                frame_dropout();
    }
}
