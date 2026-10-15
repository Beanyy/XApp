// =====================================================================
//  Stroller Fold Assist: a clamp-on aid for two-step fold releases
// =====================================================================
//  Built for strollers like the Mamazing Ultra Air, where folding needs:
//    1. a small SAFETY BUTTON on the handlebar pressed in and held, then
//    2. a larger FOLD PADDLE squeezed while the button is still held.
//
//  The aid clamps onto the handlebar on either side of the fold housing.
//  It doesn't touch the inside of the stroller and needs no drilling.
//    * ROCKER: a lever with a large palm pad. Pressing the pad pushes the
//      safety button through an adjustable screw tip, with about 3x
//      leverage. Two more screws act as over-travel stops.
//    * PADDLE SHOE: a sleeve strapped over the end of the fold paddle. It
//      makes the paddle longer, so it takes less force, and it ends in a
//      wide finger bar.
//  Both controls sit under one hand: palm on the pad, fingers on the bar.
//  A single whole-hand squeeze does both steps. The stroller's own
//  interlock still works, and the two controls still move separately.
//
//  EVERY DIMENSION BELOW IS A PLACEHOLDER. Measure your stroller with the
//  worksheet in README.md before printing anything other than the fit-test
//  clamp.
//
//  Coordinates: X = along the handlebar, Y = toward the person pushing,
//  Z = up. Origin = handlebar axis at the centre of the fold housing.
//  All dimensions in mm.
// =====================================================================

/* [Output] */
// Which part to render. Export each printable part to STL on its own.
part = "assembly"; // [assembly, frame, clamp_lower, rocker, paddle_shoe, tip_cap, fit_test_clamp]

/* [Handlebar] */
// Outside diameter of the handlebar where the clamps go, including the leather wrap
bar_d = 25;
// Thickness of the rubber liner between the clamp and the handlebar
liner_t = 1.0;

/* [Fold housing: the box around the controls] */
// Width of the housing along the handlebar
housing_w = 60;
// Front face of the housing (away from you), measured from the bar centre
housing_front_y = -18;
// Rear face of the housing (toward you), measured from the bar centre
housing_rear_y = 18;
// Top surface of the housing, measured from the bar centre
housing_top_z = 20;
// Bottom of the housing (used only to draw the preview)
housing_bottom_z = -18;

/* [Safety button] */
// Which face of the housing the safety button is on
button_face = "top"; // [top, rear]
// TOP button: Y position of the button centre
button_y = 0;
// REAR button: Z position of the button centre
button_z = 8;
// Button diameter (used for the preview only)
button_d = 8;
// How far the button sticks out from the housing surface at rest
button_proud = 1.5;
// How far the button must move inward to release
button_travel = 3;

/* [Fold paddle] */
// Y position of the paddle hinge
paddle_root_y = -8;
// Z position of the paddle hinge
paddle_root_z = -10;
// Angle of the paddle from straight down, positive = tilted toward you
paddle_angle = 30;
// Length from the hinge to the free end of the paddle
paddle_len = 25;
// Paddle width along the handlebar, at the free end
paddle_w = 28;
// Paddle thickness at the free end
paddle_t = 6;

/* [Rocker lever] */
// Distance from the pivot to the button pusher (shorter = more leverage)
lever_in = 15;
// Distance from the pivot to the centre of the palm pad
lever_out = 50;
// Gap between the rocker body and the housing surface at rest
pusher_gap = 6;
// Height of the palm pad above the lever line
pad_rise = 3;
pad_w = 44;
pad_l = 34;
pad_t = 6;
rocker_w = 14;
rocker_t = 8;
// Sideways offset of the two over-travel stop screws from the pusher
stop_dx = 12;

/* [Paddle shoe] */
// How far the paddle slides into the shoe
shoe_engage = 16;
// How far the shoe extends past the end of the paddle (adds leverage)
paddle_ext = 22;
// Bends the extension toward you so the finger bar sits closer to the palm pad
ext_bend = 40;
// Finger bar width; must stay clear of the clamps
finger_w = 60;
finger_d = 16;
// Clearance per side around the paddle (fill it with adhesive felt)
shoe_fit = 0.5;
shoe_wall = 2.4;
// Width of the hook-and-loop strap or zip ties that hold the shoe on
strap_w = 13;
// Which side the U-channel opens to: 1 = toward you, -1 = away from you
shoe_open_side = 1; // [1, -1]

/* [Frame] */
clamp_w = 16;
clamp_wall = 5;
// Gap between each clamp and the side of the housing
housing_gap = 4;
// Height of the clamp ears above and below the split line
ear_h = 10;
// Gap between the clamp halves before tightening
split_gap = 1.0;
// Distance from the cross-beam to the pivot
lug_len = 14;
lug_t = 5;
lug_clear = 0.6;
boss_r = 7;

/* [Hardware: M4] */
m4_clear = 4.5;
nut_af = 7.0;
// Height of the M4 nyloc nut (a plain nut is 3.2)
nut_h = 5.0;
head_d = 7.0;
head_h = 4.0;

/* [Hidden] */
$fn = 64;
eps = 0.01;

// ---------------------------------------------------------------- derived
bore_r   = bar_d / 2 + liner_t;
ring_r   = bore_r + clamp_wall;
nut_d    = (nut_af + 0.3) / cos(30);           // hex pocket, corner to corner
bolt_y   = bore_r + (nut_af + 0.3) / 2 + 1.5;  // clamp bolt positions
ear_l    = 12;
xc       = housing_w / 2 + housing_gap + clamp_w / 2;   // clamp centre X
beam_d   = 2 * boss_r;
head_w   = 2 * stop_dx + 12;

is_top   = button_face == "top";
pivot    = is_top
         ? [button_y - lever_in, housing_top_z + pusher_gap + rocker_t / 2]
         : [housing_rear_y + pusher_gap + rocker_t / 2, button_z + lever_in];
beam_y   = pivot[0] - lug_len;
beam_z   = pivot[1];
pad_c    = [pivot[0] + lever_out, pivot[1] + pad_rise];   // palm pad centre (Y,Z)
head_c   = is_top ? [button_y, pivot[1]] : [pivot[0], button_z];

paddle_dir  = [sin(paddle_angle), -cos(paddle_angle)];
paddle_free = [paddle_root_y, paddle_root_z] + paddle_len * paddle_dir;
finger_c    = paddle_free + paddle_ext * [sin(paddle_angle + ext_bend), -cos(paddle_angle + ext_bend)];

ratio       = lever_out / lever_in;
theta_max   = asin(min(1, button_travel / lever_in));     // rocker swing at full travel
pad_travel  = lever_out * sin(theta_max);
grip_span   = norm(pad_c + [0, pad_t / 2] - finger_c) - finger_d / 2;

// ------------------------------------------------------- sanity checks
assert(beam_z - beam_d / 2 > housing_top_z + 1 || beam_y + beam_d / 2 < housing_front_y - 1,
       "Cross-beam hits the housing: increase pusher_gap / lever_in, or lug_len");
assert(finger_w / 2 < xc - clamp_w / 2 - 2,
       "Finger bar is wider than the space between the clamps: reduce finger_w");
assert(pusher_gap > button_proud + 1,
       "pusher_gap must be larger than button_proud + 1 so the pusher tip has room");
assert(lever_out > lever_in, "lever_out must be longer than lever_in to give leverage");

// Points on the underside of the rocker, rotated to full travel, must clear the housing
function rot_yz(p, c, a) = c + [ (p[0]-c[0]) * cos(a) - (p[1]-c[1]) * sin(a),
                                 (p[0]-c[0]) * sin(a) + (p[1]-c[1]) * cos(a) ];
underside = is_top
  ? [ for (t = [0 : 0.1 : 1]) [ head_c[0] + 6 + t * (pad_c[0] - pad_l/2 - head_c[0] - 6),
                                head_c[1] - rocker_t/2 + t * (pad_c[1] - pad_t/2 - head_c[1] + rocker_t/2) ],
      [pad_c[0], pad_c[1] - pad_t/2], [pad_c[0] + pad_l/2, pad_c[1] - pad_t/2] ]
  : [ [pad_c[0] - pad_l/2, pad_c[1] - pad_t/2], [pad_c[0] + pad_l/2, pad_c[1] - pad_t/2] ];
clash = [ for (p = underside) let(q = rot_yz(p, pivot, -theta_max))
          if (q[0] > housing_front_y && q[0] < housing_rear_y && q[1] < housing_top_z + 0.5) q ];
assert(len(clash) == 0, "Rocker arm would hit the housing at full travel: increase pad_rise");

echo(str("LEVERAGE  safety button  ", ratio, " : 1  (palm force = button force / ", ratio, ")"));
echo(str("PAD TRAVEL  ", pad_travel, " mm for ", button_travel, " mm of button travel"));
echo(str("PADDLE leverage  ", norm(finger_c - [paddle_root_y, paddle_root_z]) / paddle_len, " : 1"));
echo(str("GRIP SPAN  palm pad to finger bar  ", grip_span, " mm  (smaller is easier; aim for under about 75 mm)"));

// ================================================================ helpers
module rbox(s, r = 2) {           // centred box with rounded edges
    rr = min(r, min(s) / 2 - eps);
    hull() for (x = [-1, 1], y = [-1, 1], z = [-1, 1])
        translate([x * (s[0]/2 - rr), y * (s[1]/2 - rr), z * (s[2]/2 - rr)])
            sphere(r = rr, $fn = 16);
}
module at_yz(p) translate([0, p[0], p[1]]) children();
module x_cyl(r, h) rotate([0, 90, 0]) cylinder(r = r, h = h, center = true);
module hex(h) rotate([0, 0, 30]) cylinder(d = nut_d, h = h, $fn = 6);

// ================================================================ clamps
module clamp_body() hull() {
    x_cyl(ring_r, clamp_w);
    for (s = [-1, 1]) translate([0, s * bolt_y, 0]) cube([clamp_w, ear_l, 2 * ear_h], center = true);
}
module half_space(upper) translate([-50, -100, upper ? split_gap / 2 : -100 - split_gap / 2]) cube([100, 200, 100]);

module bolt_holes(upper) for (s = [-1, 1]) translate([0, s * bolt_y, 0]) {
    translate([0, 0, -ear_h - 1]) cylinder(d = m4_clear, h = 2 * ear_h + 2);
    if (upper)          // nut slot, open toward the outside of the ear
        translate([0, 0, 2.5]) hull() { hex(nut_h + 0.3); translate([0, s * 12, 0]) hex(nut_h + 0.3); }
    else                // counterbore for the bolt head, from below
        translate([0, 0, -ear_h - 1]) cylinder(d = head_d + 0.8, h = head_h + 1.5);
}

module clamp_lower() difference() {
    intersection() { clamp_body(); half_space(false); }
    x_cyl(bore_r, clamp_w + 2);
    bolt_holes(false);
}

// ================================================================ frame
// Upper clamp halves, arms, cross-beam and pivot lugs, printed as one part.
module frame() difference() {
    union() {
        for (s = [-1, 1]) translate([s * xc, 0, 0]) {
            intersection() { clamp_body(); half_space(true); }
            hull() {                                         // arm up to the beam
                translate([0, 0, ring_r - 4]) cube([clamp_w, 14, 8], center = true);
                at_yz([beam_y, beam_z]) cube([clamp_w, beam_d, beam_d], center = true);
            }
        }
        at_yz([beam_y, beam_z]) cube([2 * xc + clamp_w, beam_d, beam_d], center = true);
        for (s = [-1, 1]) translate([s * (rocker_w / 2 + lug_clear + lug_t / 2), 0, 0]) hull() {
            at_yz([beam_y, beam_z]) cube([lug_t, beam_d, beam_d], center = true);
            at_yz(pivot) x_cyl(boss_r, lug_t);
        }
    }
    x_cyl(bore_r, 2 * xc + clamp_w + 2);                     // handlebar
    at_yz(pivot) x_cyl(m4_clear / 2, 2 * xc);                // pivot bolt
    for (s = [-1, 1]) translate([s * xc, 0, 0]) bolt_holes(true);
}

// ================================================================ rocker
module adj_screw_holes() {          // pusher + two stops, nyloc nut pockets on the back
    for (x = [-stop_dx, 0, stop_dx]) translate([x, 0, 0]) {
        translate([0, 0, -30]) cylinder(d = m4_clear, h = 60);
        translate([0, 0, rocker_t / 2 - nut_h - 0.3]) hex(nut_h + 5);
    }
}

module rocker() difference() {
    // Trimmed flush with the palm pad top so the part prints flat, pad down
    intersection() { union() {
        at_yz(pivot) x_cyl(boss_r, rocker_w);
        if (is_top) {
            hull() { at_yz(pivot) cube([rocker_w, 1, rocker_t], center = true);
                     at_yz(head_c) cube([rocker_w, 1, rocker_t], center = true); }
            at_yz(head_c) rbox([head_w, 12, rocker_t]);
            hull() { at_yz(head_c) cube([rocker_w, 12, rocker_t], center = true);
                     at_yz([pad_c[0] - pad_l / 2 + 4, pad_c[1]]) cube([rocker_w, 8, pad_t], center = true); }
        } else {
            hull() { at_yz(pivot) cube([rocker_w, rocker_t, 1], center = true);
                     at_yz(head_c) cube([rocker_w, rocker_t, 1], center = true); }
            at_yz(head_c) rbox([head_w, rocker_t, 12]);
            hull() { at_yz(pivot) cube([rocker_w, 1, rocker_t], center = true);
                     at_yz([pad_c[0] - pad_l / 2 + 4, pad_c[1]]) cube([rocker_w, 8, pad_t], center = true); }
        }
        at_yz(pad_c) rbox([pad_w, pad_l, pad_t], 3);
    }
    translate([-100, -200, pad_c[1] + pad_t / 2 - 400]) cube([200, 400, 400]); }
    at_yz(pivot) x_cyl(m4_clear / 2, rocker_w + 2);
    // Top button: screws point down. Rear button: screws point forward, into the rear face.
    at_yz(head_c) rotate([is_top ? 0 : -90, 0, 0]) adj_screw_holes();
    // Shallow grip ribs on the palm pad
    for (i = [-2 : 2]) at_yz([pad_c[0] + i * 6, pad_c[1] + pad_t / 2])
        x_cyl(1.0, pad_w - 8);
}

// ================================================================ paddle shoe
// Modelled in local coordinates. The paddle points down -Z and its free
// end sits on the pocket floor at z = 0. The extension bends toward local
// +Y (toward you) by ext_bend and ends in a wide finger bar.
shoe_fb = paddle_ext * [sin(ext_bend), -cos(ext_bend)];       // finger bar centre (local Y,Z)
shoe_flat_z = shoe_fb[1] - finger_d / 2 + 2;                  // flat print base under the bar

module paddle_shoe() {
    iw = paddle_w + 2 * shoe_fit;  it = paddle_t + 2 * shoe_fit;
    ow = iw + 2 * shoe_wall;       ot = it + 2 * shoe_wall;
    side = shoe_open_side;
    zm = shoe_engage / 2;
    difference() {
        intersection() {
            union() {
                translate([0, 0, (shoe_engage - 4) / 2]) rbox([ow, ot, shoe_engage + 4], 1.2);  // sleeve, 4 mm floor
                hull() {                                                                   // extension + finger bar
                    translate([0, 0, -3]) rbox([ow, ot, 2], 0.8);
                    for (x = [-1, 1]) translate([x * (finger_w - finger_d) / 2, shoe_fb[0], shoe_fb[1]]) sphere(d = finger_d);
                }
            }
            translate([-100, -100, shoe_flat_z]) cube(200);
        }
        // U-pocket, open on one side so it slips over the paddle
        translate([-iw / 2, side > 0 ? -it / 2 : -ot / 2 - 1, 0]) cube([iw, it / 2 + ot / 2 + 1, shoe_engage + 1]);
        // Recessed groove that keeps the strap from sliding off
        translate([0, 0, zm]) difference() {
            cube([ow + 4, ot + 4, strap_w + 1], center = true);
            cube([ow - 2, ot - 2, strap_w + 2], center = true);
        }
        // Lanyard hole so a loop or strap can be pulled instead of gripping
        translate([0, shoe_fb[0] / 2, (shoe_fb[1] - 4) / 2]) rotate([90 - ext_bend, 0, 0])
            cylinder(d = 5, h = 40, center = true);
    }
}
module paddle_shoe_placed() at_yz(paddle_free) rotate([paddle_angle, 0, 0]) paddle_shoe();

// ================================================================ small bits
module tip_cap() difference() {        // print in TPU; push onto the M4 screw tips
    cylinder(d = 8, h = 5);
    translate([0, 0, 1.2]) cylinder(d = 3.6, h = 5);
}

// ================================================================ preview
module stroller_dummy() {
    color("silver", 0.5) x_cyl(bar_d / 2, 2 * xc + clamp_w + 60);
    color("dimgray", 0.35) translate([-housing_w / 2, housing_front_y, housing_bottom_z])
        cube([housing_w, housing_rear_y - housing_front_y, housing_top_z - housing_bottom_z]);
    color("red", 0.8)
        if (is_top) at_yz([button_y, housing_top_z]) cylinder(d = button_d, h = button_proud);
        else at_yz([housing_rear_y, button_z]) rotate([-90, 0, 0]) cylinder(d = button_d, h = button_proud);
    color("orange", 0.7) hull() {
        at_yz([paddle_root_y, paddle_root_z]) cube([paddle_w, 1, 1], center = true);
        at_yz(paddle_free) rotate([paddle_angle, 0, 0]) cube([paddle_w, paddle_t, 1], center = true);
    }
}

module screws_preview() color("gray") {
    at_yz(pivot) x_cyl(2, rocker_w + 2 * lug_t + 6);
    at_yz(head_c) rotate([is_top ? 0 : -90, 0, 0])
        for (x = [-stop_dx, 0, stop_dx])
            translate([x, 0, -(pusher_gap - (x == 0 ? button_proud : button_travel + 0.5)) - rocker_t / 2])
                cylinder(d = 4, h = rocker_t + pusher_gap);
}

module assembly() {
    stroller_dummy();
    color("SteelBlue") frame();
    color("SteelBlue") for (s = [-1, 1]) translate([s * xc, 0, 0]) clamp_lower();
    color("Gold") rocker();
    color("MediumSeaGreen") paddle_shoe_placed();
    screws_preview();
}

// ================================================================ output
if (part == "assembly") assembly();
else if (part == "frame")          // flat beam and lug tops on the bed
    translate([0, 0, beam_z + beam_d / 2]) rotate([0, 180, 0]) frame();
else if (part == "clamp_lower") {  // print two; split face on the bed
    for (s = [-1, 1]) translate([s * (clamp_w + 6) / 2 * 2, 0, -split_gap / 2]) rotate([180, 0, 0]) clamp_lower();
}
else if (part == "rocker")         // palm pad face down, use supports
    translate([0, 0, pad_c[1] + pad_t / 2]) rotate([180, 0, 0]) rocker();
else if (part == "paddle_shoe")    // standing on the flat under the finger bar, pocket opening up
    translate([0, 0, -shoe_flat_z]) paddle_shoe();
else if (part == "tip_cap")
    for (i = [0 : 3]) translate([i * 11, 0, 0]) tip_cap();
else if (part == "fit_test_clamp") {   // one clamp ring only: check the fit on the handlebar first
    translate([0, 0, -split_gap / 2])
        difference() { intersection() { clamp_body(); half_space(true); } x_cyl(bore_r, clamp_w + 2); bolt_holes(true); }
    translate([0, 3 * ring_r, -split_gap / 2]) rotate([180, 0, 0]) clamp_lower();
}
