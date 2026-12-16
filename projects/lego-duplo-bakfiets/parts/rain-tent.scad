// LEGO DUPLO bakfiets — part T, the rain tent: skirt and rim ledge, leaning canopy, windows
// SPDX-License-Identifier: CC-BY-NC-SA-4.0
// =====================================================================
//  Part T — Rain tent (x1).
//
//    T1  skirt           the band that slips over the box collar (B2)
//    T2  canopy          the walls and roof, leaning in toward the front
//    T3  windows         one per side; two cutting prisms do all four
//    T4  mullion cross   left standing inside the side windows
//    T5  roof badge      badge_text sunk into the roof (parts/badge.scad)
//    T6  rim ledge       the ring inside the skirt that sits on the box rim
//
//  Modelled in ride position, relative to the centre of the box rim (the
//  main file puts it at x = deck_x + box_shift). Prints roof-down.
//
//  The tent mirrors the cargo box: vertical at the back so it stays clear of
//  the handlebar, leaning IN toward the front by as much as the box leans
//  out, so the two read as one diamond. Printed roof-down that lean becomes
//  an overhang of atan(box_flare_front / tent_h) from vertical, which is why
//  tent_h has to stay large enough to keep it under 45 degrees.
//
//  Part of lego-duplo-bakfiets.scad, which owns the parameters and the
//  library includes. Included, not used — it reads the parameters from
//  the main file's scope and so cannot be rendered on its own.
// =====================================================================

// --- derived ---------------------------------------------------------
tent_z0    = box_rim_z - tent_skirt_h;
tent_top_z = box_rim_z + tent_h;
tent_out_x = box_top_x + 2 * tent_wall;
tent_out_y = box_top_y + 2 * tent_wall;

// The tent mirrors the box: the back wall is vertical and the front wall leans IN by as
// much as the box leans OUT, so the two read as one diamond.
tent_lean_x = box_flare_front * tent_mirror;
tent_lean_y = 2 * box_flare_y * tent_mirror;
tent_roof_x = tent_out_x - tent_lean_x;
tent_roof_y = tent_out_y - tent_lean_y;

// Outer section of the tent at height z above the box rim. The back wall is vertical, so
// only the front edge moves; tent_cx is how far back the section's centre has travelled.
function tent_sx(z) = tent_out_x - tent_lean_x * z / tent_h;
function tent_cx(z) = -tent_lean_x * z / (2 * tent_h);
function tent_sy(z) = tent_out_y - tent_lean_y * z / tent_h;

// Minimum wall left beside and above a window, mm. Below this the corner is too fragile
// to survive a toddler and, printed roof-down, too narrow to anchor the window's bridge.
win_wall_min = 4;
// A side window is a rectangle in a leaning trapezoid, so it is centred on the section
// at its own top edge -- the narrowest part of the wall it has to fit inside.
win_top_z    = tent_window_z + tent_window_side_h / 2;
win_side_cx  = tent_cx(win_top_z);

// T5: the roof is the prismoid's top face -- flat, and shifted back by half the lean.
tent_roof_cx = -tent_lean_x / 2;
// Corner radius of that face, and the margin the badge keeps off its edge.
tent_roof_r  = box_round + tent_wall;
roof_margin  = 1.5;

// Is a w x h rectangle, centred, inside a rounded rectangle of half-extents hx, hy and
// corner radius r? Only the corner quadrant can fail, and only once both half-extents
// are past the corner's centre.
function in_rrect(w, h, hx, hy, r) =
    w / 2 <= hx &&
        h / 2 <= hy &&
        (w / 2 <= hx - r || h / 2 <= hy - r || norm([w / 2 - (hx - r), h / 2 - (hy - r)]) <= r);

// --- validation ------------------------------------------------------
assert(tent_wall >= 0.9, "tent_wall must be >= 0.9 mm (2 extrusion lines at 0.45 mm)");
assert(
    tent_wall - tent_fit >= 0.9,
    "tent_fit leaves the skirt under 0.9 mm thick: lower tent_fit or thicken tent_wall"
);
assert(
    tent_ledge <= box_wall - 0.8,
    "tent_ledge reaches past the flat of the box rim into its inner chamfer: lower tent_ledge or thicken box_wall"
);
assert(
    tent_lean_x * tent_ledge / tent_h < 3 / 4 * tent_wall,
    "the rim ledge pokes out through the leaning front wall: lower tent_ledge or tent_mirror, or raise tent_h"
);
assert(
    tent_skirt_h <= box_collar_h,
    "tent_skirt_h must not exceed box_collar_h, or the skirt binds on the flare below it"
);
assert(
    tent_window_fb_w <= tent_sy(tent_window_z + tent_window_fb_h / 2) - 2 * win_wall_min,
    "tent_window_fb_w leaves under 4 mm of wall beside it: narrow it or lower tent_window_z"
);
assert(
    tent_window_side_w <= tent_sx(win_top_z) - 2 * win_wall_min,
    "tent_window_side_w leaves under 4 mm of wall at the leaning front corner: narrow it, lower tent_window_z or raise tent_h"
);
assert(
    tent_window_fb_w / 2 <= tent_out_y / 2 - tent_wall - win_wall_min,
    "tent_window_fb_w runs into the side walls: narrow it"
);
assert(
    tent_window_z - max(tent_window_fb_h, tent_window_side_h) / 2 > 2,
    "tent windows would run into the box rim: raise tent_window_z"
);
assert(
    tent_window_z + max(tent_window_fb_h, tent_window_side_h) / 2 < tent_h - tent_wall - 2,
    "tent windows would run into the roof: lower tent_window_z or the window heights"
);
assert(
    !tent_window_cross ||
        tent_window_side_w == 0 ||
        tent_window_bar_t + 2 * win_wall_min < min(tent_window_side_w, tent_window_side_h),
    "tent_window_bar_t is too thick for the side windows: there would be no glass left around the cross"
);

echo(
    str(
        "T3 windows: front/back ",
        tent_window_fb_w,
        " x ",
        tent_window_fb_h,
        " (max ",
        tent_sy(tent_window_z + tent_window_fb_h / 2) - 2 * win_wall_min,
        "), sides ",
        tent_window_side_w,
        " x ",
        tent_window_side_h,
        " (max ",
        tent_sx(win_top_z) - 2 * win_wall_min,
        ")"
    )
);
assert(
    !badge_on || badge_depth <= tent_wall - 0.4,
    "the roof badge is sunk nearly through the roof: reduce badge_depth or thicken tent_wall"
);
assert(
    !badge_on ||
        in_rrect(
            badge_w(badge_roof_size),
            badge_h(badge_roof_size),
            tent_roof_x / 2 - roof_margin,
            tent_roof_y / 2 - roof_margin,
            max(0.1, tent_roof_r - roof_margin)
        ),
    str(
        "the badge does not fit the tent roof (about ",
        badge_w(badge_roof_size),
        " x ",
        badge_h(badge_roof_size),
        " mm on a ",
        tent_roof_x,
        " x ",
        tent_roof_y,
        " mm roof): lower badge_roof_size, shorten badge_text or raise tent_h to widen the roof"
    )
);

echo(
    str(
        "T5 badge is about ",
        badge_w(badge_roof_size),
        " x ",
        badge_h(badge_roof_size),
        " mm on a ",
        tent_roof_x,
        " x ",
        tent_roof_y,
        " mm roof (estimated from badge_em, not measured)"
    )
);
echo(
    str(
        "T headroom above the box floor = ",
        box_rim_z + tent_h - tent_wall - box_floor_top,
        " mm (a DUPLO figure is about 40 mm tall)"
    )
);

// --- T1 + T2: skirt and canopy ----------------------------------------
module tent_shell() {
    difference() {
        union() {
            // T1: skirt band that grips the box collar
            up(tent_z0)
                cuboid(
                    [tent_out_x, tent_out_y, tent_skirt_h + eps],
                    rounding = box_round + tent_wall,
                    edges = "Z",
                    anchor = BOTTOM
                );
            // T2: canopy, leaning in toward the front with the back wall vertical
            up(box_rim_z - eps)
                prismoid(
                    size1 = [tent_out_x, tent_out_y],
                    size2 = [tent_roof_x, tent_roof_y],
                    shift = [-tent_lean_x / 2, 0],
                    h = tent_h + eps,
                    rounding = box_round + tent_wall,
                    anchor = BOTTOM
                );
        }
        // skirt bore: tent_fit per side around the box collar
        up(tent_z0 - ovr)
            cuboid(
                [box_top_x + 2 * tent_fit, box_top_y + 2 * tent_fit, tent_skirt_h + ovr],
                rounding = box_round,
                edges = "Z",
                anchor = BOTTOM
            );
        // canopy cavity
        up(box_rim_z - eps)
            prismoid(
                size1 = [tent_out_x - 2 * tent_wall, tent_out_y - 2 * tent_wall],
                size2 = [tent_roof_x - 2 * tent_wall, tent_roof_y - 2 * tent_wall],
                shift = [-tent_lean_x / 2, 0],
                h = tent_h - tent_wall,
                rounding = box_round,
                anchor = BOTTOM
            );
    }
}

// --- T3 + T4: windows and mullion cross -------------------------------
// One window per side, as two prisms: each runs clean through the tent and so cuts the
// wall at both ends. The two pairs are sized separately because they are limited by
// different things -- the front and back by the tent's width, the sides by its much
// greater length. Printed roof-down a window's lower edge becomes a bridge across its
// own width, which is why the corners are rounded hard and the mullions help.
module tent_windows() {
    up(box_rim_z + tent_window_z) {
        // left and right, with the mullion cross left standing inside them
        if (tent_window_side_w > 0)
            right(win_side_cx) difference() {
                cuboid(
                    [tent_window_side_w, tent_out_y + ovr, tent_window_side_h],
                    rounding = min(tent_window_side_w, tent_window_side_h) / 3,
                    edges = "Y"
                );
                // T4: the bars span the full width of the tent, so what survives the cut
                // is exactly the wall thickness in each side wall. They stop short of the
                // front and back walls, so those windows stay clear panes.
                if (tent_window_cross) {
                    cuboid([tent_window_bar_t, tent_out_y + ovr, tent_window_side_h]);
                    cuboid([tent_window_side_w, tent_out_y + ovr, tent_window_bar_t]);
                }
            }
        // front and back
        if (tent_window_fb_w > 0)
            right(tent_cx(tent_window_z))
                cuboid(
                    [tent_out_x + ovr, tent_window_fb_w, tent_window_fb_h],
                    rounding = min(tent_window_fb_w, tent_window_fb_h) / 3,
                    edges = "X"
                );
    }
}

// --- T5: roof badge ---------------------------------------------------
// Sunk, not raised. The tent prints roof-down: a raised badge would be the only thing
// touching the bed and the whole roof would start in mid-air above it. Sunk, the roof
// lies flat on the bed and the lettering is a pocket the print bridges over.
module tent_badge() {
    if (badge_on) translate([tent_roof_cx, 0, tent_top_z - badge_depth])
        linear_extrude(height = badge_depth + ovr)
            badge_2d(badge_roof_size);
}

// --- T6: rim ledge ---------------------------------------------------
// The skirt clears the collar by tent_fit all round, so this ring is what the tent sits
// on: a flat underside on the box rim, tent_ledge wide. It narrows at 45 degrees up into
// the canopy wall, so printed roof-down it is a plain 45-degree overhang, not a shelf.
module tent_ledge_ring() {
    up(box_rim_z)
        rect_tube(
            // the outer edge runs a quarter of a wall into the canopy wall, so the two fuse
            size = [box_top_x + tent_wall / 2, box_top_y + tent_wall / 2],
            isize1 = [box_top_x - 2 * tent_ledge, box_top_y - 2 * tent_ledge],
            isize2 = [box_top_x, box_top_y],
            h = tent_ledge,
            rounding = box_round,
            irounding1 = max(0, box_round - tent_ledge),
            irounding2 = box_round,
            anchor = BOTTOM
        );
}

// --- part T -----------------------------------------------------------
module tent_part() {
    difference() {
        union() {
            tent_shell();
            tent_ledge_ring();
        }
        tent_windows();
        tent_badge();
    }
}
