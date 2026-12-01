# Two-servo build verification

OpenSCAD 2021.01 exported all nine production and fit-coupon STLs. Every STL was a single closed manifold solid with its lowest point on the build plane.

| Test | Result |
| --- | --- |
| Released selection sweep | 81 sampled poses across the 40 mm span. The pusher cleared all five controls. |
| Press and release geometry | 120 sampled poses across five stations, three lateral alignments at each station, and eight press angles, including the modeled upper limits. |
| Park | One sampled pose with no button contact. |
| Selection at the press endpoint | The pusher touched only the chosen rear button or the snooze lever at nominal and ±0.8 mm lateral offsets. The lever foot touched the modeled snooze bar during its press. |
| Mechanical assembly | 24 sampled poses for sliding the bare carriage onto the rail and 20 for inserting the traveling servo after the slide was installed. |

The default CAD delivers about 1.03 mm of rear motion past the modeled resting button face. The snooze foot center moves about 1.16 mm down, including about 0.52 mm of initial clearance above the modeled bar. The nominal servo angles in the guide describe the geometry. The actual clock and servo need their own endpoints.

The clock was represented by the supplied envelope and estimated rear button openings. Tests include rigid part interference and button contact. Physical fit, button travel and force, stock horn and screw profiles, servo backlash, print friction, wiring, rubber band retention and long-term durability still require a bench build.

To reproduce the checks, install NumPy and manifold3d and run `python3 verify.py --openscad /path/to/openscad` from this folder. Add `--export` to regenerate the STLs. The optional `--preview FILE.png` also uses Pillow and the project renderer included in the ZIP.
