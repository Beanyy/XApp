# Stroller Fold Assist

A clamp-on accessibility aid for the **Mamazing Ultra Air** and similar
lightweight strollers. These strollers fold only when you press and hold a
small **safety button** and then, while still holding it, press a larger
**fold paddle**.

The aid is for someone with weak hands who finds either of these hard:

* **Force:** pushing a small button hard enough.
* **Coordination:** holding one control while working a second one.

It fits on the outside of the handlebar with two bolted clamps. It doesn't
require opening the housing, drilling, gluing, or modifying any part of the
stroller. Undo four bolts and a strap, and the stroller is back to how it came.

![Assembly on a stand-in handlebar, seen from above and behind](images/assembly_top_view.png)

| Part | Colour | What it does |
|---|---|---|
| Frame + lower clamps | blue | Clamps to the handlebar on both sides of the fold housing and holds the lever pivot. |
| Rocker lever | yellow | A large palm pad on a lever. Pressing the pad pushes the safety button through an adjustable screw tip, with about 3× leverage. |
| Paddle shoe | green | A sleeve strapped over the end of the fold paddle. It makes the paddle longer, so it needs less force, and ends in a wide finger bar. |

**How it's used.** The palm rests on the yellow pad and the fingers curl
around the green bar under the handlebar. One whole-hand squeeze presses the
safety button through the lever and pulls the paddle through the shoe. The
small two-part finger movement becomes one large, slow squeeze.

The safety interlock stays in place. The two controls still move separately,
and the stroller's own interlock still stops the paddle until the button is
in. Nothing holds the button down at rest.

> **Note on the dimensions.** I couldn't find published dimensions or close-up
> photos of the Ultra Air's fold controls. Every number in `fold_assist.scad`
> is a placeholder. The grey box and red and orange shapes in the pictures are
> stand-ins for the real handlebar, button and paddle. The design is fully
> parametric: you measure your stroller (about 15 minutes), enter the numbers,
> and the model rebuilds to fit. It also checks itself and stops with a clear
> message if a dimension would make the parts collide.

---

## 1. Safety rules (read these first)

1. **Never fold the stroller with a child in it**, and keep children's fingers
   clear of the fold joints. The aid makes folding easier, so take extra care.
2. **Don't defeat the safety button.** Don't tape, zip-tie or wedge the button
   down, and don't adjust the pusher so it rests on the button. At rest there
   must be a visible gap of about 0.5 mm between the pusher tip and the button
   (see step 7).
3. **After every unfold, check the frame has locked.** Listen for the click and
   push down firmly on the handlebar before putting a child in.
4. **Don't hang bags or anything else on the palm pad or the finger bar.**
5. **Check the clamp bolts every few weeks.** If a clamp ever slips or rotates,
   stop using the aid until it's re-tightened.
6. **Print in PETG or ASA, not PLA.** PLA softens and creeps in a hot car boot.
7. Fitting accessories may affect the warranty. The aid leaves no marks, so you
   can take it off before a warranty claim.

---

## 2. Options to consider before printing

**Commercial products.** I found no commercial fold-assist accessory for this
stroller, or for button-and-paddle stroller folds in general. Searches of
retailers, reviews, the user manual, and the Printables and Thingiverse model
sites turned up nothing. Commercial "adaptive strollers" exist, but they're
entire special-needs strollers for the child, not aids for a parent with
limited hand function. So the realistic paths are:

* **Ask Mamazing support.** Describe the disability and ask whether they offer
  an alternative handlebar, a lower-force safety button spring, or official
  advice on accessories. It costs nothing and may get you replacement parts.
* **Free volunteer builders.** *Makers Making Change* (makersmakingchange.com)
  matches people with disabilities to volunteers who build assistive devices,
  often for the cost of materials. Local makerspaces, university engineering
  clubs and *Tikkun Olam Makers* chapters do similar work. Bring them this
  folder.
* **An occupational therapist (OT)** can watch your wife fold the stroller and
  advise. For example, they can tell whether a palm press or a finger squeeze
  suits her hands better, and that answer decides which way to set up this
  design.
* **If you ever replace the stroller,** test the fold in a shop before buying.
  Look for one large control instead of two small ones, a release you work by
  pressing with the palm or pulling a strap, and a low release force.

Don't use these quick fixes: taping the safety button down, or jamming
something into the housing. Both remove the protection against the stroller
folding with a child inside.

---

## 3. How the design works

![Side view: frame (blue), rocker (yellow), paddle shoe (green)](images/assembly_side.png)

* **Safety button, top-facing layout (default).** The rocker pivots ahead of
  the button. The pusher screw sits close to the pivot (`lever_in`, 15 mm) and
  the palm pad sits far from it (`lever_out`, 50 mm). This gives **3.3 : 1
  leverage**: if the button needs 30 N (about 3 kg of force), the palm needs
  only about 9 N. In exchange, the pad travels about 10 mm while the button
  moves 3 mm, which is an easy, large movement.
* **Safety button, rear-facing layout.** If the button faces you and you press
  it horizontally, set `button_face = "rear"`. The rocker becomes an L-shaped
  bell crank: pressing down on the pad pushes the screw tip forward into the
  button.

  ![Rear-facing button variant](images/rear_button_variant_side.png)
* **Over-travel stops.** Two more screws beside the pusher land on the housing
  when the button reaches the end of its travel. Extra force goes into the
  housing shell instead of overloading the small button.
* **Fold paddle.** The shoe adds `paddle_ext` (22 mm) to the paddle's length,
  so the paddle needs about 1.8× less force. The extension also bends toward
  the user (`ext_bend`), which brings the finger bar closer to the palm pad and
  makes the squeeze shorter.
* **Lanyard hole.** The finger bar has a 5 mm hole. If gripping is too hard,
  tie a soft loop through it so she can pull the paddle with her wrist or
  forearm instead.

![Underside: paddle shoe and finger bar](images/assembly_underside.png)

When you render the model, OpenSCAD's console shows the leverage, pad travel
and **grip span** for your numbers. Grip span is the distance between the palm
pad and the finger bar. Smaller is easier for weak hands; under about 75 mm is
a good target.

---

## 4. Step 1: Measure the stroller

Use calipers if you can (about $15). A ruler works for most values.

**Coordinate system:** X runs along the handlebar, Y points toward the person
pushing, and Z points up. The origin is the **centre of the handlebar tube**,
in the middle of the fold housing. Heights are easiest to measure from the top
of the tube, then add half the tube diameter.

| # | What to measure | Parameter | Placeholder |
|---|---|---|---|
| 1 | Handlebar diameter, including the leather, on a straight round section next to the housing on each side. No calipers? Wrap a paper strip around it, mark the overlap, and divide the length by 3.14. | `bar_d` | 25 |
| 2 | Width of the fold housing along the bar | `housing_w` | 60 |
| 3 | Straight round bar beside the housing, each side (needs at least `clamp_w` + `housing_gap` = 20 mm) | (check only) | — |
| 4 | Housing front face and rear face, measured from the bar centre (front is negative) | `housing_front_y`, `housing_rear_y` | −18, 18 |
| 5 | Height of the housing top above the bar centre | `housing_top_z` | 20 |
| 6 | Which face the safety button is on: top or rear (toward you) | `button_face` | top |
| 7 | Button centre: its Y position for a top button, or its Z position for a rear button | `button_y` / `button_z` | 0 / 8 |
| 8 | How far the button sticks out at rest | `button_proud` | 1.5 |
| 9 | How far the button moves in before the paddle unlocks | `button_travel` | 3 |
| 10 | Paddle hinge position (Y, Z). If you can't see it, estimate where the paddle pivots. | `paddle_root_y`, `paddle_root_z` | −8, −10 |
| 11 | Paddle angle from straight down, positive = tilted toward you | `paddle_angle` | 30 |
| 12 | Paddle length from hinge to tip, plus its width and thickness at the tip | `paddle_len`, `paddle_w`, `paddle_t` | 25, 28, 6 |
| 13 | Is the housing surface flat about 12 mm each side of the button? (That's where the stop screws land.) If not, change `stop_dx`. | `stop_dx` | 12 |

**Take phone photos** from the side (looking along the bar), from above and
from below, with a ruler in the shot. They help a lot if you need to come back
and adjust a dimension, or if you hand the project to a volunteer builder.

**Button on the side of the housing** (pressed along the bar): this layout
isn't modelled yet. The rocker's pivot would need to turn 90°. Send photos and
it can be added.

---

## 5. Step 2: Generate the parts

1. Install the free program [OpenSCAD](https://openscad.org/).
2. Open `fold_assist.scad`, then choose **Window → Customizer**. Enter your
   measurements, which are grouped the same way as the table above.
3. Press **F5**. The default `part = "assembly"` shows everything fitted on a
   stand-in of your stroller. Check that:
   * the console shows no red `ERROR: Assertion` lines (each one says what to
     change);
   * the yellow screw tip lines up with the red button;
   * the green shoe sits on the end of the orange paddle;
   * the console's **GRIP SPAN** is comfortable for her hand.
4. For each printable part, set `part` and press **F6**, then **File → Export → STL**:
   `fit_test_clamp`, `frame`, `clamp_lower`, `rocker`, `paddle_shoe`, `tip_cap`.

From the command line, the same export is:

```sh
for p in fit_test_clamp frame clamp_lower rocker paddle_shoe tip_cap; do
  openscad -o "$p.stl" -D "part=\"$p\"" fold_assist.scad
done
```

You can also save your measurements as a preset in the Customizer and pass
them with `-p presets.json -P <name>`.

---

## 6. Step 3: Print

**Print `fit_test_clamp` first.** It takes about 30 minutes. Bolt it onto the
handlebar with the liner in place and check that it grips firmly without
rotating, and that the halves don't touch when tight. If it's loose, lower
`bar_d` by 0.3 mm; if it's tight, raise it.

| Part | Qty | Material | Orientation (already set in the file) | Supports |
|---|---|---|---|---|
| `frame` | 1 | PETG or ASA | Beam and lug tops on the bed | Yes, under the clamp arms (tree supports work well) |
| `clamp_lower` | 2 (both in one file) | PETG or ASA | Split face on the bed | No |
| `rocker` | 1 | PETG or ASA | Palm pad face down | Yes, under the arm and head |
| `paddle_shoe` | 1 | PETG or ASA | Standing on the flat under the finger bar, pocket up | No |
| `tip_cap` | 4 (one spare) | **TPU** (or use rubber caps instead) | As exported | No |

Settings: 0.2 mm layers, at least 4 walls (perimeters), 40% gyroid infill,
and 5 top and bottom layers. Strength comes from the walls.

### Hardware (all M4, from any hardware store)

| Item | Qty | Use |
|---|---|---|
| M4 × 16 socket-head bolt | 4 | Clamp bolts, inserted from below |
| M4 nyloc nut | 4 | Clamp nuts (slide into the side slots of the frame ears) |
| M4 × 40 bolt + nyloc nut + 2 washers | 1 | Rocker pivot |
| M4 × 16–20 set screw (grub screw) | 3 | Button pusher + 2 over-travel stops |
| M4 nyloc nut | 3 | Captured in the rocker; the nylon insert stops the screws from creeping |
| 1 mm rubber sheet, silicone self-fusing tape, or a bike inner-tube strip | about 10 × 2 cm | Liner under the clamps: protects the leather and stops rotation |
| 12 mm hook-and-loop "one-wrap" strap, or 2 zip ties | 1 | Holds the paddle shoe on |
| Self-adhesive felt or thin foam | small piece | Lines the paddle shoe pocket for a snug, scratch-free fit |

---

## 7. Assembly and adjustment

1. **Liner:** wrap the liner around the handlebar where each clamp will sit.
2. **Nuts:** press a nyloc nut into each of the 4 slots on the frame ears
   (from the side), and one into each of the 3 hex pockets on the rocker.
3. **Rocker:** put it between the frame lugs and fit the M4 × 40 pivot bolt with
   washers and a nyloc nut. Tighten only until there's no wobble; the rocker
   must swing freely.
4. **Frame on the bar:** set the frame over the housing, fit the two lower
   clamp halves from underneath, and insert the M4 × 16 bolts from below.
   Centre the pusher over the button, then tighten the bolts evenly. Leave a
   small gap between the clamp halves.
5. **Pusher:** thread the centre set screw down until its tip (with a TPU cap)
   **almost touches** the button, leaving a gap of about 0.5 mm. A sheet of
   paper should slide between them.
6. **Stops:** press the pad until the paddle just unlocks, then press slightly
   further. Screw both stop screws in until they just touch the housing in
   that position. Now the button can't be pushed past its travel.
7. **Paddle shoe:** line the pocket with felt, slide it onto the paddle tip,
   and wrap the strap through the groove around both. It must not slide off
   when pulled.

## 8. Test before relying on it (no child in the stroller)

* [ ] At rest, the button is fully out and **the paddle is locked**. Try pulling
      the finger bar alone: the stroller must **not** fold.
* [ ] Pressing the pad alone doesn't fold the stroller.
* [ ] One whole-hand squeeze (pad and finger bar together) releases the fold.
      If the paddle jams the button when both are squeezed at once, roll the
      squeeze: palm first, then fingers.
* [ ] Nothing hits the frame during the whole fold. Watch the finger bar and
      the clamps as the stroller collapses, and fold and unfold it 10 times.
* [ ] The stroller still folds into its carry bag with the aid fitted. If not,
      the lower clamps and shoe come off in under a minute.
* [ ] After unfolding, the frame locks with a click and doesn't give when you
      push down on the handlebar.
* [ ] Bolts are still tight after a week of use.

---

## 9. Tuning and troubleshooting

| Problem | What to change |
|---|---|
| Button still too hard | Decrease `lever_in` or increase `lever_out` (more leverage, more pad travel). |
| Paddle still too hard | Increase `paddle_ext`, or use the lanyard loop. |
| Hand can't span pad to bar | Decrease `pad_rise`, increase `ext_bend`, or decrease `paddle_ext`. Watch **GRIP SPAN**. |
| Clamp rotates on the bar | Use a grippier liner (silicone tape) and tighten evenly. Check `bar_d`. |
| `Cross-beam hits the housing` error | Increase `pusher_gap` or `lever_in` (in the rear layout, `lever_in` sets the pivot height). |
| `Rocker arm would hit the housing` error | Increase `pad_rise`. |
| Finger bar hits the clamps | Decrease `finger_w`. |
| Paddle is squeezed toward the front of the stroller, not toward you | Set `ext_bend` negative and `shoe_open_side = -1`. |

## 10. If one squeeze is still too much: a one-press version (not modelled yet)

If coordinating a squeeze is still too hard, the next step is a **one-press
sequencer**. A cord runs from the front tail of the rocker, which rises as the
pad goes down, to the paddle shoe. The cord has a few millimetres of slack. A
spring-loaded pusher replaces the solid screw so the rocker can keep rotating
after the button bottoms out. Pressing the pad would then:

1. take up the slack while pushing the button in, then
2. tighten the cord and lift the paddle.

That makes it **palm-only, one movement**. However, a single press on a single
pad would fold the stroller. That weakens the two-action safety design, so it
would need its own deliberate lock, such as a large flip-up guard over the pad.
Try the squeeze version first, and have an OT assess her before going further.

---

## Sources

* [Mamazing Ultra Air product page](https://www.mamazing.com/products/ultra-air-compact-stroller-for-travel)
* [Mommyhood101 Ultra Air review](https://mommyhood101.com/mamazing-ultra-air-stroller-review) (fold motion: lift up, then down)
* [Reviewed.com Ultra Air review](https://reviewed.com/parenting/content/mamazing-ultra-air-travel-stroller-review)
* [manuals.plus listing of the Ultra Air (Model S66) manual](https://manuals.plus/asin/B0CMJ1GKXM) (a third-party summary: press the release button on the handlebar while squeezing the secondary lever)
* [Amazon listing](https://www.amazon.com/MAMAZING-Lightweight-Stroller-Airplane-Friendly-One-Handed/dp/B0CXXRN2QS)
