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
//    F5  steering         an oval column, one handlebar with two free grips
//    F6  fork legs        one cheek each side of each wheel, mirrored
//    F7  axles            screw hole, nut pocket, and the collar that holds
//                         each wheel's bearing -- both cheeks, both wheels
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
// Each cheek is a flat plate with one plain hole through it, and part A plugs into that
// hole to become the axle. The cheek faces, the hole, the cap and the screw that clamps
// it all live in lego-duplo-bakfiets.scad, because part A reads them too: fork_y0 /
// fork_y1 / fork_yc, cap_hole_d, cap_key_r, boss_d and the screw and recess numbers.

// How far each fork plate reaches out past its axle, and so the half-width of the arch
// it throws over that axle, mm. Also what sets the printed length of the frame.
fork_tail = 8;

// F5 geometry: one column straight up from the beam, an oval column_t thick and column_w
// wide, and on its top the handlebar's stem.
column_front_x = column_x + column_t / 2;
column_rear_x  = column_x - column_t / 2;

// The handlebar: an oval stem up from the column, a flat top bar, and at each end of it a
// grip bending straight down to its free end. Each half of the top bar -- an arm -- runs
// in its own vertical plane, from the top of the stem to the bend over its grip. The grip
// sits behind the stem and further out, so seen from above each arm sweeps back
// bar_sweep degrees from straight across the bike, and the two make a V that opens
// toward the rider.
bar_stem_y    = (bar_stem_w - bar_d) / 2; // where each arm leaves the top of the stem
grip_y        = bar_grip_span / 2;
bar_arm_dx    = bar_x - column_x; // negative: the grip is behind the stem
bar_arm_dy    = grip_y - bar_stem_y;
bar_arm_len   = norm([bar_arm_dx, bar_arm_dy]); // stem to grip, seen from above
bar_sweep     = atan2(-bar_arm_dx, bar_arm_dy);
bar_run_z     = bar_grip_z + bar_grip_len + bar_bend_r; // the top bar's centreline
bar_top_z     = bar_run_z + bar_d / 2; // the highest point of the bike
grip_stem_gap = bar_arm_len - bar_d;   // room for a hand between a grip and the stem

// The beam stops this far short of each tyre's outermost radius. Both ends use the same
// gap, so the frame is symmetric and the two fork roots are equally strong.
beam_end_gap = 2;
beam_x0      = ceil(wheel_d / 2) + beam_end_gap;
beam_x1      = wheelbase - ceil(front_wheel_d / 2) - beam_end_gap;

// How far a tyre reaches along X at the height of the beam's top surface. The beam stops
// short of this, and the root fillet has to stop short of it too. The two wheels are
// different sizes, so each end of the beam gets its own figure.
function tyre_reach_at(az) = sqrt(pow(az, 2) - pow(max(0, az - beam_z1), 2));
tyre_reach   = tyre_reach_at(axle_z);
tyre_reach_f = tyre_reach_at(front_axle_z);

// Where each fork leg stops once it has run back along the beam. From here the leg's top
// edge climbs in one straight line to the arch over the axle, so the wheel load reaches
// the beam through a deep haunch instead of a flat 9.6 mm stub. Nothing sits outboard of
// the tyre, so that depth costs only a little filament.
fork_root_r  = beam_x0 + 6; // rear leg, inboard end
fork_root_f  = beam_x1 - 6; // front leg, inboard end
// Top of the arch over the front axle. It has to clear the axle boss, and it has to stay
// above the beam's top surface or the leg's top edge would run backwards.
front_arch_z = max(beam_z1 + 2, front_axle_z + boss_d / 2 + 1.5);

// printed extents of the frame, used by the print-plate layout
// The rack reaches further back than the fork does once rack_len grows, so it, not the
// wheel, can set the rear end of the printed frame.
frame_x_min = min(-fork_tail, rear_rack ? rack_x - rack_len / 2 : -fork_tail);
frame_x_max = wheelbase + fork_tail;
// The grips are the outermost part of the handlebar: bar_grip_span is centre to centre,
// so each one reaches its own radius further out than that. The column is no wider than
// the beam (asserted).
frame_y_half = max(
    beam_w / 2,
    fork_y1,
    bar_grip_span / 2 + bar_d / 2,
    rider_w / 2,
    rack_w / 2,
    kickstand ? kickstand_y : 0
);

// --- validation ------------------------------------------------------
assert(axle_z > ground_clearance, "wheel radius must exceed ground_clearance");
assert(
    beam_w >= 2 * fork_y1,
    str(
        "beam_w is narrower than the fork cheeks (2 x fork_y1 = ",
        2 * fork_y1,
        " mm), which would leave them standing proud of the beam as fins: raise beam_w to match"
    )
);
assert(
    beam_w <= 2 * fork_y1 + 0.5,
    str(
        "beam_w stands ",
        (beam_w - 2 * fork_y1) / 2,
        " mm proud of each fork cheek: the beam's edges should BE the cheeks' outer faces. Lower beam_w to ",
        2 * fork_y1,
        " mm, or widen the fork with cheek_t / fork_gap / wheel_w"
    )
);
assert(
    beam_x0 - fork_fillet > tyre_reach + 0.5 && wheelbase - beam_x1 - fork_fillet > tyre_reach_f + 0.5,
    "fork_fillet reaches off the end of the beam into the tyre: reduce fork_fillet"
);
assert(beam_x1 > beam_x0 + pad_xy, "wheelbase is too short for the frame beam");
assert(deck_x - pad_xy / 2 > beam_x0 && deck_x + pad_xy / 2 < beam_x1, "the 2x2 deck must sit within the frame beam");
// --- F7 ---------------------------------------------------------
assert(axle_boss_wall >= 1.6, "the cheek needs at least 1.6 mm of material around the cap hole: raise axle_boss_wall");
assert(
    boss_d / 2 <= fork_tail,
    str(
        "the axle boss (",
        boss_d,
        " mm across) reaches past the end of a ",
        fork_tail,
        " mm fork leg, so the hole would break out of its side: lower axle_boss_wall, or lengthen fork_tail"
    )
);
assert(
    front_axle_z - boss_d / 2 > beam_z0,
    "the front axle boss would hang below the frame: raise front_wheel_ratio, or lower ground_clearance or axle_boss_wall"
);
assert(
    front_axle_z > ground_clearance,
    "the front wheel is smaller than the ground clearance: raise front_wheel_ratio"
);
assert(rider_wall_t < duplo_pitch - duplo_stud_d, "rider_wall_t is too thick to fit between the two foot studs");
assert(rider_wall_t >= 1.6, "rider_wall_t must be >= 1.6 mm, or the straddle wall is too flimsy to lean a figure on");
assert(rider_wall_h > rider_wall_t, "rider_wall_h must exceed rider_wall_t, or there is no wall to round off");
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
// --- F5 ---------------------------------------------------------
assert(
    rider_x + duplo_stud_d / 2 < column_rear_x,
    "the rider's foot studs run into the steering column: lower rider_x or raise column_x"
);
assert(
    rider_column_gap >= 0,
    "F5's column runs into the front of the rider's footrest, where the figure's feet are: raise column_x, lower column_t or lower rider_x"
);
assert(column_w <= beam_w, "the column is wider than the beam it stands on: lower column_w");
assert(column_t <= column_w, "the column is thicker than it is wide: raise column_w or lower column_t");
assert(bar_d < column_t, "the column is thinner than the handlebar it carries: raise column_t");
assert(bar_stem_w >= bar_d, "the handlebar's stem is thinner than the bar: raise bar_stem_w");
assert(bar_stem_w <= column_w, "the handlebar's stem stands out past the ends of the column: lower bar_stem_w");
assert(
    bar_bend_r > bar_d / 2,
    "the bend over each grip is tighter than the bar is thick, so it would fold into itself: raise bar_bend_r"
);
assert(
    grip_stem_gap >= bar_d,
    str(
        "each grip hangs only ",
        grip_stem_gap,
        " mm from the stem, too little for a hand: lower bar_stem_w or bar_x, or raise column_x"
    )
);
assert(
    bar_arm_len >= bar_bend_r + bar_d,
    "the top bar is too short for the bend over its grip: lower bar_bend_r or bar_stem_w"
);
assert(
    bar_run_z - bar_d > column_z,
    "the top bar runs down into the column: raise bar_grip_z or bar_grip_len, or lower column_z"
);
assert(
    grip_y - column_w / 2 >= bar_d || bar_grip_z - bar_d / 2 > column_z,
    "a grip hangs down beside the end of the column with no room for a hand: lower column_w or column_z, or raise bar_grip_z"
);
assert(
    !rear_rack || rack_x + rack_len / 2 < rider_x - rider_len / 2,
    "the rear rack runs into the rider's footrest: lower rack_x or rack_len"
);

echo(
    str(
        "F5 column: an oval ",
        column_t,
        " x ",
        column_w,
        " mm, its top at z=",
        column_z,
        "; handlebar: one piece of ",
        bar_d,
        " mm bar, a stem ",
        bar_stem_w,
        " mm wide up to a flat top bar at z=",
        bar_run_z,
        ", each arm sweeping back ",
        bar_sweep,
        " deg (a V of ",
        180 - 2 * bar_sweep,
        " deg seen from above) and bending down over r=",
        bar_bend_r,
        " into a grip; grips ",
        bar_grip_span,
        " mm apart centre to centre, straight from z=",
        bar_grip_z,
        " to ",
        bar_grip_z + bar_grip_len,
        ", ",
        grip_stem_gap,
        " mm from the stem and ",
        grip_y - bar_d / 2 - column_w / 2,
        " mm out from the column's end; top of the handlebar at z=",
        bar_top_z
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
        "F7 axle: a flat cheek at +/-",
        fork_y0,
        " -> +/-",
        fork_y1,
        " with one ",
        cap_hole_d,
        " mm hole through it, flat-topped at ",
        cap_key_r,
        " mm, in a ",
        boss_d,
        " mm boss (",
        axle_boss_wall,
        " mm of wall, ",
        fork_tail - boss_d / 2,
        " mm to spare inside the fork leg). Nothing stands proud of the inner face"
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
        " mm gap, ",
        rider_wall_h,
        " mm tall; the footrest's front is ",
        rider_column_gap,
        " mm clear of F5's column"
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

// F3 against F5. The column stands straight up and the straddle wall leans back from the
// footrest's front edge as it rises, so that edge is the closest the rider stand comes to
// the column. The column is as wide as the beam, right in front of the figure's feet, so
// it must not merge into the footrest the way the old round column did.
rider_column_gap = column_rear_x - (rider_x + rider_len / 2);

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
    base_z = axle_z + 2; // above the axle boss, so the two merge into one plate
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

// --- F5: steering column and handlebar -------------------------------
// One column straight up from the beam, a long flat oval across the bike, and on its top
// one handlebar: a stem, a flat top bar, and a grip at each end that bends straight down
// to a free end. A DUPLO figure's hands only close on a vertical bar, and they hold it at
// its free end, so each grip hangs straight down with nothing under it. Printed upright,
// that free end starts in mid air: paint a support under each grip's tip in the slicer.
// The stem stands straight up; the top bar bridges from it to the top of each grip.

// One arm of the top bar and its grip, as (s, z) in the arm's own vertical plane, with s
// measured along the ground from the top of the stem (s = 0) to the grip (s =
// bar_arm_len): along the top bar, over the bend, and down the grip to bar_grip_z.
function bar_arm_path() = round_corners(
    [[0, bar_run_z], [bar_arm_len, bar_run_z], [bar_arm_len, bar_grip_z]],
    radius = [0, bar_bend_r, 0],
    closed = false,
    $fn = 48
);

module frame_steering() {
    // column: an oval -- two round ends and the flat between them -- from the bottom of the
    // beam up to column_z
    hull()
        yflip_copy()
            translate([column_x, column_w / 2 - column_t / 2, beam_z0])
                cyl(d = column_t, h = column_z - beam_z0, anchor = BOTTOM);
    // the stem: an oval post from inside the column's top up to the top bar, rounded off
    // over its top, where the two arms leave it
    hull()
        yflip_copy()
            translate([column_x, bar_stem_y, 0]) {
                up(column_z - bar_d) cyl(d = bar_d, h = bar_run_z - column_z + bar_d, anchor = BOTTOM);
                up(bar_run_z) sphere(d = bar_d);
            }
    // the two arms with their grips: the right one is swept along its centreline, turned
    // into its plane, then mirrored; a ball rounds off each grip's free end
    dir = [bar_arm_dx, bar_arm_dy] / bar_arm_len;
    yflip_copy() {
        path_sweep(
            circle(d = bar_d),
            [for (p = bar_arm_path()) [column_x + p.x * dir.x, bar_stem_y + p.x * dir.y, p.y]]
        );
        translate([bar_x, grip_y, bar_grip_z]) sphere(d = bar_d);
    }
}

// --- F6: fork legs ----------------------------------------------------
// One cheek each side of each wheel, mirrored about the midplane. The cheeks are exactly
// as far apart as the beam is wide, so they read as the beam's own outer edges rather
// than as fins bolted to its sides, and each leg leaves the beam as a deep triangular
// haunch: its top edge climbs in one line from the beam's top surface to the arch over
// the axle. That haunch is the whole load path from the wheel into the frame.
module frame_fork_legs() {
    yflip_copy() {
        // Rear: a low run along the beam, a haunch climbing to the arch, and a foot that
        // reaches fork_tail past the axle either way.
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
        // Front: the same leg the other way round, but lower. The front wheel is a
        // third smaller, so its axle sits barely above the beam's top surface and there
        // is nothing for a haunch to climb to: the arch over this axle is a low hump
        // off the end of the beam. Keeping it low is also what lets the cargo box lean
        // out over the wheel.
        difference() {
            xz_plate(
                [
                    [fork_root_f, beam_z0], [wheelbase + fork_tail, beam_z0],
                    [wheelbase + fork_tail, front_arch_z], [wheelbase, front_arch_z + 4],
                    [wheelbase - fork_tail, front_arch_z], [fork_root_f, beam_z1]
                ],
                3,
                fork_yc,
                cheek_t
            );
            if (fork_window) frame_fork_window(wheelbase, -1);
        }
        // F7: the pad each axle's cap hole is cut through
        frame_axle_pad(0, axle_z);
        frame_axle_pad(wheelbase, front_axle_z);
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

// --- F7: axle ---------------------------------------------------------
// All the frame has at an axle is a pad of material and a hole through it. Nothing stands
// proud of a cheek's inner face, because the fork is a closed arch: the wheel has to come
// in sideways between the cheeks, and a collar reaching in to the bearing -- which is what
// used to be here -- blocked it. Everything that touches the bearing is part A now, and it
// drops into this hole from the outside once the wheel is in.
//
// The pad is a disc that fills the cheek's full thickness, so the hole keeps its wall of
// material even where it reaches past the arch's own edge. It has to stay inside the fork
// leg, which is what the fork_tail assert checks.
//
// Called inside yflip_copy(), so one call gives the pad on both cheeks.
module frame_axle_pad(x, z) {
    translate([x, fork_yc, z]) ycyl(d = boss_d, l = cheek_t);
}

// The hole, one per cheek: cap_hole_d with its top shaved off at cap_key_r, matching the
// flat on A3's boss. Printed, the frame stands on its beam with these holes horizontal, so
// that flat is also what turns each hole's roof into a short flat bridge instead of a
// round arch -- and it is what stops a cap, and the nut inside it, from turning.
//
// The screw does not touch the frame at all: it runs inside the two caps, so there is no
// clearance hole, no nut pocket and no counterbore in a cheek any more.
module frame_axle_cut(x, z) {
    translate([x, 0, z]) yflip_copy() back(fork_y0 - ovr) cap_hole(cheek_t + 2 * ovr);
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
        // F7: the cap hole through both cheeks, at both axles
        frame_axle_cut(0, axle_z);
        frame_axle_cut(wheelbase, front_axle_z);
    }
}
