// Under-stem GoPro-style mount (replaces the top half of an out-front light bracket)
// ---------------------------------------------------------------------------------
// Bolts to the two threaded holes under the stem with M5 countersunk screws and
// gives GoPro hinge fingers underneath. The existing lower half (the GoPro fingers
// with the CatEye light clip) pins straight on with its original bolt.
//
// Coordinates (as mounted):  +X = forward (away from the steerer),
//                            +Y = sideways, +Z = up. z = 0 is the face against the stem.
// The exported STL is flipped so the stem face is on the print bed and the fingers point up.
//
// Print: PETG, 0.2 mm layers, 4+ walls, 40%+ infill, no supports.

/* [Which half do you need?] */
// Count the fingers on the light-clip piece you are keeping: if it has 2, print "3prong"; if it has 3, print "2prong".
part = "3prong"; // ["3prong", "2prong"]

/* [Stem bolts] */
bolt_spacing   = 18;    // centre-to-centre distance between the two stem holes (along the stem)
bolt_hole_d    = 5.5;   // M5 clearance
cs_head_d      = 10.4;  // M5 countersunk head is 10 mm; a little over so it sits flush
head_channel_d = 11.2;  // clear path below each screw so the screw and hex key can get in from underneath

/* [Plate] */
plate_t      = 5;    // thickness of the plate that sits against the stem
plate_w      = 18;   // width (side to side)
rear_margin  = 7;    // material behind the rear bolt centre
corner_r     = 3;
// Lowers the top face forward of the front bolt, so the plate clears the stem where it curves up. 0 = flat.
front_relief = 1.5;

/* [Hinge position] */
// Hinge pin distance forward of the midpoint between the two bolts.
pivot_forward = 20;
// Hinge pin distance below the underside of the plate.
pivot_drop    = 10;

/* [GoPro fingers] */
finger_t  = 3.0;   // finger thickness
slot_w    = 3.3;   // slot width (a little loose for PETG)
finger_r  = 7.5;   // outer radius of the fingers around the pin
hinge_d   = 5.4;   // M5 pin hole
nut_af    = 8.2;   // M5 nut across flats + clearance (3prong only)
nut_depth = 4.2;
boss_t    = 4.5;   // nut boss thickness outside the outer finger (3prong only)
boss_r    = 6.6;

$fn = 64;
eps = 0.01;

front_bolt_x = bolt_spacing / 2;
rear_bolt_x  = -bolt_spacing / 2;
pivot_z      = -plate_t - pivot_drop;
// Fingers stop just in front of the front screw's access channel
trim_x       = front_bolt_x + head_channel_d / 2 + 0.2;
plate_front  = pivot_forward + finger_r;

assert(pivot_forward - trim_x >= hinge_d / 2 + 2,
       "pivot_forward too small: the hinge would run into the front screw's access channel");

n_fingers = part == "3prong" ? 3 : 2;
stack_w   = n_fingers * finger_t + (n_fingers - 1) * slot_w;

// Y centres of the slots (gaps between fingers)
slot_ys = part == "3prong"
    ? [-(finger_t + slot_w) / 2, (finger_t + slot_w) / 2]
    : [0];

module y_cyl(r, h, y0 = 0) {      // cylinder along Y centred on the pivot
    translate([pivot_forward, y0, pivot_z]) rotate([90, 0, 0]) cylinder(r = r, h = h, center = true);
}

module xz_profile(h) {             // extrude a 2D (x, z) profile along Y
    rotate([90, 0, 0]) linear_extrude(height = h, center = true) children();
}

module plate() {
    translate([0, 0, -plate_t])
    linear_extrude(plate_t)
        offset(r = corner_r) offset(delta = -corner_r)
            translate([rear_bolt_x - rear_margin, -plate_w / 2])
                square([plate_front - (rear_bolt_x - rear_margin), plate_w]);
}

module riser() {
    hull() {
        translate([trim_x, -stack_w / 2, -plate_t - eps])
            cube([plate_front - trim_x, stack_w, eps]);
        intersection() {
            y_cyl(finger_r, stack_w);
            translate([trim_x, -50, -100]) cube([100, 100, 200]);
        }
    }
}

module nut_boss() {
    if (part == "3prong")
        hull() {
            y_cyl(boss_r, boss_t, stack_w / 2 + boss_t / 2);
            // tie the boss up into the riser so it is not just hanging on the outer finger
            translate([pivot_forward - boss_r + 1, stack_w / 2, -plate_t - eps])
                cube([2 * boss_r - 2, boss_t, eps]);
        }
}

module body() {
    union() { plate(); riser(); nut_boss(); }
}

module cuts() {
    // stem bolts: through hole, countersink, and an open channel below for the screw head and key
    for (x = [rear_bolt_x, front_bolt_x]) translate([x, 0, 0]) {
        translate([0, 0, -50]) cylinder(d = bolt_hole_d, h = 100);
        translate([0, 0, -plate_t - eps])
            cylinder(d1 = cs_head_d, d2 = bolt_hole_d, h = (cs_head_d - bolt_hole_d) / 2 + eps);
        translate([0, 0, -plate_t - 100]) cylinder(d = head_channel_d, h = 100);
    }

    // relief on the top face in front of the front bolt (45 deg, prints fine upside down)
    if (front_relief > 0)
        xz_profile(plate_w + 2) polygon([
            [trim_x, 1], [trim_x, 0],
            [trim_x + front_relief, -front_relief],
            [plate_front + 10, -front_relief], [plate_front + 10, 1]
        ]);

    // slots for the mating fingers (with room for them to swing)
    for (y = slot_ys) {
        y_cyl(finger_r + 1, slot_w, y);
        translate([pivot_forward - finger_r - 1, y - slot_w / 2, pivot_z - 50])
            cube([2 * finger_r + 2, slot_w, 50]);
    }

    // hinge pin
    y_cyl(hinge_d / 2, 100);

    // M5 nut trap
    if (part == "3prong")
        translate([pivot_forward, stack_w / 2 + boss_t - nut_depth, pivot_z])
            rotate([-90, 0, 0]) rotate([0, 0, 30])
                cylinder(d = nut_af / cos(30), h = nut_depth + 1, $fn = 6);
}

module mount() { difference() { body(); cuts(); } }

// print orientation: stem face down on the bed
rotate([180, 0, 0]) mount();
