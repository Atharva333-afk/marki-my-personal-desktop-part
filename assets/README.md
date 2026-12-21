<<<<<<< Updated upstream
# all the Marki hardware pictures and build stuff

ok so this folder is basically where i am keeping the build photos, hardware references, and Arduino screenshots for Marki.
=======
# marki project assets

this page keeps the visual references for marki together. the photos document the current build stage. they are not a final schematic or a confirmed pin map.
>>>>>>> Stashed changes

the drawing, animation, and interface work now has its own proper [`creative/`](../creative/) section beside the firmware instead of being mixed into the hardware photos. none of the pictures here are supposed to be a perfect wiring guide. they are really here because i want the repo to show what the project actually looked like while i was figuring it out.

## the hardware pictures

### the workbench wiring

![Marki workbench wiring](images/marki-workbench-wiring.jpg)

<<<<<<< Updated upstream
this was one of the earlier workbench setups with the breadboards, a bunch of jumper wires, and multiple ESP boards all sitting together.
=======
early workbench testing with breadboards, jumper wires, and multiple ESP development boards. the full set of ten original photos is in [`build-photos/`](build-photos/).
>>>>>>> Stashed changes

### the board and OLED test

![Marki board and OLED test](images/marki-board-and-oled.jpg)

<<<<<<< Updated upstream
this is a closer picture of one of the boards with the little OLED. i was still trying to figure out how i wanted everything connected and where the screen was actually going to sit.
=======
a closer view of the controller board, breadboard wiring, and small OLED display being tested together.
>>>>>>> Stashed changes

### the larger multi-board setup

![Marki multi-board test held in front of the Mac](build-photos/IMG_6784.jpg)

this one shows the bigger breadboard with multiple ESP boards and displays on it. it is definitely not the clean final layout lol, but it shows how the project started becoming more than just one board and one screen.

### the ELEGOO kit i was using

![ELEGOO starter-kit reference](images/elegoo-starter-kit.webp)

<<<<<<< Updated upstream
this is the larger component kit i have been pulling parts from whenever i need another resistor, LED, button, wire, or some random thing i forgot the name of.
=======
reference image for the larger component kit and the kinds of parts available for future marki experiments.

## what is in this folder

- [`build-photos/`](build-photos/) has the ten original hardware photos.
- [`arduino-screenshots/`](arduino-screenshots/) has the ten Arduino IDE screenshots from the compile, upload, and testing session.
- [`diagrams/`](diagrams/) has the architecture and breadboard reference diagrams.
- [`images/`](images/) has the smaller images used in the README gallery.
- [`../docs/build-report/`](../docs/build-report/) has the complete report in PDF and Word formats.

the screenshot folder shows real progress, but it does not magically turn the prototype into a finished product. the pin map still has to be checked against the actual board labels.
>>>>>>> Stashed changes

## the other picture folders

<<<<<<< Updated upstream
- [`build-photos/`](build-photos/) has the original hardware pictures and the newer multi-board photo.
- [`arduino-screenshots/`](arduino-screenshots/) has the screenshots from the Arduino compile and upload process.
- [`../creative/ui-ux/`](../creative/ui-ux/) has the little Marki screen idea and all the Aty interface experiments.
- [`../creative/animation/`](../creative/animation/) has the full handmade 150-page animation.
- [`../creative/drawings/`](../creative/drawings/) is the home for the drawing side and the related work records.
- [`../clock-servo-mount/reference-photos/`](../clock-servo-mount/reference-photos/) has all the pictures of the clock body that i used while thinking about the servo mount.

## stuff connected to these pictures

- [how the circuit is currently wired](../docs/circuit-wiring.md)
- [the parts and what i want to do next](../docs/parts-and-next-steps.md)
- [the pin-map worksheet](../docs/pin-map.csv)
- [the ESP32 LED and buzzer test](../firmware/README.md)
- [the whole drawing, animation, and UI/UX section](../creative/README.md)
- [all the Aty pictures](../creative/ui-ux/aty-macro-pad/README.md)
- [all the clock reference pictures](../clock-servo-mount/reference-photos/README.md)

i am keeping the pictures even when the setup changes, because that is kind of the whole point. i want to be able to look back and see how Marki went from a pile of wires and ideas into an actual little thing.
=======
- [Circuit wiring and component placement](../docs/circuit-wiring.md)
- [Parts and next steps](../docs/parts-and-next-steps.md)
- [Pin-map worksheet](../docs/pin-map.csv)
- [ESP32 LED and buzzer test](../firmware/README.md)
>>>>>>> Stashed changes
