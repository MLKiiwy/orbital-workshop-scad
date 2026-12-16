// LEGO DUPLO bakfiets — part A, the axle cap: the collar that reaches the bearing, on a plug
// SPDX-License-Identifier: CC-BY-NC-SA-4.0
// =====================================================================
//  Part A — Axle cap (x4, two of each end). cap_part(nut) builds either
//  one: nut = true traps the M3 nut, nut = false is counterbored for the
//  screw's head. Both have the same flange: cap_t, grown by half the
//  excess on each when the screw is longer than the caps need
//  (cap_extra). Two caps and one screw make up one axle.
//
//  cap_pin_part() is the screwless alternative, an experiment picked with
//  axle_style = "pin" (x4, all alike): the same collar, pilot, boss and
//  key, so it drops into the same hole, but solid, with a pin_cap_t
//  flange and an A5 pin on its tip that goes into the bearing's bore.
//
//    A1  thrust collar   the ring that lands on the bearing's inner race
//    A2  pilot           traces the bearing seat, so the wheel cannot rock
//    A3  boss + key      fills the hole in the cheek and carries the load
//    A4  flange + pocket the seat for the nut or for the screw's head
//    A5  pin             pin caps only: half an axle, into the inner race
//
//  Print orientation: flange down on the bed, collar up. Every surface
//  above the flange either steps inward or stands vertical, so a cap
//  prints with no overhang and no support, and its one pocket opens at
//  the bed.
//
//  WHY THIS PART EXISTS. The fork is a closed arch with no dropout, so a
//  wheel has to come in sideways between the two cheeks and the screw
//  goes in after it. All of this used to be moulded onto the cheeks
//  themselves, reaching 4.3 mm inboard of each -- which left 4 mm of gap
//  for a 12 mm wheel to pass through. It could not be assembled.
//
//  Moving the collar onto the wheel instead cannot work: anything moulded
//  on the wheel turns with the wheel, so clamping it would lock the wheel
//  to the fork. The collar has to be clamped and it has to not turn, so it
//  belongs to neither -- it is its own part, and it arrives with the screw
//  once the wheel is already in place. The cheeks are then dead flat.
//
//  Part of lego-duplo-bakfiets.scad, which owns the parameters and the
//  library includes. Included, not used — it reads the parameters from
//  the main file's scope and so cannot be rendered on its own.
// =====================================================================

// --- validation ------------------------------------------------------
assert(pilot_d0 > collar_d + 0.4, "the pilot must be wider than the thrust collar in front of it");
assert(collar_d > bearing_id + 1, "the thrust collar has no material around the screw: raise bearing_race_d");
assert(
    collar_d < bearing_od - 2,
    "the thrust collar would press on the bearing's shield instead of its inner race: lower bearing_race_d"
);
assert(cap_reach > collar_h, "no room for the pilot between the cap's flange and the bearing: raise wheel_w");
assert(
    cap_key_r > pilot_d0 / 2,
    str(
        "the key flat would shave the pilot itself (down to ",
        2 * cap_key_r,
        " mm where the pilot is ",
        pilot_d0,
        " mm), so the pilot would no longer trace the bearing seat: lower cap_key"
    )
);
assert(cap_key > cap_fit, "cap_key is smaller than the fit it keys against, so the flat would not bite: raise it");
assert(
    cap_flange_d >= cap_hole_d + 2,
    "the flange barely overhangs its own hole and would pull through it: raise axle_boss_wall"
);
assert(
    head_recess <= recess_max,
    str(
        "screw_len = ",
        screw_len,
        " mm is too short for this axle: after sinking the nut ",
        nut_depth,
        " mm it would still need ",
        head_recess,
        " mm of counterbore under the head, and only ",
        recess_max,
        " mm of a cap is safe to hollow out. Use at least ",
        ceil(screw_min_len),
        " mm",
        nut_trap ? ", or raise cap_t" : ", or set nut_trap = true"
    )
);
assert(
    head_d + head_fit + 2 * 1.2 <= min(cap_flange_d, cap_boss_d),
    "the head counterbore does not fit inside the cap: raise axle_boss_wall, or widen the pilot with bore_lead_in"
);
assert(
    nut_across + 2 * 1.2 <= min(cap_flange_d, cap_boss_d),
    "the hex nut pocket does not fit inside the cap: raise axle_boss_wall, or widen the pilot with bore_lead_in"
);

echo(
    str(
        "A cap: ",
        collar_d,
        " mm collar on the bearing's inner race, reaching ",
        cap_reach,
        " mm in from the flange past a ",
        pilot_d0,
        " -> ",
        pilot_d2,
        " mm pilot; ",
        cap_boss_d,
        " mm boss keyed flat at ",
        cap_key_r,
        " mm in a ",
        cap_hole_d,
        " mm hole; ",
        cap_flange_d,
        " x ",
        cap_flange_t,
        " mm flange (cap_t ",
        cap_t,
        " + ",
        cap_extra,
        " for the screw's length) on both caps, floating ",
        cap_proud,
        " mm off the cheek"
    )
);
echo(
    str(
        "A axle: ",
        screw_spec,
        "x",
        screw_len,
        " screw + ",
        screw_spec,
        " nut per wheel, clamping ",
        screw_span,
        " mm cap to cap (shortest that fits: ",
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
        " mm of thread past the cap"
    )
);

// --- the screwless pin cap --------------------------------------------
// A5. Each pin fills half the inner race's bore, from the collar's tip to pin_gap / 2 short
// of the midplane, so the two caps' pins meet in the middle of the bearing without
// touching. The cap is otherwise the screw cap with no hole in it, so its boss, key and
// collar are the same numbers and it fits the same hole in the cheek.
pin_d    = bearing_id - pin_fit;
pin_len  = bearing_t / 2 - pin_gap / 2;
pin_lead = min(0.3, pin_len / 4); // chamfer on the pin's tip, so it finds the bore
pin_face = cap_face + pin_cap_t;  // outer face of a pin cap

assert(axle_style == "screw" || axle_style == "pin", "axle_style must be \"screw\" or \"pin\"");
assert(pin_len >= 1, "the pins would barely reach into the bearing: lower pin_gap");
assert(pin_d < collar_d - 0.8, "the pin is nearly as fat as the thrust collar it stands on: raise pin_fit");
assert(pin_cap_t > bottom_chamfer + 0.6, "pin_cap_t leaves almost nothing of the flange above its chamfer: raise it");

echo(
    str(
        "A pin cap: ",
        pin_d,
        " mm pin, ",
        pin_len,
        " mm long, into the ",
        bearing_id,
        " mm bore (",
        pin_gap,
        " mm between the two tips); ",
        cap_flange_d,
        " x ",
        pin_cap_t,
        " mm flange, its face ",
        pin_face,
        " mm off the midplane against ",
        axle_face,
        " for a screw cap"
    )
);

// --- the hole part A plugs into ---------------------------------------
// A3's own negative, so the cheek's hole and the boss that fills it can never drift apart:
// a cap_hole_d cylinder with its top shaved off at cap_key_r, half the fit above where the
// boss's own flat sits. F7 cuts this through each cheek; nothing else in the frame does.
// Anchored at its -Y end, so the caller places that end on the face it starts from.
module cap_hole(l) {
    key = cap_key_r + cap_fit / 2;
    intersection() {
        ycyl(d = cap_hole_d, l = l, anchor = FRONT);
        up(key) cuboid([cap_hole_d + ovr, l + ovr, 2 * cap_hole_d], anchor = FRONT + TOP);
    }
}

// --- part A -----------------------------------------------------------
// Built along +Y from the bike's midplane, in the same coordinates the frame uses, so the
// right-hand cap is cap_part() as written and the left-hand one is yflip() of it.
//
// The clamp runs nut -> cap -> inner race -> cap -> head and closes on itself. That is what
// cap_proud buys: the flange stops cap_proud short of bearing on the cheek, so tightening
// the screw can never pull the two cheeks inward onto the wheel's faces. The only printed
// surface that touches the bearing is A1's tip, landing on the inner race and nothing else
// -- not the shield, not the outer race, which turns with the wheel.
//
// nut = true cuts the hex pocket, nut = false the counterbore under the head.
// A1 to A4 as solids, with a flange flange_t thick: the body every cap shares.
module cap_solid(flange_t) {
    // A1: the thrust collar
    back(bearing_t / 2)
        ycyl(d = collar_d, l = collar_h, anchor = FRONT);
    // A2: the pilot -- straight while the bearing seat is straight, then 45 degrees
    // out with the seat's own lead-in cone, a constant pilot_gap off it either way
    if (pilot_y1 > pilot_y0)
        back(pilot_y0) ycyl(d = pilot_d0, l = pilot_y1 - pilot_y0, anchor = FRONT);
    back(pilot_y1) ycyl(d1 = pilot_d1, d2 = pilot_d2, l = wheel_w / 2 - pilot_y1, anchor = FRONT);
    // A3: the boss, from the wheel's face out through the cheek to the flange
    back(wheel_w / 2)
        ycyl(d = cap_boss_d, l = cap_face - wheel_w / 2, anchor = FRONT);
    // A4: the flange, chamfered on the edge that faces the bed
    back(cap_face)
        ycyl(d = cap_flange_d, l = flange_t, anchor = FRONT, chamfer2 = bottom_chamfer);
}

// A3's key: one flat off the top, from where the pilot's cone first grows past cap_key_r
// out to the flange, which stays a full disc. It stops the cap -- and so the nut buried in
// it -- from turning, and it gives the cheek's printed hole a short flat roof to bridge.
module cap_key_cut() {
    back(pilot_y1)
        up(cap_key_r)
            cuboid(
                [2 * cap_flange_d, cap_face - pilot_y1, 2 * cap_flange_d],
                anchor = FRONT + BOTTOM
            );
}

module cap_part(nut) {
    difference() {
        cap_solid(cap_flange_t);
        cap_key_cut();
        // The screw's own hole, from the collar's tip right through the flange. Sized from
        // BOSL2's screw tables, like the pocket and the head below, rather than by hand.
        back((bearing_t / 2 + axle_face) / 2)
            screw_hole(
                screw_spec,
                head = "none",
                thread = false,
                tolerance = screw_fit,
                bevel = false,
                l = cap_reach + cap_flange_t + 2 * ovr,
                orient = BACK,
                anchor = CENTER
            );
        // A4: the nut's hex pocket, or the counterbore under the screw's head. Printed
        // flange-down, both are vertical prisms rising off the bed -- nothing to bridge.
        if (nut && nut_depth > 0)
            back(axle_face + ovr)
                nut_trap_inline(
                    l = nut_depth + ovr,
                    spec = screw_spec,
                    $slop = nut_fit / 2,
                    anchor = TOP,
                    orient = BACK,
                    spin = 30
                );
        if (!nut && head_recess > 0) back(axle_face + ovr)
            ycyl(d = head_d + head_fit, l = head_recess + ovr, anchor = BACK);
    }
}

// --- part A, screwless: the pin cap -----------------------------------
// Built like cap_part(), along +Y from the midplane; the left-hand one is yflip() of it.
// With no screw nothing clamps the stack: the collar still lands on the inner race and the
// flange still floats cap_proud off the cheek, but what keeps the cap in is friction -- the
// keyed boss in its hole and the A5 pin in the bearing's bore. The pin also does what the
// screw did for the inner race: it holds it on the axis, so the bearing turns and not the
// race on the caps. Printed flange-down like the others, the pin is the top of the print.
module cap_pin_part() {
    difference() {
        cap_solid(pin_cap_t);
        cap_key_cut();
    }
    // A5: the pin, from the collar's tip in toward the midplane, chamfered at its tip
    back(pin_gap / 2)
        ycyl(d = pin_d, l = pin_len + eps, anchor = FRONT, chamfer1 = pin_lead);
}
