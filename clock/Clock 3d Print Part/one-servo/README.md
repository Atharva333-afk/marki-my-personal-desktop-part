# Clock attachment with one servo

One positional micro servo controls the four rear buttons and the top snooze bar. A drum holds five cams and has six indexed positions. Position 0 is Home, with all outputs clear. Positions 1 through 4 are the rear buttons from left to right as seen from the front. Position 5 pulls the snooze cable.

The rear thumb pads and the exposed end of the snooze bar remain reachable. The rear assembly uses the same cradle and two retaining screws as revision 3. This version trades four servos and their wiring for a mechanical selector. It presses one button at a time and may need up to five short indexing pulses to reach a different button.

## How to use the selector

| Servo motion from neutral | Mechanical result |
| --- | --- |
| Advance, then return to neutral | The pawl advances the drum one position. The detent holds it while the pawl resets. |
| Press, then return to neutral | The pressure cam slides the drum toward the clock. The selected lobe presses its pusher. The drum stays at the selected position. |
| Press and release twice | Two separate clicks on the current selection. |
| Press in Home | The drum moves forward with all five outputs clear. |

The modeled horn offsets are 0° for neutral, +66° for advance, and about −38° for press. The modeled press sweep stops at −45°. These are offsets from your calibrated neutral and describe the geometry, so your controller's direction and endpoint numbers can differ. Confirm that your positional servo can physically cover the required arc, about 111° including the press limit. The footprint uses SG90 dimensions as a starting point. [TowerPro SG90 specifications](https://towerpro.com.tw/product/sg90-analog/)

At startup, park at neutral and verify that the dial is on 0 before setting the controller's selection counter to zero. A selector step advances the count by one modulo six. A press and release leaves the count alone. If the controller loses its position or an index misses a tooth, use the dial to reestablish Home. The dial gives a visible reference for the mechanical state.

## Print and bench build

Open `one-servo/clock_one_servo.scad`. It uses the included `clock_actuator_mount.scad` from the parent folder for the shared cradle and spring guide. Keep the two files in those relative locations. Use `part = "selector"` to inspect the drive on its own, and set `station` and `action` to inspect individual positions.

Start with the servo fit sample and rear selector on the bench. Fit the guides and make sure the shaft spins freely before mounting the clock or attaching the cable. The STLs use millimeters. PETG is a reasonable starting point. Add build plate supports where the slicer shows overhangs below the pushers, side mounts, and yoke bearings. Clean the bearing bores, hex flats, and plunger guides. The shaft is printed upright. The individual cams and spacers print flat.

| Files | Quantity |
| --- | ---: |
| `cradle`, `rear_base`, `rear_keeper` | 1 each |
| `rear_pusher` | 4 |
| `cable_puller`, `top_base`, `top_keeper`, `top_pusher` | 1 each |
| `yoke`, `servo_mount`, `driver`, `pawl`, `pawl_spacer`, `shaft`, `ratchet`, `detent`, `dial` | 1 each |
| `lobe` | 5 |
| `journal` | 2 |
| `spacer_short` | 4 |
| `spacer_left`, `spacer_right` | 1 each |
| `servo_fit` | 1 test sample |

### Hardware

- One positional micro servo and its stock arm. Use two small M2 fasteners through the driver slot to couple the printed driver to the stock horn. The 6 mm center opening gives access to the horn screw.
- One M4 × 100 mm axle bolt with a low profile head and a locknut. Use a head around 2.2 mm high on the servo side so it clears the driver. The printed hex shaft transfers the torque and the metal bolt holds the stack together.
- Two smooth 4 mm guide rods long enough to support the full stroke, about 32 to 36 mm, with adjustable end stops or matching shoulder fasteners. Use two light return springs around the rods. Allow 8.1 mm spring space at rest and about 5.5 mm during the deepest press.
- One light M5 spring ball plunger for the six detents. Tap the 4.25 mm pilot and set the nose to seat in the 0.75 mm notch. Reach it through the larger access hole in the beam.
- One M3 pivot screw, spacer and locknut for the pawl, a short M3 anchor screw for its stationary hook, and a small M2 screw or pin for the moving hook. Use a light rubber loop between the anchors. The loop seats the pawl against its printed stop while allowing it to swing outward over the return ramp.
- Six light plunger springs for four rear buttons, the cable puller and the snooze receiver. Fit the 5 mm keyed shafts. Use about 6.5 to 7.1 mm outside diameter, at least 5.2 mm inside diameter, and a free length of 8 to 10 mm. They need to compress below 4.65 mm.
- Five M3 × 8 mm nylon adjustment screws with smooth heads around 4.8 mm wide. The fifth rear plunger pulls cable and uses the cable clamp in place of a clock contact screw.
- One flexible 4 mm OD Bowden housing with a compatible 0.8 to 1.1 mm inner wire and two small adjustable end stops. Use gentle bends and leave a service loop so the rear assembly can come away from the clock.
- M3 screws and washers for the keepers, servo plate, top receiver, and the two rear cradle mounts. Use the two original captive M3 nuts in the cradle. Use foam pads below the clock-facing areas of the rear base to hold the clock against the front lip.

### Assemble and check the drive

1. Fit the two guide rods into the rear base. Install the slide springs, yoke, and stops. Set the rearward stop with the yoke's flat rear face about 18.1 mm behind the printed spring seats. At rest, the drum axis and the servo shaft axis should line up. The yoke should slide toward the clock and spring back without rocking.
2. Feed the hex shaft through the yoke and the stack. From the servo end the order is ratchet, left journal, long spacer, five cams with four short spacers between them, right spacer, detent wheel, right journal, and numbered dial. The journals ride in the two round bearings. Fit the M4 bolt and locknut so the stack is snug with a little axial clearance at the bearings.
3. Align the ratchet drive face at 9 o'clock and the dial at 0. Look from the dial end with the clock upright and its front to your right. The cam lobes should face the following directions at Home.

   | Cam | Rear 1 | Rear 2 | Rear 3 | Rear 4 | Snooze |
   | --- | --- | --- | --- | --- | --- |
   | Home orientation | 5 o'clock | 7 o'clock | 9 o'clock | 11 o'clock | 1 o'clock |

4. Fit the servo into its mount and fasten the mount to the left stand. Fit the driver and pawl to the stock horn. Set the pivot free enough to swing, with the rubber loop pulling the pawl into its stop. At neutral the pawl tip sits just before the ratchet's next drive face. Check that the nose and driver clear the axle head.
5. With the clock off the cradle, advance and return at least 12 times. The dial should move exactly one number each time, including the wrap from 5 to 0. During advance the yoke should stay at rest. Press and release at each selection, then repeat the press without indexing. Confirm the same output moves both times and that Home moves none.
6. Install the rear pushers with the tail shafts down, away from the drum. Slip the keeper around the stems after the springs and pushers are in their bores. Fit the rear base to the cradle with its two slotted mounts. Adjust alignment so each tip centers on its original button.
7. Mount the snooze receiver on the right end of the clock. The exposed end remains available for manual pressing. Seat the cable housing in the two printed sockets. Clamp the inner wire to the **clock side of the rear cable puller wing** and to the **outer face of the snooze receiver wing**. The fifth rear cam pulls the inner wire and lowers the top plunger. Start with a small amount of slack at release. Make sure the wire slides freely and the top spring completes each return.
8. Adjust the five clock tip screws by hand until each original button clicks before the printed 1.85 mm stop and fully releases when the plunger returns. Increase the servo press sweep in small increments until it clicks. Confirm all five channels, repeat clicks, and physical clearance before relying on the attachment.

The modeled press moves the selected rear pusher by about 1.32 mm. With the specified cable slack, the modeled top receiver moves about 1.17 mm. Actual cable friction, compliance, pawl preload, and switch travel need to be checked on the bench. Start with the selector by itself so those mechanical issues are easy to isolate.
