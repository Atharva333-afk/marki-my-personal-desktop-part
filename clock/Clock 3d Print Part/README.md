# Clock servo attachment · revision 3

Four rear thumb pads press the original buttons by hand, and five positional micro servos can press those same buttons and the top snooze bar. Each servo rolls against a guided plunger. A spring returns the plunger, and the guide limits how far it can travel. The snooze actuator sits over the right end of the bar so the left end is still available.

The two rear mounting screws release the cassette for battery access. The cradle stays around the clock. Two longer feet support the added weight, and foam pads on the rear cassette keep the clock seated against the front lip.

## Print the smallest working version first

1. Print `clock_fit` to check the clock corners and the body fit. Check the measured depth and the lower ridge separately before printing the cradle.
2. Print `servo_fit`, `slide_fit`, and one `plunger`. Confirm your servo ears line up with both slots and the plunger slides freely through the keyed test hole. The flats must face the flats in the bore.
3. Print `top_guide`, `top_keeper`, `top_carrier`, and one `roller`. These form a one button assembly using exactly the same linkage as the rear channels. Build it on the bench and exercise it before printing the rest.

The STL units are millimeters. The files are oriented for printing. Start with PETG, a 0.2 mm layer height, and at least three perimeters. Add build plate supports under the plunger wing and shoulder as the slicer shows them. Check the holes on the guide ledges and the shallow reliefs under the top guide. Keep supports out of the keyed bore and clear any burrs. Print the roller flat on a circular end and make sure it spins on its axle after you tighten the locking nut.

| STL | Full kit quantity | What it does |
| --- | ---: | --- |
| `cradle` | 1 | Holds the clock and carries the extended feet |
| `rear_guide` | 1 | Carries four plungers and bolts to the cradle |
| `rear_upper`, `rear_lower` | 1 each | Two servo mounting pockets per carrier |
| `rear_keeper` | 1 | Captures all four spring loaded plungers |
| `top_guide`, `top_carrier`, `top_keeper` | 1 each | One button module for snooze |
| `plunger`, `roller` | 5 each | Standard parts for all channels |
| `servo_cover` | Up to 5 | Optional removable body covers, open at the cable end |
| `clock_fit`, `servo_fit`, `slide_fit` | 1 each | Fit samples |

## Hardware

- **Five positional SG90 style servos and their stock single arm horns.** The CAD starts from a 23 × 12.2 mm body and a 27 mm ear pitch. Measure your actual body, mounting flange, and horn height. The chosen horn hole is 12 mm from the shaft in this version. Use a horn with enough material around that hole for an M2 axle. [TowerPro SG90 dimensions](https://towerpro.com.tw/product/sg90-analog/)
- **Five light compression springs.** Use an outside diameter of 6.5 to 7.1 mm, an inside diameter of at least 5.2 mm, and a free length of 8 to 10 mm. The installed length is 6.5 mm and reaches 4.65 mm at the stop, so the spring must compress below 4.65 mm without coil bind. A light spring that returns the bare plunger freely is sufficient.
- **Five M3 × 8 mm nylon adjustment screws.** Use smooth heads around 4.8 mm across so they fit over the small clock buttons. Tap or thread the printed pilots first. Keep about 4 mm of thread engaged after adjustment.
- **Ten M2 × 10 mm screws, washers, and nuts** for the servo ears. Use washers large enough to span the mounting slots. The screw length and diameter must fit the ears on your servo.
- **Five M2 × 10 mm low profile button head axle screws** for the rollers. Use a head no taller than 1.25 mm, a thin washer on each side of the roller, and a small locking nut on the outside. The CAD models a nut 2.5 mm tall and no more than 4.6 mm across its corners.
- **Ten M3 × 14 mm screws, washers, and nuts** to attach the three servo carriers to their ledges. Use M3 × 16 mm if the washer stack needs it. Use **four M3 × 8 mm** for the keepers, **two M3 × 10 mm** for the top mount, and **two M3 × 12 mm with wide washers and hex nuts** for the removable rear cassette.
- Two pieces of compressible foam about 4 to 5 mm thick for the cassette pads, and optional thin felt for any side play in the cradle. Route the wires through the slots in the carriers or along the side walls.

## Assembly

1. **Install each plunger.** Tap the pilot at the clock end and start the nylon adjustment screw. Drop the spring into the round seat in the guide, then feed the keyed nose through it. Orient the side wing toward its servo. Alternate wings above and below the four rear buttons, starting above on the left as seen from the front of the clock.
2. **Fit the keeper.** Hold the plungers slightly depressed and slide the keeper across the stems, with the open slots facing the stems as it slides in. Fasten at both ends. The shoulder under the keeper should touch it at release. The lower wing stops against the two raised guide edges when pressed. Verify that each plunger moves and returns on its own before adding servos.
3. **Bolt the carrier and servo into place.** The servo ears seat on the face toward the button row, with the case inside the pocket and the shaft at the short end farthest from the clock in the direction of plunger travel. Put the low profile axle screw through the stock horn from the servo side. Fit the inside washer, roller, outside washer, and locking nut. Leave the roller just free to spin. Confirm clearance between the screw head and servo body through the arc. Slide the optional cover over the back of the body once the screws and cable are routed.
4. **Fit the clock and both modules.** Slide the clock into the cradle from behind. Insert the two M3 hex nuts into the front-facing recesses in the rear mounting bosses. A narrow strip of removable tape across the pocket keeps each nut in place when servicing the cassette. Add foam on the two cassette rim pads, then loosely install the cassette's two bolts with wide washers. Slide the cassette until all four tips line up with the buttons, then tighten. Attach the top module to the two pilots on the right side of the cradle.
5. **Adjust with only finger pressure first.** With the servos released, set each nylon screw so the switch is fully released at rest and clicks before the printed stop. Press gently to the printed stop and back the tip in if the original switch feels like it bottoms out first. Turn the tip by about a quarter turn at a time. On an M3 coarse screw this changes reach by 0.125 mm. Remove the cassette or top module to reach the tips. After adjustment, confirm all buttons release every time and the top bar can still be pressed at its exposed end.

Park each servo before fitting the horn, using the assembly preview as a reference. Starting from release, increase the sweep in small steps until the button clicks. Keep the normal press short of the printed stop. Hold and release once, then try two clicks separated by full release. If a servo buzzes or the clock moves under load, back off the press position and check the travel by hand.

## Dimensions and motion

The body is modeled at 92.1 × 57.2 × 25.4 mm. The rear row starts at 15 mm from the top edge to the button centers, with 10 mm spacing. The supplied bottom gap instead implies about 20.7 mm from the top. The cassette slots allow about ±3.5 mm around a 17.8 mm mounting reference. The final rear alignment should be decided on the actual clock. The top pusher assumes the measured 6 mm is a gap to the near edge of the snooze bar and that the bar is about 10 mm deep. Check both before printing the full kit.

The CAD has 1.85 mm of manual plunger travel before its physical stop. In the nominal servo geometry, 38° is parked, 52° first touches the plunger, and 64° gives about 1.33 mm of plunger travel. With the modeled 0.45 mm tip gap this leaves about 0.88 mm of motion at the original button. The model's intended sweep ends at 69°. These are geometric angles and travel estimates. Set each actual press point using the fitted clock and servo, since software angles, horn indexing, switch travel, and printed fit vary.

Open `clock_actuator_mount.scad`, leave the part on `assembly`, and select `active_button` 1 through 5 to inspect the mechanism. In `single_channel` view select 5 to see the lone plunger depressed. If you change the servo, clock, or guide dimensions, render the affected parts again before slicing. The STLs in this kit are all from the same revision.

## Verification

`VERIFICATION.md` records the digital checks. `verification/verify_design.py` re-exports the parts and checks STL topology, installation clearances, sampled motion, and physical stop engagement against the model. It requires OpenSCAD, Python 3.10 or newer, NumPy, and manifold3d. Pillow is needed only for the optional preview.

These checks use the measured and estimated dimensions above. The one button bench assembly is the first check of friction, spring return, physical switch travel, and fit on the actual hardware.
