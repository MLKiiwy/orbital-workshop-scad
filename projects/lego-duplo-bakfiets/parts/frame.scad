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
//    F5  steering         fork tubes, triple clamps, risers and ape-hanger bar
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

// F5 geometry, a Harley-style front end. Going up: two fork tubes, raked back, each coming
// out of a fat slider that flares into the beam; a lower and a top triple clamp holding
// the pair, with a neck between them; two risers on the top clamp; and the ape-hanger bar
// on the risers. The bar's tall vertical uprights are the grips, because a DUPLO figure's
// hands only close on a vertical bar, and they are bar_grip_span apart, which is where its
// hands are.
//
// The fork's axis is raked back steer_rake degrees and passes through the bar's centre
// section, so steer_x(z) is where it is at height z. The bar itself stands square to the
// ground, whatever the rake: the uprights have to be vertical.
function steer_x(z) = bar_x + (bar_z - z) * tan(steer_rake);
steer_y         = steer_tube_span / 2; // each tube, and the riser on top of it
steer_foot      = steer_slider_d * steer_flare;      // diameter of a slider's flared foot
steer_foot_h    = (steer_foot - steer_slider_d) / 2; // height of that flare: a 45-degree fillet
steer_slider_z  = beam_z1 + steer_slider_h; // top of the sliders
steer_tclamp_z1 = bar_z - steer_riser_h;    // top face of the top clamp
steer_tclamp_z0 = steer_tclamp_z1 - steer_clamp_t;
steer_lclamp_z1 = steer_tclamp_z0 - steer_clamp_gap;
steer_lclamp_z0 = steer_lclamp_z1 - steer_clamp_t;
steer_clamp_d   = steer_tube_d + 2 * steer_clamp_lip; // a clamp's outline round each tube

// The bar, in the plane x = bar_x until the pulled-back tips. From each riser it climbs at
// 45 degrees out to its upright -- climbing, rather than running out flat, is what lets it
// reach the grips without a cantilever -- then stands straight up bar_grip_len, then bends
// back toward the rider at 45 degrees for bar_pullback.
bar_arm      = bar_grip_span / 2 - steer_y; // how far each 45-degree arm reaches out, and up
grip_z0      = bar_z + bar_arm;        // corner at the foot of each upright
grip_z1      = grip_z0 + bar_grip_len; // corner at its head
bar_tip_dx   = bar_pullback * cos(45);
bar_tip_z    = grip_z1 + bar_pullback * sin(45);
bar_top_z    = bar_tip_z + bar_d / 2; // the highest point of the bike
// A bend of radius r through 45 degrees eats r * tan(22.5) of straight bar either side of
// its corner; what is left of the upright between the two is where a hand closes.
bar_bend_cut = bar_bend_r * tan(22.5);
grip_clear0  = grip_z0 + bar_bend_cut;
grip_clear1  = bar_pullback > 0 ? grip_z1 - bar_bend_cut : grip_z1;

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
// so each one reaches its own radius further out than that.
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
    rider_x + duplo_stud_d / 2 < steer_x(beam_z1) - steer_foot / 2,
    "the rider's foot studs run into the feet of the steering fork: lower rider_x or raise bar_x"
);
assert(
    steer_y + steer_foot / 2 <= beam_w / 2,
    "the steering fork's flared feet stand out past the sides of the beam: narrow steer_tube_span or lower steer_flare"
);
assert(steer_tube_span > steer_foot, "the two fork sliders' feet run into each other: widen steer_tube_span");
assert(steer_tube_d < steer_slider_d, "the fork tubes must be thinner than the sliders they come out of");
assert(
    steer_lclamp_z0 > steer_slider_z,
    "the triple clamps run down into the fork sliders: raise bar_z, or shorten steer_slider_h, steer_riser_h or steer_clamp_gap"
);
// The neck sits inside the clamps' outline, so the clamps alone set how close the fork
// comes to the rider's wall -- which is what rider_wall_top_gap measures.
assert(steer_neck_d <= steer_clamp_d, "the neck is fatter than the triple clamps it joins: lower steer_neck_d");
assert(
    steer_clamp_t > steer_clamp_lip,
    "a triple clamp is thinner than the 45-degree chamfer under its lip: raise steer_clamp_t or lower steer_clamp_lip"
);
assert(
    bar_arm * sqrt(2) >= 2 * bar_bend_cut,
    "the risers are too close to the grips to leave room for the bar's two bends: narrow steer_tube_span or lower bar_bend_r"
);
assert(
    grip_clear1 - grip_clear0 >= bar_d,
    str(
        "only ",
        grip_clear1 - grip_clear0,
        " mm of each upright is straight, too little for a hand: raise bar_grip_len or lower bar_bend_r"
    )
);
assert(
    rider_wall_top_gap > 0,
    "the rider's straddle wall runs into F5's triple clamps: raise bar_x or bar_z, lower steer_rake, or lower rider_x"
);
assert(
    !rear_rack || rack_x + rack_len / 2 < rider_x - rider_len / 2,
    "the rear rack runs into the rider's footrest: lower rack_x or rack_len"
);

echo(
    str(
        "F5 fork: tubes at +/-",
        steer_y,
        " raked ",
        steer_rake,
        " deg, sliders to z=",
        steer_slider_z,
        ", triple clamps at z=",
        steer_lclamp_z0,
        " and ",
        steer_tclamp_z0,
        ", risers to z=",
        bar_z
    )
);
echo(
    str(
        "F5 ape hanger: ",
        bar_d,
        " mm bar, arms at 45 deg out to two vertical grips ",
        bar_grip_span,
        " mm apart centre to centre; straight grip from z=",
        grip_clear0,
        " to ",
        grip_clear1,
        " (",
        grip_clear1 - grip_clear0,
        " mm), tips pulled back ",
        bar_tip_dx,
        " mm, top of the bar at z=",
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
        " mm tall, ",
        rider_wall_top_gap,
        " mm clear of F5's triple clamps"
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

// F3 against F5. The triple clamps are the only part of F5 that crosses the midplane, so
// they are what the straddle wall can run into. The wall is a hull of its footprint on the
// platform and a rod along its top, so its front face is a straight line between the two;
// the fork is raked, so the back of the clamps is one too. The gap between two straight
// lines is smallest at one end of the height they share, so checking both ends is enough.
rider_wall_top = rider_z + rider_wall_h;
function rider_wall_front_x(z) =
    let (t = min(1, max(0, (z - rider_z) / (rider_wall_h - rider_wall_t / 2))))
    rider_x + rider_len / 2 - t * rider_len / 8;
function steer_rear_x(z) = steer_x(z) - steer_clamp_d / 2;
function steer_wall_gap(z) = steer_rear_x(z) - rider_wall_front_x(z);
steer_wall_z1      = min(rider_wall_top, steer_tclamp_z1);
steer_wall_z0      = min(steer_lclamp_z0, steer_wall_z1);
rider_wall_top_gap = min(steer_wall_gap(steer_wall_z0), steer_wall_gap(steer_wall_z1));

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

// --- F5: steering fork and ape-hanger handlebar -----------------------
// A Harley-style front end, printed in place on the frame: two raked fork tubes coming out
// of fat sliders, held by a lower and a top triple clamp with a neck between them, two
// risers on the top clamp, and an ape-hanger bar on the risers. Every surface in it either
// stands up, slopes at 45 degrees or less from vertical, or bridges a short gap between
// two supports, so it prints upright with the rest of the frame and needs no support.

// One horizontal slice of the raked fork at height z, eps thick. Hulling two of them makes
// a raked cylinder whose every layer is a level circle, which is how it prints.
module steer_disc(z, d, y = steer_y) {
    translate([steer_x(z), y, z]) cyl(d = d, h = eps, anchor = CENTER);
}

// A triple clamp: one plate round both tubes, steer_clamp_lip proud of them, its underside
// chamfered at 45 degrees from the tubes out to that lip. Between the two tubes it is a
// short bridge.
module steer_clamp(z0) {
    hull() for (y = [-steer_y, steer_y]) {
        steer_disc(z0, steer_tube_d, y);
        steer_disc(z0 + steer_clamp_lip, steer_clamp_d, y);
        steer_disc(z0 + steer_clamp_t, steer_clamp_d, y);
    }
}

// The bar's centreline, tip to tip: pulled-back tip, upright, 45-degree arm, the centre
// section across the risers, and the same again mirrored. Its corners are rounded below.
function bar_path() =
    let (
        gy = bar_grip_span / 2,
        half = [
            if (bar_pullback > 0) [bar_x - bar_tip_dx, gy, bar_tip_z],
            [bar_x, gy, grip_z1],
            [bar_x, gy, grip_z0],
            [bar_x, steer_y, bar_z],
        ]
    )
    concat(half, reverse([for (p = half) [p.x, -p.y, p.z]]));

module frame_steering() {
    yflip_copy() {
        // slider: the fat lower leg, buried in the beam below its top face and flaring
        // into it with a 45-degree fillet, then shouldered down at 45 degrees to the tube
        hull() {
            steer_disc(beam_z0, steer_slider_d);
            steer_disc(steer_slider_z - (steer_slider_d - steer_tube_d) / 2, steer_slider_d);
            steer_disc(steer_slider_z, steer_tube_d);
        }
        hull() {
            steer_disc(beam_z1, steer_foot);
            steer_disc(beam_z1 + steer_foot_h, steer_slider_d);
        }
        // fork tube: out of the slider and up through both clamps
        hull() {
            steer_disc(steer_slider_z - eps, steer_tube_d);
            steer_disc(steer_tclamp_z1, steer_tube_d);
        }
        // riser: on the top clamp, square to it like the tube under it, up to the bar
        hull() {
            steer_disc(steer_tclamp_z1 - eps, steer_riser_d);
            steer_disc(bar_z, steer_riser_d);
        }
    }
    // triple clamps, and the neck between them on the midplane
    steer_clamp(steer_lclamp_z0);
    steer_clamp(steer_tclamp_z0);
    hull() {
        steer_disc(steer_lclamp_z1 - eps, steer_neck_d, 0);
        steer_disc(steer_tclamp_z0 + eps, steer_neck_d, 0);
    }
    // ape hanger: one tube swept along the rounded centreline, a ball on each end
    path = round_corners(bar_path(), radius = bar_bend_r, closed = false, $fn = 16);
    path_sweep(circle(d = bar_d), path);
    for (p = [path[0], last(path)]) translate(p) sphere(d = bar_d);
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
