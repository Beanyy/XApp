# Stroller Fold Assist: press-down release

A clamp-on accessibility aid for the **Mamazing Ultra Air** stroller. It
replaces the two-step fold release, which needs pinch strength and
coordination, with **a single downward press of the palm**. It's designed for
someone with weak hands.

It attaches to the outside of the handlebar with two bolted clamps. It doesn't
open the housing, needs no drilling, and changes nothing on the stroller.

## The stroller's controls

| Seen from where the pusher stands | Seen from an angle |
|---|---|
| ![Safety button and paddle, rear view](images/photo_controls_rear.jpg) | ![Safety button and paddle, angled view](images/photo_controls_angle.jpg) |

The fold controls sit in a housing that hangs **under** the middle of the
handlebar:

* **Safety button** (small, square): on the sloping lower-rear face. It faces
  the person pushing, angled about 45° toward the ground, and is pressed **in**,
  which means forward and up.
* **Fold paddle** (wide, grey): along the bottom of the housing. It's pushed
  **straight up**, but only while the safety button is held in.

## How the aid works

![The aid fitted, seen from behind and above](images/assembly_from_behind.png)

| At rest (lock on) | Fully pressed |
|---|---|
| ![Side view at rest](images/side_rest.png) | ![Side view pressed](images/side_pressed.png) |

*Side views with the right-hand side plate hidden. Grey = handlebar and
housing, red = safety button, orange = paddle, yellow = lever, green =
stirrup, purple = lock knob.*

1. **One lever (yellow)** pivots on a rod behind the housing. Pressing the
   **palm pad** down turns it.
2. **Button:** the lever's lower arm carries a spring-loaded plunger. The
   pivot position is calculated so the plunger moves **straight along the
   button's 45° axis**, with no sideways scrub. The button goes in during
   the first ~6 mm of pad travel.
3. **Paddle:** the two front arms lift a **stirrup (green)** whose tray sits
   under the paddle. There's a deliberate ~5 mm gap, so the tray only reaches
   the paddle **after** the button is fully in. The stroller's own interlock
   therefore always sees the button first and then the paddle, as designed.
   The stirrup runs in vertical slots, so it pushes the paddle **straight up**.
4. While the paddle is lifted, the plunger's spring compresses (about 5 mm),
   so the button is held in **without being overloaded**.
5. **Lock:** at rest, a foot on the lock slider sits on a collar on the stop
   rod, so the lever can't move. Leaning on the handlebar or hanging a bag
   strap over the pad can't fold the stroller. To fold:
   **push the purple knob, on the left edge of the pad, toward the centre,
   then press the pad.** She can do both with one hand, or slide the knob
   with her left hand and press with her right palm. An elastic band pulls the lock back on as soon as the lever has
   come back up.
6. **End stop:** the lever stops after the paddle has travelled its full
   distance, so neither control can be pushed past its limit.

| Plunger at rest | Plunger at full press (spring compressed) |
|---|---|
| ![Plunger section, rest](images/plunger_section_rest.png) | ![Plunger section, pressed](images/plunger_section_pressed.png) |

**Estimated force** (with placeholder control forces of 10 N for the button
and 20 N for the paddle): about **0.6 kg** of palm force at the start of the
press, rising to about **2.6 kg** at the end, over **15 mm** of pad travel.
It uses arm or body weight, not grip. A longer `pad_arm` lowers the force.
Once you measure the real control forces (section 3), the model prints the
real estimate.

![Underside: stirrup tray under the paddle](images/underside.png)

> **The dimensions are estimates.** I read every number in
> `fold_assist.scad` off two photos, so the default parts **will not fit
> without measuring**. The model is fully parametric. Enter your measurements
> and it recalculates the pivot, the timing gaps, the spring travel and the
> stops. If something would collide, it stops with a message saying which
> number to change.

---

## 1. Safety rules

1. **Never fold the stroller with a child in it.** Keep fingers out of the
   fold joints.
2. **Leave the lock on.** Don't remove the lock slider or its elastic band.
   The lock is what stops an accidental press from folding the stroller.
3. At rest, there must be a **visible gap of about 0.5 mm** between the
   plunger tip and the button. Nothing should press the button until the pad
   is pressed.
4. **After every unfold:** check the frame has latched (listen for the click,
   then push down hard on the handlebar), and check that the lock knob has
   sprung back out.
5. **Pinch points:** keep fingers on top of the pad, not underneath it, and
   away from the tray under the paddle.
6. **Check all the bolts monthly.** If the clamps slip, stop using the aid
   until they're re-tightened.
7. **Print in PETG or ASA, not PLA.** PLA softens in a hot car.
8. The aid leaves no marks. Remove it before any warranty claim.

---

## 2. Other options

* **Commercial products:** I couldn't find any retail product that does this
  for this stroller, or for button-and-paddle folds in general.
* **Mamazing support:** ask whether they offer accessibility advice or parts,
  such as a softer button spring.
* **Free volunteer builders:** *Makers Making Change* (makersmakingchange.com),
  local makerspaces and *Tikkun Olam Makers* chapters build assistive devices
  for free or at cost. Give them this folder.
* **An occupational therapist** can confirm that a downward palm press is the
  best motion for her, and check the forces.

---

## 3. Measure the stroller

Measure while the stroller is unfolded and locked. Calipers help; a ruler
works.

**Coordinates:** **X** runs along the handlebar (+ = her **left** as she
stands behind it). **Y** is toward her, and **Z** is up. The origin is the
**centre of the handlebar tube** at the middle of the housing. Measure heights
from the top of the bar, then subtract half the bar diameter.

| # | Measurement | Parameter | Placeholder |
|---|---|---|---|
| 1 | Bar diameter where the clamps go: a straight, round section about 50–64 mm each side of the housing centre (the model prints the exact range) | `bar_d` | 28 |
| 2 | Width of the housing's lower box, along the bar | `housing_w` | 64 |
| 3 | Housing rear face and front face (Y) | `housing_rear_y`, `housing_front_y` | 16, −16 |
| 4 | Housing underside (Z), where the paddle comes out | `housing_bottom_z` | −44 |
| 5 | Button centre: its sideways offset (negative = her right), Y and Z on the surface | `button_x`, `button_y`, `button_z` | −10, 10, −32 |
| 6 | Button face tilt (0 = faces straight back, 90 = faces down) | `button_angle` | 45 |
| 7 | How far the button sticks out, and how far it moves before the paddle unlocks | `button_proud`, `button_travel` | 2, 3 |
| 8 | Paddle width, depth, centre Y, and how far it hangs below the housing | `paddle_w`, `paddle_d`, `paddle_y`, `paddle_drop` | 56, 16, 0, 8 |
| 9 | How far the paddle moves up to release | `paddle_travel` | 6 |
| 10 | **Button force:** push the button in by pressing a kitchen scale against it. Read the kg and multiply by 10 to get newtons. | `button_force` | 10 |
| 11 | **Paddle force:** hold the button in, hook a luggage scale under the paddle with a loop of string, and pull up until it releases | `paddle_force` | 20 |
| 12 | Gap between the housing side and anything else (screws, flares) where the stirrup straps pass | `housing_clear` | 1.5 |

Take phone photos with a ruler in the shot, straight from the side (along the
bar) and from behind. That makes checking and adjusting much easier.

---

## 4. Generate the parts

1. Install [OpenSCAD](https://openscad.org/), which is free. Open
   `fold_assist.scad`, then choose **Window → Customizer**.
2. Enter the measurements and press **F5**. Check that:
   * the console shows no `ERROR: Assertion` lines (each one says what to
     change);
   * the **press** slider (Preview section) moved from 0 to 1 shows the button
     going in first, then the paddle going up, with nothing hitting anything;
   * `section = true` lets you inspect the plunger, and `show_plates = false`
     shows the lever;
   * the console's **PALM FORCE** and **PAD moves** values are acceptable.
3. Set `part` to each item in the table below, press **F6**, then
   **File → Export → STL**. From the command line:

```sh
for p in fit_test_clamp clamp_upper hanger_her_left hanger_her_right lever plunger \
         stirrup stop_tube lock_slider tip_cap; do
  openscad -o "$p.stl" -D "part=\"$p\"" fold_assist.scad
done
```

## 5. Print

**Print `fit_test_clamp` first.** It takes about 30 minutes. It must grip the
bar firmly, with its liner fitted, without rotating. If it's loose, lower
`bar_d` by 0.3 mm; if it's tight, raise it.

| Part | Qty | Material | Notes |
|---|---|---|---|
| `clamp_upper` | 1 file (2 caps) | PETG/ASA | Split face down |
| `hanger_her_left`, `hanger_her_right` | 1 each | PETG/ASA | Inner face down. 5 walls. These carry all the load. |
| `lever` | 1 | PETG/ASA | Pad face down, **tree supports**, 5 walls, 50% infill |
| `plunger` | 1 | PETG/ASA | As exported, no supports |
| `stirrup` | 1 | PETG/ASA | Flat, no supports |
| `stop_tube` | 1 | PETG/ASA | Standing up, use a brim |
| `lock_slider` | 1 | PETG/ASA | Flat, no supports |
| `tip_cap` | 1–2 | **TPU** | Soft cap for the plunger tip screw (a rubber cap works too) |

### Hardware

| Item | Qty | Use |
|---|---|---|
| M4 threaded rod, about 125 mm, + 4 nyloc nuts + 4 washers | 2 | Pivot rod and stop rod |
| M4 × 16 bolt + M4 nut | 4 | Clamps (bolt heads on top; nuts slide into the side slots of the lower ears) |
| M4 × 12 bolt + washer | 2 | Stirrup top pins (threaded into the lever arm tips) |
| M4 × 16 bolt | 2 | Stirrup guide pins (threaded into the hanger plates from outside) |
| M4 × 16 bolt | 4 | Elastic pegs (threaded into the hanger plates) |
| Compression spring, OD ≤ 8 mm, about 30 mm long, about 13 N at 25 mm (the console prints exact values) | 1 | Plunger. A hardware-store spring assortment is the easy way to get one. |
| M3 × 16 bolt + nut | 1 | Plunger retaining pin |
| M4 × 12 set screw + M4 nyloc | 1 | Plunger tip (adjustable) |
| Small rubber bands or hair elastics | 3 | Two return bands for the lever, one for the lock |
| 1 mm rubber sheet or silicone self-fusing tape | small | Clamp liner |

## 6. Assemble

1. **Plunger:** drop the spring into the lever's bore. Put the nyloc nut in the
   plunger nose, turn the plunger so its flat faces the M3 hole, push it in,
   and fit the M3 pin and nut. Thread the M4 set screw into the nose and push
   the TPU cap onto it.
2. **Lock slider:** slide it into the channel in the lever's rear block from
   the left end, with the foot hanging down through the slot.
3. **Build the unit off the stroller:** stand the two hanger plates either
   side of the lever. Pass the pivot rod through the plates and the lever
   hub. Slide the stop tube onto the stop rod with **the collar just to her
   RIGHT of centre** and the thin neck further right, then pass that rod
   through the plates. Fit nyloc nuts and washers on both rods and snug them up.
4. **Stirrup:** fit the M4 × 12 top pins through the strap slots into the
   lever's arm tips. Fit the M4 × 16 guide pins from outside each plate into
   the vertical strap slots.
5. **Fit to the stroller:** wrap the liner around the bar. Offer the unit up
   from below and behind so the tray goes under the paddle and the straps sit
   either side of the housing. Put the clamp caps on top, slide the nuts into
   the lower ear slots, and tighten the four bolts evenly.
6. **Elastics:** loop a band from each stirrup top pin down to the lower peg
   on the same side; these return the lever. Loop the third band from the
   lock knob's hook to the upper peg on the plate on the same side, which is
   her left.
7. **Adjust:** with the lock on and the lever at rest, screw the plunger tip
   out until it **almost** touches the button, leaving a gap of about 0.5 mm.

## 7. Test before relying on it (no child in the stroller)

* [ ] Lock on: pressing hard on the pad doesn't move the button or the paddle.
* [ ] Unlocked, press **slowly**: the button goes in first, then the tray
      reaches the paddle, then the stroller releases.
* [ ] Let go: the lever springs back up, and the **lock knob snaps back out on
      its own**.
* [ ] Fold and unfold 10 times. Watch that nothing rubs, catches or bends,
      including during the fold itself.
* [ ] After unfolding, the frame latches with a click and doesn't give when
      you push down hard on the handlebar.
* [ ] Check that it still folds compactly enough. If not, the aid comes off
      by undoing 4 bolts.
* [ ] Re-check the bolts after a week.

## 8. Tuning

| Problem | What to change |
|---|---|
| Press is too heavy | Increase `pad_arm`. Check that the spring isn't stronger than needed (about 1.3× the button force is enough). |
| Button isn't fully in before the paddle starts | Increase the tray gap: increase `rest_gap` slightly, or reduce `button_arm`. Check `button_travel`. |
| Paddle doesn't release at the bottom of the stroke | Increase `paddle_travel` by 1 mm and reprint the lever and stop tube |
| Lever doesn't return or the lock doesn't re-engage | Use stronger return bands. Check that the lever turns freely on its rod. |
| Assertion "Front arms / stirrup hit the handlebar" | Lower `tip_z` |
| Assertion "Pivot hub hits the housing" | Increase `button_arm` or `pusher_standoff` |
| Stirrup rubs the housing | Increase `housing_clear` |

---

## Sources

* Your photos of the controls (in `images/`)
* [Mamazing Ultra Air product page](https://www.mamazing.com/products/ultra-air-compact-stroller-for-travel)
* [manuals.plus listing of the Ultra Air manual](https://manuals.plus/asin/B0CMJ1GKXM) (a third-party summary: press the release button while squeezing the secondary lever, then push the handle down)
* [Mommyhood101 review](https://mommyhood101.com/mamazing-ultra-air-stroller-review)
