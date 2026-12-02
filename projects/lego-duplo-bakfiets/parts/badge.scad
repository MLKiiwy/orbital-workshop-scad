// LEGO DUPLO bakfiets — the moulded lettering shared by the cargo box and the rain tent
// SPDX-License-Identifier: CC-BY-NC-SA-4.0
// =====================================================================
//  The badge — the bike's name, drawn the way a wordmark is: the letters,
//  and a rounded outline standing off them at a constant gap all the way
//  round. The outline is just the word offset twice:
//
//      offset(badge_gap + badge_frame_t)  minus  offset(badge_gap)
//
//  so it needs no font metrics and works for any string in any font. With
//  badge_gap large enough that neighbouring letters' offsets touch, the
//  outline stops tracing each letter and becomes one smooth shape around
//  the whole word, which is the look this is after. Too small a gap and it
//  traces the letters individually -- and can leave a crumb inside a
//  closed counter like the bowl of a "C", where the outer offset bridges
//  the opening and the inner one does not. The default gap is set past
//  that point for "Celeste" in Liberation Sans Bold.
//
//  Used twice, in opposite relief, because the two faces print facing
//  opposite ways:
//
//    B4  raised on both sides of the cargo box. Those walls stand almost
//        vertical on the plate, so a 0.8 mm relief is just a short ledge.
//    T5  sunk into the tent roof. The tent prints roof-down, so a raised
//        roof badge would be the only thing touching the bed and the whole
//        roof would start in mid-air above it. Sunk, the roof lies flat on
//        the bed and the lettering is a pocket the print bridges over.
//
//  This is not a printed part: it is a helper both part files call, like
//  parts/duplo.scad. It is included by lego-duplo-bakfiets.scad, which
//  owns the parameters, and renders nothing on its own.
// =====================================================================

// --- derived ---------------------------------------------------------
badge_on     = badge_word != "";
// how far the outline's outer edge stands off the letters
badge_margin = badge_gap + badge_frame_t;
// How far the relief is rooted behind the surface it sits on, so it welds to the wall
// instead of merely touching it. Only the raised badge uses it.
badge_root   = 0.4;

// OpenSCAD cannot measure text, so the fit checks below work from an average glyph
// advance. badge_em is that average; the height is near enough exact.
function badge_w(size) = len(badge_word) * size * badge_em + 2 * badge_margin;
function badge_h(size) = size + 2 * badge_margin;

// --- validation ------------------------------------------------------
assert(
    badge_frame_t >= 0.9,
    "badge_frame_t must be >= 0.9 mm (2 extrusion lines at 0.45 mm) or the outline will not print"
);
assert(badge_gap > 0, "badge_gap must be positive: at 0 the outline merges into the letters");

// --- the 2D wordmark --------------------------------------------------
module badge_glyphs(size) {
    text(badge_word, size = size, font = badge_font, halign = "center", valign = "center", $fn = badge_fn);
}

module badge_2d(size) {
    if (badge_on) union() {
        badge_glyphs(size);
        difference() {
            offset(r = badge_margin, $fn = badge_fn) badge_glyphs(size);
            offset(r = badge_gap, $fn = badge_fn) badge_glyphs(size);
        }
    }
}

// --- the 3D relief ----------------------------------------------------
// A slab of the wordmark standing `out` proud of the XZ plane and rooted `in` behind
// it, reading along +X and facing -Y. zrot(180) turns it round to face +Y and it still
// reads the right way, which is how the same module does both sides of the box.
module badge_slab(size, out, in) {
    xrot(90) down(in) linear_extrude(height = out + in) badge_2d(size);
}
