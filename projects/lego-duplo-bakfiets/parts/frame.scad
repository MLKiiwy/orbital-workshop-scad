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
// Both cheeks are drilled, and the screw through them is the axle.
fork_y0 = wheel_w / 2 + fork_gap; // inner face of each cheek
fork_y1 = fork_y0 + cheek_t;      // outer face
fork_yc = (fork_y0 + fork_y1) / 2;
boss_d  = bearing_id + 2 * axle_boss_wall;

// F7. The collar reaches from a cheek's inner face in to the bearing's inner race, and
// the pilot behind it traces the seat's own profile a constant pilot_gap off it: straight
// while the seat is straight, 45 degrees out with its lead-in cone, then straight again
// across the gap to the cheek. Interpolating between the two ends instead would cut the
// corner and foul the seat on any wheel wide enough to have a long straight band.
collar_d     = bearing_race_d - 0.2; // stays inside the inner race, never on the shield
collar_reach = fork_y0 - bearing_t / 2;
pilot_y0     = bearing_t / 2 + collar_h;
pilot_y1     = max(pilot_y0, wheel_w / 2 - bore_lead_in);
pilot_d0     = bore_at(pilot_y0) - pilot_gap;
pilot_d1     = bore_at(pilot_y1) - pilot_gap;
pilot_d2     = bore_at(wheel_w / 2) - pilot_gap;

// The screw clamps across screw_span and has to reach the far face of the nut, so a bare
// screw-and-nut would need screw_span + nut_h = 25 mm of it. Sinking the hardware into the
// cheeks is what buys that back, and it is also what keeps it out of the way: the nut goes
// into a hex pocket first, until it is flush, and whatever is still needed is counterbored
// under the head. recess_total is simply what the chosen length is short by.
screw_spec    = str("M", bearing_id); // the axle screw IS the bearing bore
screw_full    = str(screw_spec, ",", screw_len);
nut_h         = struct_val(nut_info(screw_spec), "thickness");
nut_af        = struct_val(nut_info(screw_spec), "width");
nut_across    = (nut_af + nut_fit) / cos(30);
head_d        = struct_val(screw_info(screw_full, head = "socket"), "head_size");
head_h        = struct_val(screw_info(screw_full, head = "socket"), "head_height");
recess_floor  = 1.5; // plastic left behind a pocket or under a head
recess_max    = cheek_t - recess_floor;
screw_span    = 2 * fork_y1;
recess_total  = max(0, screw_span + nut_h - screw_len);
// the nut sinks first, and never deeper than it is thick -- past that it is just a hole
nut_depth     = nut_trap ? min(nut_h, recess_max, recess_total) : 0;
head_recess   = max(0, recess_total - nut_depth);
nut_proud     = max(0, nut_h - nut_depth);
head_proud    = max(0, head_h - head_recess);
// Where the thread ends, measured from the midplane. Because head_recess is derived as
// exactly what is missing, this lands on the cheek's outer face whenever the nut is fully
// sunk -- so no thread stands proud of the frame.
screw_tip     = -(fork_y1 - head_recess) + screw_len;
screw_tip_out = max(0, round((screw_tip - fork_y1) * 100) / 100);
screw_min_len = screw_span + nut_h - min(nut_h, recess_max) - recess_max;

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
frame_x_min  = min(-fork_tail, rear_rack ? rack_x - rack_len / 2 : -fork_tail);
frame_x_max  = wheelbase + fork_tail;
// bar_w is the bar's full length, its round ends included, so the bar reaches exactly
// bar_w / 2 -- and that is what makes the handlebar the widest thing on the bike.
frame_y_half = max(beam_w / 2, fork_y1, bar_w / 2, rider_w / 2, rack_w / 2, kickstand ? kickstand_y : 0);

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
assert(pilot_d0 > collar_d + 0.4, "the pilot must be wider than the thrust collar in front of it");
assert(pilot_d2 < boss_d, "the pilot grows wider than the axle boss it stands on: raise axle_boss_wall");
assert(collar_d > bearing_id + 1, "the thrust collar has no material around the screw: raise bearing_race_d");
assert(
    collar_d < bearing_od - 2,
    "the thrust collar would press on the bearing's shield instead of its inner race: lower bearing_race_d"
);
assert(collar_reach > collar_h, "no room for the pilot between the cheek and the bearing: raise wheel_w");
assert(
    head_recess <= recess_max,
    str(
        "screw_len = ",
        screw_len,
        " mm is too short for this fork: after sinking the nut ",
        nut_depth,
        " mm it would still need ",
        head_recess,
        " mm of counterbore under the head, and only ",
        recess_max,
        " mm of a ",
        cheek_t,
        " mm cheek is safe. Use at least ",
        ceil(screw_min_len),
        " mm",
        nut_trap ? ", or raise cheek_t" : ", or set nut_trap = true"
    )
);
assert(
    head_d + head_fit + 2 * 1.2 <= boss_d,
    "the head counterbore does not fit inside the axle boss: raise axle_boss_wall"
);
assert(
    nut_across + 2 * 1.2 <= boss_d,
    "the hex nut pocket does not fit inside the axle boss: raise axle_boss_wall"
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
        "F7 axle: ",
        screw_spec,
        "x",
        screw_len,
        " screw + ",
        screw_spec,
        " nut per wheel, clamping ",
        screw_span,
        " mm (shortest that fits: ",
        ceil(screw_min_len),
        " mm). Nut sunk ",
        nut_depth,
        " mm and standing ",
        nut_proud,
        " mm proud; head counterbored ",
        head_recess,
        " mm and standing ",
        head_proud,
        " mm proud; ",
        screw_tip_out,
        " mm of thread past the cheek"
    )
);
echo(
    str(
        "F7 collar: ",
        collar_d,
        " mm ring on the bearing's inner race, reaching ",
        collar_reach,
        " mm in past a ",
        pilot_d0,
        " -> ",
        pilot_d2,
        " mm pilot; cheeks at +/-",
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
        " mm gap, ",
        rider_wall_h,
        " mm tall, its top ",
        rider_wall_top_gap,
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

// F3 against F5. The column is raked back as it rises, so the taller the straddle wall
// gets the closer its rounded top comes to the column's back. Both faces are straight
// between known points, so the gap at the top of the wall is all that has to be checked.
rider_wall_top   = rider_z + rider_wall_h;
rider_wall_top_x = rider_x + rider_len * 0.75 / 2;
// The column is a hull of two spheres of column_d, one at beam_z0 + column_d and one at
// column_top, so its back face is a straight line between them.
function column_rear_x(z) =
    let (z0 = beam_z0 + column_d, z1 = column_top)
    min(column_x, column_x + (bar_x - column_x) * (min(z, z1) - z0) / (z1 - z0)) - column_d / 2;
rider_wall_top_gap = column_rear_x(rider_wall_top) - rider_wall_top_x;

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
        // F7: the axle boss, and the collar reaching in to the bearing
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
// The axle is an M3 screw through both cheeks, clamping the inner race of the bearing
// pressed into W4. The only plastic that ever touches the bearing is the collar below:
// a collar_d ring landing on the inner race, which the screw clamps and which therefore
// does not turn. The outer race turns with the wheel and nothing presses on it.
//
// Behind the collar the pilot traces the seat's own lead-in cone. One 4 mm bearing cannot
// stop a 42 mm wheel rocking on its own; a cone inside a cone can, and unlike a close
// sliding fit it self-centres and does not rub -- at rest there is pilot_gap / 2 of
// clearance and the wheel has to tilt before anything touches.
//
// Called inside yflip_copy(), so one call gives the pad on both cheeks.
module frame_axle_pad(x, z) {
    translate([x, fork_yc, z]) ycyl(d = boss_d, l = cheek_t);
    translate([x, 0, z]) {
        back(bearing_t / 2) ycyl(d = collar_d, l = collar_h, anchor = FRONT);
        if (pilot_y1 > pilot_y0) back(pilot_y0) ycyl(d = pilot_d0, l = pilot_y1 - pilot_y0, anchor = FRONT);
        back(pilot_y1) ycyl(d1 = pilot_d1, d2 = pilot_d2, l = wheel_w / 2 - pilot_y1, anchor = FRONT);
        back(wheel_w / 2) ycyl(d = pilot_d2, l = fork_y0 - wheel_w / 2 + 0.2, anchor = FRONT);
    }
}

// What the frame has to lose for the screw: a clearance hole through both cheeks, a hex
// pocket in the left one so the nut sits inside the fork instead of standing on it, and a
// counterbore under the head on the right for whatever length the screw is still short by.
// Sinking both ends is what lets an M3 x 20 clamp a 22.6 mm stack, and it is why nothing
// metal but 0.4 mm of the head's dome ends up outside the frame.
//
// A vertex of the hexagon points up, so the pocket's roof is two steep slopes and prints
// without support. The hole, the pocket and the head size all come from BOSL2's screw
// tables rather than from numbers written in here.
module frame_axle_cut(x, z) {
    translate([x, 0, z]) {
        screw_hole(
            screw_spec,
            head = "none",
            thread = false,
            tolerance = screw_fit,
            bevel = true,
            l = screw_span + 2 * ovr,
            orient = BACK,
            anchor = CENTER
        );
        // nut pocket, left cheek
        if (nut_depth > 0)
            fwd(fork_y1 + ovr)
                nut_trap_inline(
                    l = nut_depth + ovr,
                    spec = screw_spec,
                    $slop = nut_fit / 2,
                    anchor = BOTTOM,
                    orient = BACK,
                    spin = 30
                );
        // head counterbore, right cheek
        if (head_recess > 0)
            back(fork_y1 + ovr) ycyl(d = head_d + head_fit, l = head_recess + ovr, anchor = BACK);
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
        // F7: the screw hole through both cheeks, at both axles
        frame_axle_cut(0, axle_z);
        frame_axle_cut(wheelbase, front_axle_z);
    }
}
