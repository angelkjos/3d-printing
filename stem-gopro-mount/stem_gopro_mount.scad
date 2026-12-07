// Under-stem GoPro mount, 2 fingers
// ---------------------------------
// Bolts to the two threaded holes under the stem (M5 bolts with washers) and gives
// 2-finger GoPro hinge fingers underneath. The existing 3-finger light clip pins on
// with its original bolt.
//
// Coordinates (as mounted):  +X = forward (away from the steerer),
//                            +Y = sideways, +Z = up. z = 0 is the face against the stem.
// The exported STL is flipped so the stem face is on the print bed and the fingers point up.
//
// Print: PETG, 0.2 mm layers, 4+ walls, 40%+ infill, no supports.

/* [Stem bolts] */
bolt_spacing = 18;    // centre-to-centre distance between the two stem holes (along the stem)
bolt_hole_d  = 5.5;   // M5 clearance
washer_d     = 12;    // washer outer diameter; the flat seat and access channel are sized from this

/* [Plate] */
plate_t     = 5;     // thickness of the plate that sits against the stem
plate_w     = 15;    // width (side to side); needs to be at least the washer diameter + ~3 mm
rear_margin = 7.5;     // plate behind the rear bolt centre
edge_r      = 1.2;   // rounding on all outside edges
riser_flare = 3;     // how far the riser flares out past the fingers where it meets the plate

/* [Hinge position] */
// Hinge pin distance forward of the midpoint between the two bolts.
pivot_forward = 21;
// Hinge pin distance below the underside of the plate.
pivot_drop    = 10;

/* [GoPro fingers] */
finger_t = 3.0;   // finger thickness
slot_w   = 3.3;   // centre slot (takes the middle finger of the light clip)
finger_r = 7.5;   // outer radius of the fingers around the pin
swing_r  = 8.8;   // clearance radius for the light clip's fingers as it tilts
hinge_d  = 5.4;   // M5 pin hole

$fn = 96;
eps = 0.01;

front_bolt_x = bolt_spacing / 2;
rear_bolt_x  = -bolt_spacing / 2;
pivot_x      = pivot_forward;
pivot_z      = -plate_t - pivot_drop;
stack_w      = 2 * finger_t + slot_w;
channel_d    = washer_d + 1;
rear_c_x     = rear_bolt_x - rear_margin + plate_w / 2;   // centre of the rear rounding

assert(pivot_x - (front_bolt_x + channel_d / 2) >= hinge_d / 2 + 2,
       "pivot_forward too small: the hinge would run into the front bolt's washer channel");

// ---------- helpers ----------

module at_pivot() { translate([pivot_x, 0, pivot_z]) rotate([90, 0, 0]) children(); }

// Plan outline of the plate: wide and round at the bolts, tapering to the finger radius at the front.
module plate_outline(inset = 0) {
    hull() {
        translate([rear_c_x, 0]) circle(r = plate_w / 2 - inset);
        translate([front_bolt_x, 0]) circle(r = plate_w / 2 - inset);
        translate([pivot_x, 0]) circle(r = finger_r - inset);
    }
}

// ---------- solid body (convex cores, rounded with a sphere) ----------

module plate_core() {
    translate([0, 0, -plate_t + edge_r])
        linear_extrude(plate_t - 2 * edge_r) plate_outline(edge_r);
}

// Body that flows from the underside of the plate down into the finger stack.
module riser_core() {
    hull() {
        translate([0, 0, -plate_t + edge_r])
            linear_extrude(eps)
                intersection() {
                    plate_outline(edge_r + 1.5);
                    // starts just in front of the front bolt's channel, a bit wider than the fingers
                    translate([front_bolt_x + channel_d / 2 + 0.5, -(stack_w / 2 + riser_flare)])
                        square([100, stack_w + 2 * riser_flare]);
                }
        at_pivot() cylinder(r = finger_r - edge_r, h = stack_w + 2 - 2 * edge_r, center = true);
    }
}

module body() {
    minkowski() { plate_core(); sphere(r = edge_r, $fn = 24); }
    minkowski() { riser_core(); sphere(r = edge_r, $fn = 24); }
}

// ---------- cuts ----------

module cuts() {
    for (x = [rear_bolt_x, front_bolt_x]) translate([x, 0, 0]) {
        // bolt hole
        translate([0, 0, -50]) cylinder(d = bolt_hole_d, h = 100);
        // open channel below for the bolt head + washer and the hex key; leaves a flat washer seat
        translate([0, 0, -plate_t - 100]) cylinder(d = channel_d, h = 100);
        // small chamfer where the channel meets the seat
        translate([0, 0, -plate_t - 0.6]) cylinder(d1 = channel_d + 1.2, d2 = channel_d, h = 0.6 + eps);
    }

    // flat outer faces on the fingers, clear for the light clip's outer fingers to swing
    for (s = [-1, 1]) {
        translate([0, s * (stack_w / 2 + 25), 0])
            at_pivot() cylinder(r = swing_r, h = 50, center = true);
        translate([pivot_x - swing_r, s > 0 ? stack_w / 2 : -stack_w / 2 - 50, pivot_z - 50])
            cube([2 * swing_r, 50, 50]);
    }

    // centre slot for the light clip's middle finger
    at_pivot() cylinder(r = swing_r, h = slot_w, center = true);
    translate([pivot_x - swing_r, -slot_w / 2, pivot_z - 50]) cube([2 * swing_r, slot_w, 50]);

    // hinge pin hole, with a small chamfer on each outer face
    at_pivot() cylinder(d = hinge_d, h = 50, center = true);
    for (s = [-1, 1])
        translate([pivot_x, s * (stack_w / 2 + eps), pivot_z])
            rotate([s > 0 ? -90 : 90, 0, 0])
                translate([0, 0, -0.6]) cylinder(d1 = hinge_d, d2 = hinge_d + 1.2, h = 0.6 + eps);
}

module mount() { difference() { body(); cuts(); } }

// print orientation: stem face down on the bed
rotate([180, 0, 0]) mount();
