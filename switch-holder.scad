// Toggle switch enclosure for a standing desk.
// One piece, open at the top: the underside of the desk is the lid.
// Axes: x = width, y = depth (0 = front face), z = height (top rim touches desk).
// Print as modelled, floor on the bed. All units mm.

/* [MEASURE THESE - currently estimated from photos] */
hole_spacing   = 60;   // desk screw holes, center to center
hole_from_face = 28;   // desk screw holes to the front face of the box
screw_grip     = 6;    // plastic between screw head and desk
screw_d        = 4.8;  // clearance hole for screw shank
screw_head_d   = 9.5;  // recess for screw head + driver
cable_d        = 5.8;  // new cable's outer jacket

/* [Box] */
height   = 28;
depth    = 66;
wall     = 2.5;
floor_t  = 2.5;
panel_t  = 3;          // front wall; must leave thread for the nut
corner_r = 5;
post_d   = 14;         // screw posts

/* [Switch: Adam Tech SW-T2 spec sheet] */
bushing_d   = 6.3;     // 6.0 + print clearance
tab_d       = 2.8;     // 2.4 + print clearance
tab_offset  = 6.4;
tab_depth   = 2.2;     // blind, so it is hidden from the front

/* [View] */
show_parts = false;    // ghost switch, glue and wire nuts
check      = false;    // output only where those parts hit the box

width    = hole_spacing + post_d + 2;
switch_z = floor_t + (height - floor_t) / 2;
tie_h    = height - cable_d - 0.5;
eps = 0.01;
$fn = 64;

module rounded(w, d, h, r) {
    linear_extrude(h) translate([-w/2, 0])
        offset(r) offset(-r) square([w, d]);
}

module holder() {
    difference() {
        union() {
            difference() {
                rounded(width, depth, height, corner_r);
                translate([0, panel_t, floor_t])
                    rounded(width - 2*wall, depth - panel_t - wall, height, corner_r - wall);
            }
            // screw posts, trimmed to the outside shape
            intersection() {
                rounded(width, depth, height, corner_r);
                for (s = [-1, 1]) translate([s*hole_spacing/2, hole_from_face, 0])
                    cylinder(d = post_d, h = height);
            }
            // zip-tie anchor for cable strain relief
            translate([-5, depth - wall - 7, 0]) cube([10, 7 + eps, tie_h]);
        }
        for (s = [-1, 1]) translate([s*hole_spacing/2, hole_from_face, 0]) {
            // 0.2 mm skin bridges the recess when printing; the screw punches through
            translate([0, 0, height - screw_grip + 0.2]) cylinder(d = screw_d, h = screw_grip);
            translate([0, 0, -eps]) cylinder(d = screw_head_d, h = height - screw_grip);
        }
        // switch bushing, and blind pocket for the washer's locking tab
        translate([0, -eps, switch_z]) rotate([-90, 0, 0]) cylinder(d = bushing_d, h = panel_t + 1);
        translate([0, panel_t - tab_depth, switch_z + tab_offset]) rotate([-90, 0, 0])
            cylinder(d = tab_d, h = tab_depth + eps);
        // cable exit: slot in the back rim, closed off by the desk
        hull() for (z = [height - cable_d/2, height + cable_d])
            translate([0, depth - wall - eps, z]) rotate([-90, 0, 0]) cylinder(d = cable_d, h = wall + 1);
        // zip-tie tunnel
        translate([-10, depth - wall - 5.5, tie_h - 4]) cube([20, 4, 2]);
    }
}

module parts() {
    back = panel_t + 2.6;                       // washer + rear nut
    translate([0, back, switch_z]) {
        translate([-3.95, 0, -6.6]) cube([7.9, 9.5, 13.2]);
        translate([-7, 4.5, -9]) cube([14, 33.5, 18]);       // glue + margin
    }
    translate([0, -5.8, switch_z]) rotate([-90, 0, 0]) cylinder(d = 5.9, h = 5.8 + back);
    translate([0, -5.8, switch_z]) rotate([78, 0, 0]) cylinder(d = 3, h = 11);
    // three wire nuts, 11 x 21
    for (p = [[-14.5, 7], [14.5, 7], [-16, 38]])
        translate([p[0], p[1], floor_t + 5.6]) rotate([-90, 0, 0]) cylinder(d = 11, h = 21);
}

if (check) intersection() { holder(); parts(); }
else { color("dimgray") holder(); if (show_parts) color("tomato") parts(); }
