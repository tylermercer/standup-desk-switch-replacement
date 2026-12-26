// Toggle switch enclosure for a standing desk.
// One piece, open at the top: the underside of the desk is the lid.
// Axes: x = width, y = depth (0 = front face), z = height (top rim touches desk).
// Print as modelled, floor on the bed. All units mm.

/* [Desk: measured with calipers 2026-12-25; holes are 2.9 mm] */
hole_spacing   = 52.3; // center to center (49.44 inside edges, 55.2 outside edges)
hole_from_face = 27.9; // hole center to desk edge (26.4 to near edge); box face is flush
slot           = 1.5;  // side-to-side screw slot length, for positioning error

/* [Screws: 18.7 mm under the head, 4.2 mm thread, 7.8 mm head; desktop is 26 mm] */
screw_grip     = 6;    // plastic between screw head and desk; 12.7 mm goes into the desk
screw_d        = 4.8;  // clearance hole for screw thread
screw_head_d   = 9.5;  // recess for screw head

/* [Cable: Winford RJ50 10P10C, listed 6.2 mm; confirm with calipers] */
cable_d        = 6.2;  // new cable's outer jacket
cable_gap      = 0.4;  // print clearance in the exit slot

/* [Box] */
width    = 70;
height   = 28;
depth    = 66;
wall     = 2.5;
floor_t  = 2.5;
panel_t  = 3;          // front wall; must leave thread for the nut
corner_r = 5;
post_d   = 16;         // screw posts

/* [Switch: measured with calipers 2026-12-25 unless noted] */
bushing_d   = 6.3;     // 5.8 measured + print clearance
tab_w       = 2.7;     // 2.3 + print clearance
tab_t       = 1.2;     // 0.8 + print clearance
tab_offset  = 6.7;     // bushing center to tab center: 2.93 + 4.15 - 0.4
// Mounting, back to front: rear nut 1.5, lock washer 1.15, panel, tab washer 0.7,
// front nut 1.5. That uses 7.85 of the 8.6 mm thread.
// The tab washer's 2.6 mm tab goes through the panel; the washer covers the hole.

/* [View] */
show_parts = false;    // ghost switch, glue and wire nuts
check      = false;    // output only where those parts hit the box

switch_z = floor_t + (height - floor_t) / 2;
tie_h    = height - cable_d - 0.5;
eps = 0.01;
$fn = 64;

module rounded(w, d, h, r) {
    linear_extrude(h) translate([-w/2, 0])
        offset(r) offset(-r) square([w, d]);
}

module slotted(d, h) {
    hull() for (s = [-1, 1]) translate([s*slot/2, 0, 0]) cylinder(d = d, h = h);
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
            translate([0, 0, height - screw_grip + 0.2]) slotted(screw_d, screw_grip);
            translate([0, 0, -eps]) slotted(screw_head_d, height - screw_grip);
        }
        // switch bushing, and hole for the front washer's locking tab
        translate([0, -eps, switch_z]) rotate([-90, 0, 0]) cylinder(d = bushing_d, h = panel_t + 1);
        translate([-tab_w/2, -eps, switch_z + tab_offset - tab_t/2]) cube([tab_w, panel_t + 1, tab_t]);
        // cable exit: slot in the back rim, closed off by the desk
        exit_d = cable_d + cable_gap;
        hull() for (z = [height - exit_d/2, height + exit_d])
            translate([0, depth - wall - eps, z]) rotate([-90, 0, 0]) cylinder(d = exit_d, h = wall + 1);
        // zip-tie tunnel
        translate([-10, depth - wall - 5.5, tie_h - 4]) cube([20, 4, 2]);
    }
}

module parts() {
    back = panel_t + 2.65;                      // lock washer + rear nut
    translate([0, back, switch_z]) {
        translate([-3.45, 0, -6.4]) cube([6.9, 9.5, 12.8]);  // depth from spec sheet
        translate([-7, 4.5, -9]) cube([14, 33.5, 18]);       // glue + margin
    }
    translate([0, -5.8, switch_z]) rotate([-90, 0, 0]) cylinder(d = 5.9, h = 5.8 + back);
    translate([0, -5.8, switch_z]) rotate([78, 0, 0]) cylinder(d = 3, h = 11);
    // three wire nuts, 11.2 x 21.5
    for (p = [[-15, 37], [15, 37], [-26.5, 37]])
        translate([p[0], p[1], floor_t + 5.6]) rotate([-90, 0, 0]) cylinder(d = 11.2, h = 21.5);
}

if (check) intersection() { holder(); parts(); }
else { color("dimgray") holder(); if (show_parts) color("tomato") parts(); }
