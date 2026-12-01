# the drawing, animation, and UI/UX side of Marki

ok so this is the main creative section of the project.

the firmware folder is where the device learns how to do things, the hardware pictures show how it is being built, and this folder is where i am keeping the part that decides what Marki actually looks and feels like.

i made three sections because drawings, animations, and interface work are connected, but they are not exactly the same thing:

- [`drawings/`](drawings/) is for sketches, physical drawings, and the visual ideas that come before the finished screen stuff.
- [`animation/`](animation/) is for the full handmade animation and anything connected to turning those frames into something Marki can play.
- [`ui-ux/`](ui-ux/) is for Marki's little screen face and all the Aty dashboard/interface experiments.

i am keeping the creative work beside folders like `firmware/` instead of burying it inside generic assets because this is not just decoration. the face, loading animation, layout, buttons, and dashboard are a pretty big part of what makes Marki feel like a desktop partner instead of a pile of electronics.

the actual display-driving code still belongs in [`../firmware/`](../firmware/). this folder holds the visual source and design history; firmware is what makes the hardware show it.
