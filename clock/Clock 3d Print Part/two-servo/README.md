# Two-servo clock actuator

Servo A slides a single pusher left or right on a printed dovetail. Servo B travels with the pusher and swings it toward the clock. Four positions line up with the rear buttons. A fifth position drives a printed lever that presses the top snooze bar. The selector stays in place while Servo B clicks and releases, so you can repeat a click without touching another button.

Use the STLs in [print](print/) with this version. The [OpenSCAD source](clock_two_servo.scad) is self-contained. Set `selected` and `pressed` to inspect motion endpoints and `part` to export a printable component after changing dimensions.

## What to print and gather

- One each of `cradle`, `frame`, `carriage`, `selector_arm`, `press_arm`, `snooze`, and `bushing`.
- Two positional SG90-size servos with their stock arms, center screws, and four ear screws. Check the flange-to-horn mounting face against the 8 mm CAD dimension. The model uses the [TowerPro SG90 envelope](https://towerpro.com.tw/product/sg90-analog/) with estimated shaft and horn details.
- Two M3 × 12 mm screws for the rear frame, one M3 × 14 mm button- or pan-head screw for the snooze pivot, and one small rubber band to return the snooze lever.
- Two small screws per horn attachment. The printed arms have 1.6 mm pilot holes at radii of 4 mm and 10 mm. Choose screws that engage your stock horn and finish flush on its back, often about 5 mm long. If the horn has a different pattern, change the holes in `horn_fasteners()` or drill the horn to match. Keep both attachment points.

Print `fit_rail.stl` and `fit_carriage.stl` first. The slide should go the full length by hand with minimal side play. Adjust `fit` in the source to match your printer. The printed rail replaces separate guide rods and bearings. The snooze lever uses a rigid link and a printed bushing.

PETG is a good starting material for the arms and carriage. Use 0.16–0.20 mm layers and four perimeters. Use slicer support under the elevated rail and frame features and anywhere the slicer flags the carriage or lever. Keep support out of the rail's sliding faces as much as possible. Both horn arms print flat. Clear burrs and confirm the lever spins freely on its sleeve.

## Assembly

1. Slide the bare carriage onto the rail from the short end opposite the snooze lever. Do this before installing the selector arm. Move it to the button 3 position near the center, then install Servo B in its carriage pocket from the horn side. Leave enough wire slack for the full 40 mm traverse.
2. Install Servo A behind the frame. Attach the printed selector arm to its stock horn with the pin facing the carriage. Center the carriage on button 3 and install the horn with the pin pointing down and engaged in the long slot. Turn the selector by command through the full travel and check that the pin stays captured.
3. Attach the printed press arm to Servo B's horn. Install the horn with its tip facing up toward the rear row, tilted slightly toward the clock as shown in the release preview. The arm should clear the clock and snooze lever everywhere while Servo A travels.
4. Slide the printed bushing into the snooze lever, then screw the bushing against the frame's pivot post. The screw should hold the bushing still while the lever turns on it. Loop the small rubber band around the two return pegs so the lever seats against its rest stop and the top foot lifts off the button.
5. Seat the clock in the cradle from the rear. The two frame screws secure the rear cassette and let you align it vertically. Tighten them once the arm is centered in height on the rear row. The printed rear pads hold the clock near the front lip. Adjust `rear_seat_gap` if the clock binds or can move enough to change the button position.

## Align and calibrate

The following angles describe the CAD geometry. Your controller's angle or pulse-width values depend on where you installed each stock horn.

| Control | Servo A relative to button 3 | Servo B CAD press endpoint |
| --- | ---: | ---: |
| Rear 1 | −53.1° | 35.0° |
| Rear 2 | −23.6° | 35.0° |
| Rear 3 | 0° | 35.0° |
| Rear 4 | +23.6° | 35.0° |
| Snooze | +53.1° | 24.7° |

1. With the carriage off the clock, make sure Servo A can sweep at least 106.3° without straining and Servo B can return to the fully retracted position. CAD release is 11°. The calibrated electrical values may have different offsets or signs.
2. Confirm the clock's button pitch, rear row position and snooze position. The starting rear pitch is 10 mm and the row centers are 15 mm from the top. For a different vertical fit, measure from the top of the body to the centers and update `rear_drop` for the assembly preview, or align the frame in its slots. Check `top_back_gap` and `top_depth` if the printed foot misses the snooze bar.
3. For each button, align Servo A with Servo B released. Slowly move Servo B until you see the clock register a click, then return fully to release. Save that channel's press endpoint and repeat until it clicks reliably with a small margin. Snooze needs a shorter stroke than the rear buttons. The tested CAD upper angles are 36° for rear buttons and 25.5° for snooze. Those are geometry checks. Set your physical limits from your own fit.
4. Always command release, then select and allow the carriage to settle, then press and release. To double-click, send press and release again at the same selector position. For bench acceptance, traverse the whole row at release, click each rear button twice, and click snooze twice. Confirm the controls release, the adjacent buttons stay untouched, and the carriage doesn't tug its servo wire.

The design assumes the four rear buttons share a straight row and their openings are wide enough to accept the rounded tip at the required travel. The photos and prior measurements do not establish exact button depth, force, servo sweep, or print fit. If the pusher touches the case or a button never clicks within its available travel, measure the required stroke and update the model before increasing the angle. Refer to [digital verification](VERIFICATION.md) for the tested dimensions and motion.
