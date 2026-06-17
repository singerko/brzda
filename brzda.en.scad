// =====================================================================
//  Model: U-shaped screw part + bottom plate with cylinder
//  The two parts connect with a real screw thread.
//  Units: millimeters (1 cm = 10 mm)
//  Library: BOSL2 (threading)
// =====================================================================

include <BOSL2/std.scad>
include <BOSL2/threading.scad>

// ---------------------------------------------------------------------
//  PARAMETERS  (all values are in mm)
// ---------------------------------------------------------------------
body_w       = 30;     // body width
body_d       = 30;     // body depth
body_h       = 15;     // total body height

slot_w       = 18;     // width of the top cutout
slot_depth   = 10;     // depth of the top cutout

screw_d      = 20;     // nominal thread diameter
screw_len    = 15;     // thread length below the body
pitch        = 2.5;    // thread pitch - coarse enough for 3D printing

wall         = 3;      // cylinder wall thickness
cyl_h        = 15;     // height of the cylinder on the plate

plate_t      = 4;      // bottom plate thickness
plate_size   = 40;     // side length of the square bottom plate

clearance    = 0.4;    // clearance between the external and internal thread

gap          = 15;     // gap between parts in preview mode

$fn          = 64;     // smoothness of round surfaces

// ---------------------------------------------------------------------
//  What to render:
//    "both"   = both parts side by side for preview
//    "top"    = only the U-shaped screw part, oriented for printing
//    "bottom" = only the bottom plate with cylinder
// ---------------------------------------------------------------------
part = "both";

// =====================================================================
//  TOP PART - U-shaped screw part
//   - cuboid body_w x body_d x body_h
//   - top cutout with width slot_w and depth slot_depth, through full depth
// =====================================================================
module u_body() {
    difference() {
        // solid body, bottom at z=0
        translate([0, 0, body_h/2])
            cube([body_w, body_d, body_h], center=true);

        // top cutout - centered across the width, through the full depth
        translate([0, 0, body_h - slot_depth/2 + 0.01])
            cube([slot_w, body_d + 2, slot_depth + 0.02], center=true);
    }
}

module top_part() {
    union() {
        u_body();
        // threaded screw protruding downward from the body
        translate([0, 0, -screw_len])
            threaded_rod(
                d        = screw_d,
                l        = screw_len + 0.5,
                pitch    = pitch,
                $fn      = 64,
                anchor   = BOTTOM,
                internal = false,
                bevel1   = true,
                blunt_start = false
            );
    }
}

// =====================================================================
//  BOTTOM PART - plate + cylinder with threaded hole
// =====================================================================
module bottom_part() {
    difference() {
        union() {
            translate([0, 0, plate_t/2])
                cube([plate_size, plate_size, plate_t], center=true);
            translate([0, 0, plate_t])
                cylinder(h = cyl_h, d = screw_d + 2*wall);
        }
        translate([0, 0, plate_t - 0.01])
            threaded_rod(
                d        = screw_d + clearance,
                l        = cyl_h + 0.02,
                pitch    = pitch,
                $fn      = 64,
                internal = true,
                anchor   = BOTTOM,
                bevel2   = true,
                blunt_start = false
            );
    }
}

// =====================================================================
//  OUTPUT
// =====================================================================
if (part == "both") {
    translate([-(plate_size/2 + gap), 0, screw_len])
        top_part();
    translate([(plate_size/2 + gap), 0, 0])
        bottom_part();
}
else if (part == "top") {
    // for printing: screw points upward, cutout side rests on the build plate
    rotate([180, 0, 0])
        translate([0, 0, -body_h])
            top_part();
}
else if (part == "bottom") {
    bottom_part();
}
