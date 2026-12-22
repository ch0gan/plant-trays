// =====================================================================
// Tray 1: Japanese suiban-style carnivorous plant tray
// One shared water basin, 3 pot cells, 2 removable drain plates.
// Units: millimeters. Printer: Anycubic Kobra S1 (250 x 250 bed).
// =====================================================================

// ---------- What to render ------------------------------------------
// "assembly"     : tray + plates in place (preview only)
// "tray"         : tray only, upright
// "plate"        : one drain plate, upright
// "tray_print"   : tray upside down, rotated diagonally for the bed
// "plate_print"  : one drain plate upside down, ready to print
part_to_render = "assembly";
show_pots_in_assembly   = false;
show_water_in_assembly  = false;
show_print_bed_outline  = true;   // only in *_print modes

// ---------- Tray outer size (measured at the lip) --------------------
tray_length_at_lip      = 256;
tray_width_at_lip       = 100;
tray_corner_radius      = 15;     // your choice; keep >= 8 to fit the bed diagonally

// ---------- Tray body ------------------------------------------------
tray_rim_height         = 25;     // floor bottom to lip top (feet not included)
tray_wall_thickness     = 2.4;
tray_floor_thickness    = 2.4;
tray_wall_flare_angle   = 8;      // degrees outward from vertical

// ---------- Lip band -------------------------------------------------
lip_band_height         = 4;
lip_band_overhang       = 1.8;    // how far the lip sticks out past the wall top
// Rounding on the top outer edge; it sits on the bed, so keep it 1 or less
lip_top_round           = 0.8;    // [0:0.1:2]
// Rounding on the bottom outer edge, where the lip meets the wall
lip_bottom_round        = 1.5;    // [0:0.1:3]

// ---------- Inward-rolled lip ----------------------------------------
// The top of the wall curls in over the water. Its top stays flat, so it
// sits on the bed when the tray prints upside down: no supports needed.
// Show the inward lip
inner_lip_enabled           = true;
// How far the lip reaches in past the inside wall
inner_lip_width             = 3;    // [1:0.5:8]
// Thickness of the flat part at the top
inner_lip_thickness         = 2.5;  // [1:0.1:5]
// How far down the wall the curl runs below the flat part
inner_lip_curl_height       = 3;    // [0:0.5:8]
// Rounding on the top inner edge; keep it 1 or less for a clean first layer
inner_lip_top_round         = 0.8;  // [0:0.1:2]

// ---------- Decorative outer bead ------------------------------------
// Rounded bead that sticks out of the outside wall. It adds material,
// so the wall keeps its full thickness. The profile is a half ellipse:
// when depth = height / 2, it is a half circle.
// The sliders show in OpenSCAD's Customizer (Window > Customizer).
// Show the bead
outer_bead_enabled          = true;
// Center of the bead, measured down from the lip top
outer_bead_below_lip_top    = 9;    // [1:0.5:24]
// Bead height, measured up the wall
outer_bead_height           = 2;  // [0.4:0.1:6]
// How far the bead sticks out from the wall
outer_bead_depth            = 1;  // [0.2:0.1:3]

// ---------- Water depth and optional fill-line ridge ----------------
// fill_line_height is the max water depth; the checks and the water preview
// use it even when the ridge is off.
// Set fill_line_enabled to true to add a raised mark on the inside wall at
// that height. Off by default, so the inside wall is smooth.
fill_line_enabled       = false;
fill_line_height        = 10;     // above the floor surface = max water depth (0.39 in)
fill_line_ridge_height  = 1.2;    // at the wall; V-shaped, so it prints without supports
fill_line_ridge_depth   = 0.6;    // how far it sticks out from the wall

// ---------- Cells and ribs -------------------------------------------
cell_count              = 3;
// Low dividers between the cells. Off by default: the drain plate stands
// keep the pots apart. The plates are still sized to the cells either way.
ribs_enabled            = false;
rib_height              = 10;     // above the floor surface
rib_thickness           = 2;
rib_water_gap_width     = 10;     // notch at the bottom so water flows between cells
rib_water_gap_height    = 3;

// ---------- Cloud feet -----------------------------------------------
foot_height             = 8;
foot_length             = 31;     // along the tray length
foot_thickness          = 9;      // across the tray width
foot_flat_length        = 13;     // flat part that touches the table
foot_inset_from_end     = 6;      // from the end of the tray bottom
foot_inset_from_side    = 1;      // from the side of the tray bottom
// Rounding on every outside edge of the feet
foot_round              = 1.5;    // [0:0.1:3]

// ---------- Tray bottom edge -----------------------------------------
// Rounding on the bottom outer edge of the tray body. Keep it no more than
// foot_inset_from_side, or the feet stick out past the rounded edge.
body_bottom_round       = 1;      // [0:0.1:3]

// ---------- Seal stamp on the bottom ---------------------------------
// A square potter's seal on the underside: a frame with characters inside.
// "raised" adds material and never thins the floor. "pressed" cuts into
// the floor, leaving tray_floor_thickness - seal_depth under the water.
// Show the seal
seal_enabled            = true;
// Characters inside the frame (草 = kusa, "grass, plant")
seal_text               = "草";
// Font; needs a font with Japanese characters
seal_font               = "Yu Gothic:style=Bold";
seal_style              = "raised"; // [raised, pressed]
// Outside size of the square frame
seal_size               = 15;     // [8:0.5:30]
// Width of the frame line
seal_frame_width        = 1.2;    // [0.6:0.1:3]
// Gap between the frame and the characters
seal_margin             = 1.5;    // [0.5:0.1:4]
// How far the seal sticks out (raised) or cuts in (pressed)
seal_depth              = 0.6;    // [0.2:0.1:1.2]
// Corner rounding of the frame
seal_corner_radius      = 1;      // [0:0.1:4]
// Turn of the characters; 180 reads upright when you tip the tray toward
// you over its long front edge, 0 when you flip it end over end
seal_rotation           = 180;    // [0, 90, 180, 270]
// Center of the seal, along the length from the tray center
seal_offset_x           = 0;
// Center of the seal, across the width from the tray center
seal_offset_y           = 0;

// ---------- Drain plates ---------------------------------------------
plate_cells             = [0, 2]; // which cells get a plate (0 = left end, 1 = middle)
plate_stand_height      = 15;     // floor surface to top of the deck
plate_deck_thickness    = 2.4;
plate_clearance         = 2;      // gap to ribs and walls on each side
plate_corner_radius     = 4;
plate_slot_width        = 3;
plate_slot_spacing      = 10;     // center to center
plate_slot_margin       = 6;      // solid border around the slots
plate_leg_diameter      = 4;
plate_leg_inset         = 4;      // leg center from the plate edge
min_air_gap_above_water = 2;      // safety check only

// ---------- Pots (preview only) --------------------------------------
pot_rim_diameter        = 75;     // measured pots
pot_base_diameter       = 56;
pot_height              = 62;

// ---------- Printer --------------------------------------------------
print_bed_size          = 250;
print_bed_margin        = 3;

// ---------- Quality --------------------------------------------------
$fn                     = 64;
epsilon                 = 0.01;

// =====================================================================
// Derived values (no need to edit below)
// =====================================================================
flare_per_mm_height     = tan(tray_wall_flare_angle);
body_top_z              = tray_rim_height - lip_band_height;
body_top_length         = tray_length_at_lip - 2 * lip_band_overhang;
body_top_width          = tray_width_at_lip  - 2 * lip_band_overhang;
body_bottom_length      = body_top_length - 2 * body_top_z * flare_per_mm_height;
body_bottom_width       = body_top_width  - 2 * body_top_z * flare_per_mm_height;
body_top_corner_radius  = max(tray_corner_radius - lip_band_overhang, 1);

// Outer size at any height z (0 = bottom of tray body)
function outer_inset_at(z) = lip_band_overhang + (body_top_z - z) * flare_per_mm_height;
// Inner (cavity) size at height z
function inner_inset_at(z) = outer_inset_at(z) + tray_wall_thickness;

floor_inner_length      = tray_length_at_lip - 2 * inner_inset_at(tray_floor_thickness);
floor_inner_width       = tray_width_at_lip  - 2 * inner_inset_at(tray_floor_thickness);
cell_pitch              = floor_inner_length / cell_count;
function cell_center_x(i) = -floor_inner_length / 2 + cell_pitch * (i + 0.5);

plate_length            = cell_pitch - rib_thickness - 2 * plate_clearance;
plate_width             = floor_inner_width - 2 * plate_clearance;
plate_leg_height        = plate_stand_height - plate_deck_thickness;

diagonal_footprint      = (tray_length_at_lip + tray_width_at_lip - 4 * tray_corner_radius) / sqrt(2)
                          + 2 * tray_corner_radius;

outer_bead_center_z     = tray_rim_height - outer_bead_below_lip_top;

inner_lip_flat_bottom_z = tray_rim_height - inner_lip_thickness;
inner_lip_bottom_z      = inner_lip_flat_bottom_z - inner_lip_curl_height;
// Narrowest opening across the width, at the inner edge of the lip
inner_lip_opening_width = tray_width_at_lip
                          - 2 * (inner_inset_at(inner_lip_flat_bottom_z) + inner_lip_width);

// ---------- Checks ---------------------------------------------------
assert(2 * foot_round < foot_thickness, "foot_round must be less than half of foot_thickness.");
if (seal_enabled) {
    assert(seal_style == "raised" || seal_style == "pressed", "seal_style must be \"raised\" or \"pressed\".");
    assert(seal_depth < foot_height, "seal_depth must be less than foot_height, or the seal touches the table.");
    if (seal_style == "pressed")
        assert(tray_floor_thickness - seal_depth >= 1.6,
               "A pressed seal this deep leaves less than 1.6 mm of floor under the water. Reduce seal_depth.");
}
assert(body_bottom_round < tray_floor_thickness + 1, "body_bottom_round is too large for the floor.");
if (body_bottom_round > foot_inset_from_side)
    echo("WARNING: body_bottom_round is larger than foot_inset_from_side, so the feet stick out past the rounded bottom edge.");
assert(lip_top_round + lip_bottom_round <= lip_band_height,
       "lip_top_round + lip_bottom_round must not be more than lip_band_height.");
if (inner_lip_enabled) {
    assert(inner_lip_top_round <= inner_lip_thickness,
           "inner_lip_top_round must not be larger than inner_lip_thickness.");
    assert(inner_lip_bottom_z >= tray_floor_thickness + fill_line_height + 1,
           "Inward lip reaches down to the water line. Reduce inner_lip_thickness or inner_lip_curl_height.");
    assert(inner_lip_opening_width >= plate_width + 2,
           str("Opening under the inward lip (", inner_lip_opening_width,
               " mm) is too narrow for the drain plates (", plate_width, " mm). Reduce inner_lip_width."));
    if (inner_lip_opening_width < pot_base_diameter + 4)
        echo("WARNING: pot bottoms barely fit through the opening under the inward lip.");
    echo(str("Opening under the inward lip: ", inner_lip_opening_width, " mm across"));
}
if (outer_bead_enabled) {
    assert(outer_bead_center_z + outer_bead_height / 2 <= body_top_z,
           "Outer bead runs into the lip band. Increase outer_bead_below_lip_top or reduce outer_bead_height.");
    assert(outer_bead_center_z - outer_bead_height / 2 >= 0,
           "Outer bead runs past the bottom of the tray. Reduce outer_bead_below_lip_top or outer_bead_height.");
    if (outer_bead_depth > outer_bead_height / 2)
        echo("WARNING: outer bead sticks out more than half its height. Its underside may sag when printed upside down.");
}
assert(fill_line_height + min_air_gap_above_water <= plate_leg_height,
       "Water fill line is too close to the drain plate deck.");
if (ribs_enabled)
    assert(rib_height < fill_line_height, "Ribs should be lower than the water line.");
echo(str("Diagonal footprint on bed: ", diagonal_footprint, " mm (bed ", print_bed_size, ")"));
if (diagonal_footprint > print_bed_size - 2 * print_bed_margin)
    echo("WARNING: tray does not fit the bed diagonally. Increase tray_corner_radius or shrink the tray.");
echo(str("Drain plate size: ", plate_length, " x ", plate_width, " mm"));

// =====================================================================
// Helpers
// =====================================================================
module rounded_rectangle(length, width, radius) {
    r = max(min(radius, length / 2 - epsilon, width / 2 - epsilon), 0.5);
    offset(r = r) square([length - 2 * r, width - 2 * r], center = true);
}

// Rounded outline of the tray at a given inset from the lip outline
module outline_at_inset(inset) {
    rounded_rectangle(tray_length_at_lip - 2 * inset,
                      tray_width_at_lip  - 2 * inset,
                      tray_corner_radius - inset);
}

// Thin slab of an outline at height z (used for hulls)
module outline_slab(inset, z) {
    translate([0, 0, z]) linear_extrude(epsilon) outline_at_inset(inset);
}

function cubic_bezier(p0, p1, p2, p3, steps) =
    [for (i = [1 : steps]) let(t = i / steps, u = 1 - t)
        u*u*u*p0 + 3*u*u*t*p1 + 3*u*t*t*p2 + t*t*t*p3];

// =====================================================================
// Tray parts
// =====================================================================
module tray_outer_solid() {
    // body, with a rounded bottom outer edge; profile of [z, inset] points
    steps   = 10;
    r       = body_bottom_round;
    profile = concat(
        [for (i = [0 : steps]) let(a = 90 * i / steps, z = r - r * cos(a))
             [z, outer_inset_at(z) + r - r * sin(a)]],
        [[body_top_z, outer_inset_at(body_top_z)]]);
    for (i = [0 : len(profile) - 2])
        hull() {
            outline_slab(profile[i][1],     profile[i][0]);
            outline_slab(profile[i + 1][1], profile[i + 1][0] - epsilon);
        }
    lip_band();
}

// Lip band with rounded top and bottom outer edges, built from a profile of
// [z, inset] points from the bottom up
module lip_band() {
    steps = 10;
    rb    = lip_bottom_round;
    rt    = lip_top_round;
    bottom = [for (i = [0 : steps]) let(a = 90 * i / steps)
                  [body_top_z + rb - rb * cos(a), rb - rb * sin(a)]];
    top    = [for (i = [0 : steps]) let(a = 90 * i / steps)
                  [tray_rim_height - rt + rt * sin(a), rt - rt * cos(a)]];
    profile = concat(bottom, top);
    for (i = [0 : len(profile) - 2])
        hull() {
            outline_slab(profile[i][1],     profile[i][0]);
            outline_slab(profile[i + 1][1], profile[i + 1][0] - epsilon);
        }
}

module tray_cavity() {
    hull() {
        outline_slab(inner_inset_at(tray_floor_thickness), tray_floor_thickness);
        outline_slab(inner_inset_at(tray_rim_height + 1), tray_rim_height + 1);
    }
}

// Half-ellipse bead around the outside wall, centered at height z_center
module outer_bead(z_center, height, depth) {
    steps = 12;
    half  = height / 2;
    function bead_z(i)   = z_center - half * cos(180 * i / steps);
    function bead_out(i) = depth * sin(180 * i / steps);
    difference() {
        for (i = [0 : steps - 1])
            hull() {
                outline_slab(outer_inset_at(bead_z(i))     - bead_out(i),     bead_z(i));
                outline_slab(outer_inset_at(bead_z(i + 1)) - bead_out(i + 1), bead_z(i + 1) - epsilon);
            }
        // hollow it out, leaving a ring that reaches 1 mm into the wall
        translate([0, 0, z_center - half - 1])
            linear_extrude(height + 2) outline_at_inset(outer_inset_at(z_center - half) + 1);
    }
}

// Ring on the inside wall shaped by a profile of [z, reach] points, from the
// bottom up. reach = how far it sticks in past the inside wall at height z.
module inner_wall_ring(profile) {
    z_low  = profile[0][0];
    z_high = profile[len(profile) - 1][0];
    difference() {
        // band that reaches 1 mm into the wall, so it fuses with it
        translate([0, 0, z_low]) linear_extrude(z_high - z_low) outline_at_inset(inner_inset_at(z_low) - 1);
        // remove everything inward of the profile (the last step runs 1 mm
        // past the top, so the ring's top face is flush with the rim)
        steps = concat(profile, [[z_high + 1, profile[len(profile) - 1][1]]]);
        for (i = [0 : len(steps) - 2])
            hull() {
                outline_slab(inner_inset_at(steps[i][0])     + steps[i][1],     steps[i][0] - epsilon);
                outline_slab(inner_inset_at(steps[i + 1][0]) + steps[i + 1][1], steps[i + 1][0]);
            }
    }
}

// Inward-rolled lip: a rounded curl under a flat top
module inner_lip() {
    steps  = 10;
    w      = inner_lip_width;
    r      = inner_lip_top_round;
    // curl: quarter ellipse from the wall out to the lip edge
    curl   = [for (i = [0 : steps]) let(a = 90 * i / steps)
                  [inner_lip_flat_bottom_z - inner_lip_curl_height * cos(a), w * sin(a)]];
    // rounded top inner edge
    top    = [for (i = [1 : steps]) let(a = 90 * i / steps)
                  [tray_rim_height - r + r * sin(a), w - r + r * cos(a)]];
    edge   = r > 0 ? [[tray_rim_height - r, w]] : [];
    inner_wall_ring(concat(curl, edge, r > 0 ? top : [[tray_rim_height, w]]));
}

// V-shaped ridge that sticks out of the inside wall at height z_center
module fill_line_ridge(z_center, height, depth) {
    z_low  = z_center - height / 2;
    z_high = z_center + height / 2;
    difference() {
        // band that reaches 1 mm into the wall, so it fuses with it
        translate([0, 0, z_low]) linear_extrude(height) outline_at_inset(inner_inset_at(z_low) - 1);
        // remove everything inward of the V profile
        hull() {
            outline_slab(inner_inset_at(z_low), z_low - epsilon);
            outline_slab(inner_inset_at(z_center) + depth, z_center);
        }
        hull() {
            outline_slab(inner_inset_at(z_center) + depth, z_center);
            outline_slab(inner_inset_at(z_high), z_high);
        }
        translate([0, 0, z_high - epsilon]) linear_extrude(1) outline_at_inset(0);
        translate([0, 0, z_low - 1 + epsilon])  linear_extrude(1) outline_at_inset(0);
    }
}

module cell_ribs() {
    intersection() {
        tray_cavity();
        for (i = [1 : cell_count - 1])
            translate([-floor_inner_length / 2 + cell_pitch * i, 0, 0])
                difference() {
                    translate([-rib_thickness / 2, -tray_width_at_lip / 2, 0])
                        cube([rib_thickness, tray_width_at_lip, tray_floor_thickness + rib_height]);
                    translate([-rib_thickness, -rib_water_gap_width / 2, tray_floor_thickness - epsilon])
                        cube([rib_thickness * 2, rib_water_gap_width, rib_water_gap_height]);
                }
    }
}

// Profile in (x = along length, y = height). x = 0 is the outer end.
// extra_top raises the top edge, so a rounded foot still reaches into the tray.
module cloud_foot_2d(extra_top = 0) {
    curve = cubic_bezier([foot_flat_length, 0],
                         [foot_flat_length + (foot_length - foot_flat_length) * 0.45, 0],
                         [foot_flat_length + (foot_length - foot_flat_length) * 0.65, foot_height * 0.6],
                         [foot_length, foot_height + epsilon], 16);
    polygon(concat([[0, foot_height + epsilon + extra_top], [0, 2], [1, 0.3], [2, 0]], curve,
                   [[foot_length, foot_height + epsilon + extra_top]]));
}

// One foot, extruded across its thickness, with every outside edge rounded
module cloud_foot_3d() {
    r = foot_round;
    if (r > 0)
        minkowski() {
            translate([0, 0, r]) linear_extrude(foot_thickness - 2 * r)
                offset(r = -r) cloud_foot_2d(r);
            sphere(r = r, $fn = 24);
        }
    else
        linear_extrude(foot_thickness) cloud_foot_2d();
}

module cloud_feet() {
    for (sx = [-1, 1], sy = [-1, 1]) {
        x_outer = sx * (body_bottom_length / 2 - foot_inset_from_end);
        y_outer = sy * (body_bottom_width  / 2 - foot_inset_from_side);
        translate([x_outer, y_outer, -foot_height])
            mirror([sx > 0 ? 1 : 0, 0, 0])
            translate([0, sy > 0 ? 0 : foot_thickness, 0])
            rotate([90, 0, 0])
                cloud_foot_3d();
    }
}

// Seal outline in 2D: square frame with the characters fitted inside.
// Mirrored, so it reads correctly when you look at the bottom of the tray.
module seal_2d() {
    inner = seal_size - 2 * seal_frame_width;
    fit   = inner - 2 * seal_margin;
    mirror([1, 0, 0]) {
        difference() {
            rounded_rectangle(seal_size, seal_size, seal_corner_radius);
            rounded_rectangle(inner, inner, max(seal_corner_radius - seal_frame_width, 0));
        }
        intersection() {
            square(fit, center = true);
            rotate(seal_rotation) resize([fit, 0], auto = true)
                text(seal_text, size = 10, font = seal_font, halign = "center", valign = "center");
        }
    }
}

module seal_on_bottom() {
    if (seal_style == "raised")
        translate([seal_offset_x, seal_offset_y, -seal_depth])
            linear_extrude(seal_depth + epsilon) seal_2d();
    else
        translate([seal_offset_x, seal_offset_y, -epsilon])
            linear_extrude(seal_depth + epsilon) seal_2d();
}

module tray() {
    difference() {
        union() {
            difference() {
                tray_outer_solid();
                tray_cavity();
            }
            if (outer_bead_enabled)
                outer_bead(outer_bead_center_z, outer_bead_height, outer_bead_depth);
            if (inner_lip_enabled)
                inner_lip();
            if (fill_line_enabled)
                fill_line_ridge(tray_floor_thickness + fill_line_height,
                                fill_line_ridge_height, fill_line_ridge_depth);
            if (ribs_enabled)
                cell_ribs();
            cloud_feet();
            if (seal_enabled && seal_style == "raised")
                seal_on_bottom();
        }
        if (seal_enabled && seal_style == "pressed")
            seal_on_bottom();
    }
}

// =====================================================================
// Drain plate
// =====================================================================
module drain_plate() {
    slot_length = plate_length - 2 * plate_slot_margin;
    slot_count  = floor((plate_width - 2 * plate_slot_margin) / plate_slot_spacing) + 1;
    slot_span   = (slot_count - 1) * plate_slot_spacing;
    // deck
    translate([0, 0, plate_leg_height])
        difference() {
            linear_extrude(plate_deck_thickness)
                rounded_rectangle(plate_length, plate_width, plate_corner_radius);
            for (k = [0 : slot_count - 1])
                translate([0, -slot_span / 2 + k * plate_slot_spacing, -1])
                    linear_extrude(plate_deck_thickness + 2)
                        hull() for (sx = [-1, 1])
                            translate([sx * (slot_length - plate_slot_width) / 2, 0])
                                circle(d = plate_slot_width);
        }
    // legs
    for (sx = [-1, 1], sy = [-1, 1])
        translate([sx * (plate_length / 2 - plate_leg_inset), sy * (plate_width / 2 - plate_leg_inset), 0])
            cylinder(d = plate_leg_diameter, h = plate_leg_height + epsilon);
}

// =====================================================================
// Preview helpers
// =====================================================================
module pot(at_z) {
    translate([0, 0, at_z]) color("sienna", 0.85)
        difference() {
            cylinder(d1 = pot_base_diameter, d2 = pot_rim_diameter, h = pot_height);
            translate([0, 0, 2]) cylinder(d1 = pot_base_diameter - 3, d2 = pot_rim_diameter - 3, h = pot_height);
        }
}

module water() {
    color("deepskyblue", 0.4) intersection() {
        tray_cavity();
        translate([-200, -100, tray_floor_thickness]) cube([400, 200, fill_line_height]);
    }
}

module print_bed_outline() {
    color("lightgray", 0.3) translate([0, 0, -1])
        linear_extrude(0.5) difference() {
            square(print_bed_size, center = true);
            square(print_bed_size - 2, center = true);
        }
}

function is_plate_cell(i) = len(search(i, plate_cells)) > 0;

// =====================================================================
// Render selection
// =====================================================================
if (part_to_render == "assembly") {
    color("#4a2f24") tray();
    for (i = plate_cells)
        translate([cell_center_x(i), 0, tray_floor_thickness]) color("lightgray") drain_plate();
    if (show_water_in_assembly) water();
    if (show_pots_in_assembly)
        for (i = [0 : cell_count - 1])
            translate([cell_center_x(i), 0, 0])
                pot(tray_floor_thickness + (is_plate_cell(i) ? plate_stand_height : 0));
}
else if (part_to_render == "tray") tray();
else if (part_to_render == "plate") drain_plate();
else if (part_to_render == "tray_print") {
    rotate([0, 0, 45]) translate([0, 0, tray_rim_height]) rotate([180, 0, 0]) tray();
    if (show_print_bed_outline && $preview) print_bed_outline();
}
else if (part_to_render == "plate_print") {
    translate([0, 0, plate_stand_height]) rotate([180, 0, 0]) drain_plate();
    if (show_print_bed_outline && $preview) print_bed_outline();
}
