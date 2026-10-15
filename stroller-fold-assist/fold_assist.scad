// =====================================================================
//  Stroller Fold Assist: press-down release for the Mamazing Ultra Air
// =====================================================================
//  The fold controls hang in a housing UNDER the middle of the handlebar:
//    * a small SAFETY BUTTON on the sloping lower-rear face. It faces the
//      person pushing, angled about 45 degrees toward the ground, and is
//      pressed in (forward and up).
//    * a wide FOLD PADDLE along the bottom of the housing, pushed STRAIGHT UP.
//
//  This aid turns both into one PALM PRESS DOWNWARD on a pad behind the
//  handlebar. It needs no grip or finger coordination.
//    * One LEVER pivots on a rod behind the housing.
//    * Its BUTTON ARM is aimed so its tip moves exactly along the button's
//      axis. A spring-loaded plunger presses the button in first, then
//      compresses so the button is never overloaded.
//    * Its two FRONT ARMS lift a STIRRUP that cradles the paddle from below.
//      A small gap delays the lift until the button is fully in, so the
//      stroller's own interlock always sees "button, then paddle".
//    * A LOCK stops the lever from moving at all (a bag strap, or leaning
//      on the handlebar, can't fold the stroller). To fold, slide the lock
//      knob beside the pad toward the centre, then press. An elastic band
//      re-locks it automatically after the lever comes back up.
//  The aid attaches to the outside of the handlebar with two clamps. It
//  doesn't open the housing, needs no drilling and changes nothing on the
//  stroller.
//
//  EVERY DIMENSION BELOW IS A PLACEHOLDER estimated from photos. Measure
//  the stroller with the worksheet in README.md first.
//
//  Coordinates: X = along the handlebar (+X = her LEFT as she stands behind
//  the stroller), Y = toward the
//  person pushing, Z = up. Origin = handlebar axis at the centre of the
//  fold housing. All dimensions in mm.
// =====================================================================

/* [Output] */
part = "assembly"; // [assembly, clamp_upper, hanger_her_left, hanger_her_right, lever, plunger, stirrup, stop_tube, lock_slider, tip_cap, fit_test_clamp]

/* [Handlebar] */
// Outside diameter of the handlebar where the clamps go (the round part outboard of the housing)
bar_d = 28;
// Thickness of the rubber liner between the clamps and the handlebar
liner_t = 1.0;

/* [Fold housing: the part that hangs under the bar] */
// Width of the lower box of the housing, along the bar
housing_w = 64;
// Front face of the housing (away from her), measured from the bar centre
housing_front_y = -16;
// Rear face of the housing (toward her), measured from the bar centre
housing_rear_y = 16;
// Underside of the housing, where the paddle comes out, measured from the bar centre
housing_bottom_z = -44;

/* [Safety button: on the sloping lower-rear face] */
// Sideways offset of the button centre from the housing centre (+ = her left, - = her right)
button_x = -10;
// Y of the button centre, on the housing surface
button_y = 10;
// Z of the button centre, on the housing surface
button_z = -32;
// Tilt of the button face: 0 = faces straight back at her, 90 = faces straight down
button_angle = 45;
// Button size (for the preview only)
button_size = 14;
// How far the button sticks out of its surround at rest
button_proud = 2;
// How far the button must go in before the paddle unlocks
button_travel = 3;
// Force needed to press the button, in newtons (1 kg = about 10 N)
button_force = 10;

/* [Fold paddle: along the bottom of the housing] */
// Paddle width along the bar
paddle_w = 56;
// Y position of the paddle centre
paddle_y = 0;
// Paddle depth, front to back
paddle_d = 16;
// How far the paddle hangs below the housing at rest
paddle_drop = 8;
// How far the paddle moves up to release the fold
paddle_travel = 6;
// Force needed to push the paddle up, in newtons
paddle_force = 20;

/* [Lever] */
// Distance along the button face from the button up to the pivot (sets the button leverage)
button_arm = 32;
// Distance from the button face to the lever's button arm
pusher_standoff = 14;
// Horizontal distance from the pivot back to the centre of the palm pad (longer = lighter press)
pad_arm = 55;
// Height of the palm pad centre relative to the bar centre
pad_z = 2;
pad_w = 60;
pad_l = 40;
pad_t = 6;
// Height of the stirrup pins; must be low enough that the stirrup clears the bar when lifted
tip_z = -32;
arm_w = 6;
arm_t = 8;
hub_r = 6;
// Gap between the pusher tip and the button at rest
rest_gap = 0.5;

/* [Lock and stops] */
// Distance from the pivot back to the lock and stop block
stop_dist = 30;
// Gap between the housing side and the lever's front arms
housing_clear = 1.5;

/* [Spring plunger] */
// Largest spring outside diameter that fits
spring_od = 8;
bore_depth = 24;
piston_len = 16;
// Spring rate, if known, in N/mm (used only for the force estimate)
spring_rate = 1.0;

/* [Stirrup] */
strap_t = 4;
strap_w = 12;
tray_t = 4;

/* [Frame] */
clamp_w = 14;
clamp_wall = 5;
ear_h = 10;
split_gap = 1.0;
plate_t = 6;

/* [Hardware: M4 / M3] */
m4_clear = 4.5;
m4_tap = 3.4;
m3_clear = 3.3;
nut_af = 7.0;
nut_h = 5.0;
head_d = 7.0;
head_h = 4.0;

/* [Preview] */
// Show the lever pressed: 0 = at rest, 1 = fully pressed (preview only)
press = 0; // [0:0.1:1]
// Show the hanger plates (hide them to see the lever)
show_plates = true;
// Cut the preview through the button arm to see the plunger
section = false;

/* [Hidden] */
$fn = 56;
eps = 0.01;

// ======================================================================= derived
bar_r   = bar_d / 2;
bore_r  = bar_r + liner_t;
ring_r  = bore_r + clamp_wall;
nut_d   = (nut_af + 0.3) / cos(30);
bolt_y  = bore_r + (nut_af + 0.3) / 2 + 1.5;
ear_l   = 12;
hw      = housing_w / 2;

// X layout, from the centre outward: housing | front arm | strap | gap for bolt head | hanger plate + clamp
x_a      = hw + housing_clear + arm_w / 2;            // lever front arms
x_s      = x_a + arm_w / 2 + 0.5 + strap_t / 2;       // stirrup straps
plate_in = x_s + strap_t / 2 + nut_h + 1;             // inner face of the hanger plates
xc       = plate_in + clamp_w / 2;                    // clamp centre

// Button geometry in the Y-Z plane
nrm = [cos(button_angle), -sin(button_angle)];        // outward face normal (toward her, downward)
tng = [sin(button_angle),  cos(button_angle)];        // up along the face
B   = [button_y, button_z];
C   = B + pusher_standoff * nrm;                      // pusher axis point on the lever arm
P   = C + button_arm * tng;                           // PIVOT, placed so the pusher moves along the button axis
T   = [paddle_y, tip_z];                              // stirrup pins, directly above the paddle
A   = [P[0] + pad_arm, pad_z];                        // palm pad centre
S_y = P[0] + stop_dist;                               // lock/stop block, level with the pivot so it moves vertically

a_p        = P[0] - paddle_y;                         // paddle lever arm
paddle_bot = housing_bottom_z - paddle_drop;

// Sequencing: the button is fully in before the tray reaches the paddle
th1        = (rest_gap + button_travel) / button_arm;           // radians
tray_gap   = a_p * th1 + 0.5;
th_tot     = (tray_gap + paddle_travel + 0.5) / a_p;
over_trav  = (th_tot - th1) * button_arm;                       // plunger spring compression
pad_travel = th_tot * pad_arm;
stop_need  = th_tot * stop_dist;                                // drop of the lock block at full press
pad_tilt   = atan((A[1] - P[1]) / pad_arm);

// Plunger and bore (distances measured from the button face along the normal)
along_a  = atan2(-nrm[0], nrm[1]);                    // rotation that maps +Z onto the normal
ly       = [cos(along_a), sin(along_a)];              // plunger's local +Y, in world Y-Z
bore_r2  = spring_od / 2 + 2.2;
blk_r    = bore_r2 + 2.4;
pist_r   = bore_r2 - 0.25;
flat_e   = pist_r - 1.6;                              // flat on the piston for the retaining pin
pin_e    = flat_e + m3_clear / 2;
tip_len  = 3;                                         // set screw + TPU cap beyond the piston nose
d_pf     = button_proud + rest_gap + tip_len;         // piston front face at rest
d_front  = max(d_pf + 1, th_tot * (button_arm + blk_r) + 1.5);   // block front face: clears the housing at full press
blk_len  = bore_depth + 3;
d_pin    = d_front + 5;
p_out    = d_front - d_pf;                            // piston sticks out of the block at rest
spring_hole = 10;
spring_inst = bore_depth - (piston_len - p_out) + spring_hole;

// Lock block, stop tube and lock foot
blk_h    = arm_t + 4;
tube_r   = 5;
neck_r   = m4_clear / 2 + 1.0;
foot_len = 2;
collar_r = max(tube_r + 1, stop_need + 3.2);
S_z      = P[1] - blk_h / 2 - foot_len - 0.4 - collar_r;
S        = [S_y, S_z];
x_lock   = -12;                                        // lock foot X when locked
lock_slide = 14;
x_riser  = pad_w / 2 + 6;

// Stirrup
tray_top = paddle_bot - tray_gap;
lift     = tray_gap + paddle_travel + 0.5;
z_G      = tip_z - 8;                                  // guide pin
peg      = [paddle_y + 14, z_G - 6];                   // elastic peg on the hanger plate
peg2     = [S_y - 4, P[1] + 2];                        // lock elastic peg

// Forces (estimates)
spring_pre = 1.3 * button_force;
spring_end = spring_pre + spring_rate * over_trav;
palm_start = button_force * button_arm / pad_arm;
palm_end   = (spring_end * button_arm + paddle_force * a_p) / pad_arm;

// ======================================================================= checks
function seg_dist(p, a, b) = let(ab = b - a, t = max(0, min(1, ((p - a) * ab) / (ab * ab)))) norm(a + t * ab - p);
z_ch_top = B[1] + (housing_rear_y - B[0]) / tng[0] * tng[1];      // where the slope meets the rear face

assert(norm(P) > bar_r + hub_r + 1, "Pivot is inside the handlebar: increase button_arm");
assert(P[0] - hub_r > housing_rear_y + 1 || P[1] - hub_r > 0,
       "Pivot hub hits the housing rear face: increase button_arm or pusher_standoff");
assert(seg_dist([0, 0], P, T) > bar_r + arm_t / 2 + 1, "Front arms hit the handlebar: lower tip_z");
assert(T[1] + arm_t / 2 + lift < -bar_r - 1, "Stirrup pins would hit the handlebar when lifted: lower tip_z");
assert(T[1] + 5 + lift < -bar_r - 0.5, "Stirrup tops would hit the handlebar when lifted: lower tip_z");
assert(A[0] - pad_l / 2 > bar_r + 4, "Palm pad overlaps the handlebar: increase pad_arm");
assert(P[1] + blk_h / 2 + 2 < pad_z - pad_t / 2 - 4, "Lock block hits the palm pad: lower the pivot or raise pad_z");
assert(x_riser + 6 < plate_in, "Lock knob hits the hanger plate: reduce pad_w");
assert(z_G - lift - 1 - m4_clear / 2 > tray_top + 1, "Stirrup too short for the guide slot: lower paddle or raise tip_z");
assert(pin_e + m3_clear / 2 < blk_r - 0.8, "Retaining pin breaks out of the plunger block");
assert(flat_e > nut_af / 2 + 0.3 && flat_e > spring_od / 2 + 0.2, "Plunger flat cuts into the nut or spring: increase spring_od clearance");
assert(piston_len - p_out > 6, "Plunger sticks out too far to stay guided: increase piston_len and bore_depth");
assert(spring_inst - over_trav > 10, "Not enough room for the spring to compress: increase bore_depth");

echo(str("PIVOT  y=", P[0], "  z=", P[1], "  (behind and below the bar centre)"));
echo(str("SEQUENCE  button in after ", th1 * pad_arm, " mm of pad travel; paddle fully up after ", pad_travel, " mm"));
echo(str("PAD moves ", pad_travel, " mm, tilted ", pad_tilt, " deg back from vertical"));
echo(str("PALM FORCE (estimate)  start ", palm_start, " N,  end ", palm_end, " N   (10 N = about 1 kg)"));
echo(str("SPRING  OD <= ", spring_od, " mm, installed length ", spring_inst, " mm, compresses a further ",
         over_trav, " mm; force at installed length about ", spring_pre, " N"));
echo(str("STIRRUP tray gap ", tray_gap, " mm below the paddle; lifts ", lift, " mm in total"));
echo(str("CLAMPS at x = +/-", xc, " mm (need a straight round bar from ", plate_in, " to ", plate_in + clamp_w, " mm out)"));

// ======================================================================= helpers
module rbox(s, r = 2) {
    rr = min(r, min(s) / 2 - eps);
    hull() for (x = [-1, 1], y = [-1, 1], z = [-1, 1])
        translate([x * (s[0]/2 - rr), y * (s[1]/2 - rr), z * (s[2]/2 - rr)]) sphere(r = rr, $fn = 16);
}
module at_yz(p) translate([0, p[0], p[1]]) children();
module x_cyl(r, h) rotate([0, 90, 0]) cylinder(r = r, h = h, center = true);
module hex(h) rotate([0, 0, 30]) cylinder(d = nut_d, h = h, $fn = 6);
module along_n() rotate([along_a, 0, 0]) children();   // maps +Z onto the button face normal
module yz_hull_x(x0, x1) {        // extrude a 2D (Y,Z) profile from x0 to x1
    translate([x0, 0, 0]) rotate([90, 0, 90]) linear_extrude(x1 - x0) children();
}

// ======================================================================= clamps
module clamp_body() hull() {
    x_cyl(ring_r, clamp_w);
    for (s = [-1, 1]) translate([0, s * bolt_y, 0]) cube([clamp_w, ear_l, 2 * ear_h], center = true);
}
module half_space(upper) translate([-50, -150, upper ? split_gap / 2 : -150 - split_gap / 2]) cube([100, 300, 150]);

// Bolts go in from the top (heads on the upper caps); nuts slide into side slots in the lower ears.
module bolt_holes(upper) for (s = [-1, 1]) translate([0, s * bolt_y, 0]) {
    translate([0, 0, -ear_h - 1]) cylinder(d = m4_clear, h = 2 * ear_h + 2);
    if (upper) translate([0, 0, ear_h - head_h - 0.5]) cylinder(d = head_d + 0.8, h = head_h + 2);
    else translate([0, 0, -2.5 - nut_h - 0.3]) hull() { hex(nut_h + 0.3); translate([0, s * 12, 0]) hex(nut_h + 0.3); }
}

module clamp_upper() difference() {   // centred at x = 0
    intersection() { clamp_body(); half_space(true); }
    x_cyl(bore_r, clamp_w + 2);
    bolt_holes(true);
}
module clamp_lower_ring() difference() {
    intersection() { clamp_body(); half_space(false); }
    x_cyl(bore_r, clamp_w + 2);
    bolt_holes(false);
}

// ======================================================================= hanger plate (her left side, +X)
// The lower clamp half and a side plate in one part. It carries the pivot
// rod, the stop rod, the stirrup guide pin and the elastic pegs.
module hanger_profile() hull() {
    intersection() { circle(r = ring_r); translate([-100, -100]) square([200, 100 - split_gap / 2]); }
    for (s = [-1, 1]) translate([s * bolt_y - ear_l / 2, -ear_h]) square([ear_l, ear_h - split_gap / 2]);
    translate(P) circle(r = 8);
    translate(S) circle(r = 8);
    translate([paddle_y, z_G]) circle(r = 6);
    translate(peg) circle(r = 5);
    translate(peg2) circle(r = 5);
}
module hanger_her_left() difference() {
    union() {
        yz_hull_x(plate_in, plate_in + plate_t) hanger_profile();
        translate([xc, 0, 0]) intersection() { clamp_body(); half_space(false); }
    }
    x_cyl(bore_r, 400);
    translate([xc, 0, 0]) bolt_holes(false);
    at_yz(P) x_cyl(m4_clear / 2, 400);                    // pivot rod
    at_yz(S) x_cyl(m4_clear / 2, 400);                    // stop rod
    at_yz([paddle_y, z_G]) x_cyl(m4_tap / 2, 400);       // stirrup guide pin (M4 bolt, threads into the plate)
    at_yz(peg) x_cyl(m4_tap / 2, 400);                   // return-elastic peg (M4 bolt)
    at_yz(peg2) x_cyl(m4_tap / 2, 400);                  // lock-elastic peg (M4 bolt)
}
module hanger_her_right() mirror([1, 0, 0]) hanger_her_left();

// ======================================================================= lever
lip_y0 = S_y - 4.5;
lip_y1 = S_y + tube_r + 3;
module lever_raw() {
    // Hub on the pivot rod, spanning between the hanger plates (also acts as the spacer)
    at_yz(P) x_cyl(hub_r, 2 * (plate_in - 0.5));
    // Front arms out to the stirrup pins
    for (s = [-1, 1]) translate([s * x_a, 0, 0]) hull() { at_yz(P) x_cyl(arm_t / 2, arm_w); at_yz(T) x_cyl(arm_t / 2, arm_w); }
    // Pad arm and palm pad
    hull() { at_yz(P) x_cyl(hub_r, 14); at_yz([A[0] - pad_l / 2 + 4, A[1]]) cube([14, 8, pad_t], center = true); }
    at_yz(A) rbox([pad_w, pad_l, pad_t], 3);
    // Button arm with the plunger block on its end
    translate([button_x, 0, 0]) hull() {
        at_yz(P) x_cyl(hub_r, 12);
        at_yz(B + d_front * nrm) along_n() cylinder(r = blk_r, h = blk_len);
    }
    // Tail and lock block, level with the pivot
    hull() { at_yz(P) x_cyl(hub_r, 14); at_yz([S_y, P[1]]) cube([14, 8, blk_h], center = true); }
    translate([(-32 + 20) / 2, S_y, P[1]]) rbox([52, 18, blk_h], 1.5);
    // J-hook behind the stop tube. Its lip, pulled up against the tube by the
    // return elastics, sets the rest position.
    translate([10, 0, 0]) {
        z_top = P[1] - blk_h / 2 + 1;
        z_bot = S_z - tube_r - 4;
        translate([-3, lip_y1 - 3, z_bot]) cube([6, 3, z_top - z_bot]);
        translate([-3, lip_y0, z_bot]) cube([6, lip_y1 - lip_y0, 4]);
    }
}

module lever() difference() {
    intersection() {
        lever_raw();
        translate([-200, -200, A[1] + pad_t / 2 - 400]) cube([400, 400, 400]);   // flat pad top for printing
    }
    at_yz(P) x_cyl(m4_clear / 2, 400);
    for (s = [-1, 1]) translate([s * x_a, 0, 0]) at_yz(T) x_cyl(m4_tap / 2, arm_w + 2);
    // Plunger bore and the retaining-pin hole (a chord across the bore, clear of the axis)
    translate([button_x, 0, 0]) {
        at_yz(B + d_front * nrm) along_n() translate([0, 0, -1]) cylinder(r = bore_r2, h = bore_depth + 1);
        at_yz(B + d_pin * nrm + pin_e * ly) x_cyl(m3_clear / 2, 2 * blk_r + 4);
    }
    // Lock slider channel (along X), with a slot underneath for the foot's neck
    at_yz([S_y, P[1]]) translate([-60, -3.3, -3.3]) cube([100, 6.6, 6.6]);
    at_yz([S_y, P[1]]) translate([-60, -2.2, -blk_h]) cube([60 + x_lock + 2, 4.4, blk_h]);
    // Grip ribs on the pad
    for (i = [-2 : 2]) at_yz([A[0] + i * 7, A[1] + pad_t / 2]) x_cyl(1.0, pad_w - 8);
}

// ======================================================================= plunger
// Local coordinates: axis = +Z (away from the button), front face at z = 0.
// The spring pushes it toward the button; an M3 pin across the flat stops it
// at the rest position. An M4 set screw in the nose sets the gap to the button.
module plunger() {
    step_z = (d_pin - d_pf) + m3_clear / 2;
    difference() {
        cylinder(r = pist_r, h = piston_len);
        translate([-pist_r - 1, flat_e, -1]) cube([2 * pist_r + 2, pist_r, step_z + 1]);   // flat ending in a step
        translate([0, 0, piston_len - spring_hole]) cylinder(d = spring_od + 0.5, h = spring_hole + 1);
        translate([0, 0, -1]) cylinder(d = m4_clear, h = piston_len);
        translate([0, 0, 1.5]) cylinder(d = nut_d, h = nut_h + 0.3, $fn = 6);           // nyloc, flats toward the pin
    }
}
module plunger_placed() translate([button_x, 0, 0]) at_yz(B + d_pf * nrm) along_n() plunger();

// ======================================================================= stirrup
module stirrup() {
    top = T[1] + 5;
    difference() {
        union() {
            for (s = [-1, 1]) translate([s * x_s - strap_t / 2, paddle_y - strap_w / 2, tray_top - tray_t])
                cube([strap_t, strap_w, top - (tray_top - tray_t)]);
            translate([-x_s, paddle_y - strap_w / 2, tray_top - tray_t]) cube([2 * x_s, strap_w, tray_t]);
        }
        for (s = [-1, 1]) translate([s * x_s, 0, 0]) {
            // Top pin slot (lets the pin move forward a little as the lever turns)
            hull() for (dy = [-1, 1]) at_yz([paddle_y + dy * 2, T[1]]) x_cyl(m4_clear / 2, strap_t + 2);
            // Guide pin slot (vertical)
            hull() for (dz = [0, -lift - 1]) at_yz([paddle_y, z_G + dz]) x_cyl(m4_clear / 2, strap_t + 2);
        }
    }
}

// ======================================================================= stop tube (on the stop rod)
module stop_tube() difference() {
    union() {
        x_cyl(tube_r, 2 * (plate_in - 0.3));
        translate([x_lock, 0, 0]) x_cyl(collar_r, 12);
    }
    // Thin neck where the unlocked foot goes down
    translate([x_lock - 6 - 16 / 2, 0, 0]) difference() { x_cyl(tube_r + 1, 16); x_cyl(neck_r, 18); }
    x_cyl(m4_clear / 2 - 0.1, 400);
}
module stop_tube_placed() at_yz(S) stop_tube();

// ======================================================================= lock slider
// A bar that slides along X in the lever's lock block. Locked: its foot sits
// just above the collar on the stop tube, so the lever can't move. Pushing the
// riser beside the pad toward the centre moves the foot over the thin neck,
// and the lever is free. An elastic pulls it back to locked.
module lock_slider() {
    bar = 6.0;
    top = A[1] + pad_t / 2 + 4;
    union() {
        translate([x_lock - 5, -bar / 2, -bar / 2]) cube([x_riser - x_lock + 5 + 4, bar, bar]);   // bar
        translate([x_lock - 2, -2, -blk_h / 2 - eps]) cube([4, 4, blk_h / 2 - bar / 2 + 2 * eps]);    // neck
        translate([x_lock - 5, -bar / 2, -blk_h / 2 - foot_len]) cube([10, bar, foot_len]);        // foot
        translate([x_riser - 4, -bar / 2, -bar / 2]) cube([8, bar, top - P[1] + bar / 2]);         // riser
        translate([x_riser + 4, 0, 6]) rotate([0, 90, 0]) cylinder(d = 4, h = 4);                  // elastic hook
    }
}
module lock_slider_placed() at_yz([S_y, P[1]]) lock_slider();

module tip_cap() difference() { cylinder(d = 8, h = 5); translate([0, 0, 1.2]) cylinder(d = 3.6, h = 5); }

// ======================================================================= preview of the stroller
module stroller_dummy(paddle_up = 0) {
    y_ch_bot = B[0] - (B[1] - housing_bottom_z) / tng[1] * tng[0];
    color("silver", 0.5) x_cyl(bar_r, 2 * (xc + clamp_w) + 40);
    color("dimgray", 0.35) yz_hull_x(-hw, hw)
        polygon([[housing_front_y, 0], [housing_rear_y, 0], [housing_rear_y, z_ch_top],
                 [y_ch_bot, housing_bottom_z], [housing_front_y, housing_bottom_z]]);
    color("red", 0.9) translate([button_x, 0, 0]) at_yz(B) along_n()
        translate([0, 0, -1]) linear_extrude(button_proud + 1) offset(r = 2) square(button_size - 4, center = true);
    color("orange", 0.8) translate([-paddle_w / 2, paddle_y - paddle_d / 2, paddle_bot + paddle_up]) cube([paddle_w, paddle_d, paddle_drop + 1]);
}

module hardware_preview() color("gray") {
    at_yz(P) x_cyl(2, 2 * (plate_in + plate_t) + 10);
    at_yz(S) x_cyl(2, 2 * (plate_in + plate_t) + 10);
    for (s = [-1, 1]) {
        translate([s * (x_s + 1), 0, 0]) at_yz(T) x_cyl(2, 12);
        translate([s * (plate_in - 1), 0, 0]) at_yz([paddle_y, z_G]) x_cyl(2, 14);
    }
}

module about_pivot(a) at_yz(P) rotate([a, 0, 0]) at_yz(-P) children();

module assembly() {
    th = -press * th_tot * 180 / PI;                       // pressing turns the lever this many degrees
    plunger_back = max(0, press * th_tot - th1) * button_arm;   // spring compression once the button bottoms
    stirrup_up   = max(0, press * th_tot * a_p - tray_gap);     // tray only moves the paddle after the gap
    stroller_dummy(stirrup_up);
    color("SteelBlue") for (s = [-1, 1]) translate([s * xc, 0, 0]) clamp_upper();
    if (show_plates) color("SteelBlue") { hanger_her_left(); hanger_her_right(); }
    color("Gold") about_pivot(th) lever();
    color("Tomato") about_pivot(th) translate([button_x, 0, 0]) at_yz(B + d_pf * nrm)
        along_n() translate([0, 0, plunger_back]) plunger();
    color("MediumSeaGreen") translate([0, 0, press * th_tot * a_p]) stirrup();
    color("LightSlateGray") stop_tube_placed();
    color("Orchid") about_pivot(th) translate([press > 0 ? -lock_slide : 0, 0, 0]) lock_slider_placed();
    hardware_preview();
}

// ======================================================================= output
if (part == "assembly") {
    if (section) intersection() { assembly(); translate([button_x - 30, -200, -200]) cube([30, 400, 400]); }
    else assembly();
}
else if (part == "clamp_upper")          // print two; split face down
    for (s = [-1, 1]) translate([s * 20, 0, -split_gap / 2]) clamp_upper();
else if (part == "hanger_her_left")         // inner face on the bed
    translate([0, 0, -plate_in]) rotate([0, -90, 0]) hanger_her_left();
else if (part == "hanger_her_right")
    translate([0, 0, -plate_in]) rotate([0, 90, 0]) hanger_her_right();
else if (part == "lever")                // pad face down, use tree supports
    translate([0, 0, A[1] + pad_t / 2]) rotate([180, 0, 0]) lever();
else if (part == "plunger") plunger();
else if (part == "stirrup")              // lying on its back face
    translate([0, 0, strap_w / 2]) rotate([90, 0, 0]) translate([0, -paddle_y, 0]) stirrup();
else if (part == "stop_tube") translate([0, 0, plate_in - 0.3]) rotate([0, 90, 0]) stop_tube();
else if (part == "lock_slider") translate([0, 0, 3]) rotate([90, 0, 0]) lock_slider();
else if (part == "tip_cap") tip_cap();
else if (part == "fit_test_clamp") {     // one clamp: check the fit on the bar before printing the rest
    translate([0, 0, -split_gap / 2]) clamp_upper();
    translate([0, 3 * ring_r, -split_gap / 2]) rotate([180, 0, 0]) clamp_lower_ring();
}
