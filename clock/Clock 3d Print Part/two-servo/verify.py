"""Export printable parts and verify the clock actuator against its CAD geometry."""

import argparse
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
import re
import struct
import subprocess
import sys
import tempfile
from types import SimpleNamespace

from manifold3d import Manifold, Mesh, Error
import numpy as np


ROOT = Path(__file__).resolve().parent
SCAD = ROOT / "clock_two_servo.scad"
PARTS = ("cradle", "frame", "carriage", "selector_arm", "press_arm",
         "snooze", "bushing", "fit_rail", "fit_carriage")
RAW = ("raw_clock", "raw_cradle", "raw_frame", "raw_carriage", "raw_snooze",
       "raw_press_servo", "raw_selector_servo")
EPS_VOLUME = .04


def export(openscad, name, folder):
    path = folder / f"{name}.stl"
    result = subprocess.run(
        [openscad, "--hardwarnings", "--export-format", "binstl",
         "-o", str(path), "-D", f'part="{name}"', str(SCAD)],
        capture_output=True, text=True, check=False)
    if result.returncode or "WARNING" in result.stderr:
        raise RuntimeError(f"{name}\n{result.stderr}")
    return path


def mesh(path):
    data = path.read_bytes()
    count, = struct.unpack_from("<I", data, 80)
    triangles = np.frombuffer(data, offset=84, count=count,
                              dtype=np.dtype([("normal", "<f4", 3),
                                              ("points", "<f4", (3, 3)),
                                              ("tag", "<u2")]))
    verts, indices = np.unique(triangles["points"].reshape(-1, 3), axis=0,
                               return_inverse=True)
    solid = Manifold(Mesh(np.asarray(verts, dtype=np.float32),
                          np.asarray(indices.reshape(-1, 3), dtype=np.uint32)))
    if solid.status() != Error.NoError or solid.is_empty():
        raise AssertionError(f"{path.name}: invalid mesh {solid.status()}")
    return solid


def common(a, b):
    return (a ^ b).volume()


def dimensions():
    """Evaluate the actual OpenSCAD parameters, including derived dimensions."""
    return ("clock_w clock_h clock_d row_y rear_rise rear_pitch p "
            "selector_x selector_y selector_r selector_face horn_face "
            "press_y press_z press_r tip_r arm_thickness release_angle press_angle limit_angle "
            "pivot_y pivot_z rocker_face top_rest top_z snooze_x mount_adjust rail_z "
            "snooze_press_angle snooze_limit rail_left carrier_length "
            "edge_y top_rise top_span top_depth top_back_gap").split()


def evaluate(openscad, folder):
    names = dimensions()
    probe = folder / "dimensions.scad"
    probe.write_text(f'include <{SCAD}>\n'
                     f'echo(dimensions=[{",".join(names)}]);\n')
    run = subprocess.run([openscad, "-D", 'part="none"', "-o",
                          str(folder / "probe.csg"), str(probe)],
                         capture_output=True, text=True, check=True)
    values = re.search(r"dimensions = \[([^\]]+)\]", run.stderr).group(1)
    return dict(zip(names, map(float, values.split(",")), strict=True))


def make_pose(d, models, x, a):
    angle = np.degrees(np.arcsin((x-d["selector_x"])/d["selector_r"]))
    selector = models["selector_arm"].rotate((180, 0, angle)).translate((
        d["selector_x"], d["selector_y"], d["selector_face"]-d["horn_face"]))
    arm = models["press_arm"].rotate((0, 90, 0)).translate((
        -d["arm_thickness"]/2, 0, 0)).rotate((-a, 0, 0)).translate((
        x, d["press_y"], d["press_z"]))
    carriage = models["raw_carriage"].translate((x, 0, 0))
    servo = models["raw_press_servo"].translate((x, 0, 0))
    return selector, arm, carriage, servo


def rocker_pose(d, rocker, press):
    nose = d["press_z"]-d["press_r"]*np.sin(np.radians(press))-d["tip_r"]
    py, pz = d["pivot_y"], d["pivot_z"]
    rise, depth = -py, d["rocker_face"]-pz
    angle = max(0, np.degrees(np.arctan2(depth, rise) -
                              np.arcsin((nose-pz)/np.hypot(rise, depth))))
    return rocker.translate((0, -py, -pz)).rotate((-angle, 0, 0)).translate((0, py, pz)), angle


def verify(d, m):
    frame, cradle = m["raw_frame"], m["raw_cradle"]
    fixed_servo = m["raw_selector_servo"]
    rocker = m["raw_snooze"]
    clock = m["raw_clock"]

    failures = {}
    count = 0

    def clear(a, b, label, pose):
        intersection = a ^ b
        overlap = intersection.volume()
        if overlap > EPS_VOLUME and overlap > failures.get(label, (0,))[0]:
            bounds = tuple(round(v,2) for v in intersection.bounding_box())
            failures[label] = (overlap, pose, bounds)

    home = 0.
    stations = [(n-2.5)*d["rear_pitch"] for n in range(1, 6)]
    released = d["release_angle"]
    pressed = d["press_angle"]
    limit = d["limit_angle"]
    clear(frame, cradle, "frame / cradle", "assembled")
    clear(rocker, frame, "rocker / frame", "released")
    clear(rocker, clock, "rocker / body", "released")
    clear(cradle, clock, "cradle / body", "assembled")
    clear(fixed_servo, frame, "selector servo / mount", "assembled")

    # Sample the entire traverse released, then press and release at every station,
    # including a ±0.8 mm alignment tolerance and the modeled upper angle.
    poses = [(x, released, -1) for x in np.linspace(stations[0], stations[-1], 81)]
    poses += [(x+offset, a, n) for n, x in enumerate(stations)
              for offset in (-.8, 0, .8)
              for a in np.linspace(released, d["snooze_limit"] if n==4 else limit, 8)]
    poses += [(home, released, -1)]
    buttons = [Manifold.cylinder(d["rear_rise"], 2.5, circular_segments=36)
               .translate((pos, 0, d["clock_d"])) for pos in stations[:4]]
    for x, a, n in poses:
        selector, arm, carriage, servo = make_pose(d, m, x, a)
        lever, _ = rocker_pose(d, rocker, a if n == 4 else released)
        pose = f"x={x:.2f}, angle={a:.2f}, station={n+1}"
        for component, component_name in ((carriage,"carriage"), (arm,"arm"),
                                           (servo,"press servo"), (selector,"selector horn")):
            for obstacle, name in ((frame,"frame"), (cradle,"cradle"), (clock,"body")):
                clear(component, obstacle, f"{component_name} / {name}", pose)
        clear(carriage, selector, "carriage / selector horn", pose)
        clear(carriage, arm, "carriage / press arm", pose)
        clear(carriage, servo, "carriage / press servo", pose)
        clear(servo, selector, "press servo / selector horn", pose)
        clear(lever, frame, "rocker / frame", pose)
        clear(lever, carriage, "rocker / carriage", pose)
        clear(lever, servo, "rocker / press servo", pose)
        clear(lever, clock, "rocker / body", pose)
        if n != 4:
            clear(arm, lever, "arm / unselected rocker", pose)
        for index, button in enumerate(buttons):
            if index != n:
                clear(arm, button, f"arm / unselected rear button {index+1}", pose)
            elif a == released:
                clear(arm, button, f"released arm / rear button {index+1}", pose)
        count += 1

    print(f"{count} sampled poses")
    for name, (overlap, pose, bounds) in sorted(failures.items()):
        print(f"COLLISION {name}: {overlap:.3f} mm³ at {pose}, bounds {bounds}")
    if failures:
        raise AssertionError(f"{len(failures)} collision pairs")
    entry = d["rail_left"]-d["carrier_length"]/2-.5
    for x in np.linspace(entry, stations[0], 24):
        clear(m["raw_carriage"].translate((x,0,0)), frame, "carriage insertion", f"x={x:.2f}")
    for offset in np.linspace(0, 19, 20):
        pose = f"servo insertion, X offset {offset:.2f}"
        x = stations[2]
        shift = m["raw_press_servo"].translate((x+offset,0,0))
        clear(shift, m["raw_carriage"].translate((x,0,0)), "servo / carriage", pose)
        clear(shift, frame, "servo / frame", pose)
        clear(shift, rocker, "servo / rocker", pose)
    if failures:
        raise AssertionError(f"Assembly insertion blocked: {failures}")
    print("44 sampled carriage and press servo installation poses.")
    for i, x in enumerate(stations, start=1):
        end = d["snooze_press_angle"] if i == 5 else pressed
        for offset in (-.8, 0., .8):
            _, rest_arm, _, _ = make_pose(d, m, x+offset, released)
            _, active_arm, _, _ = make_pose(d, m, x+offset, end)
            if i < 5:
                assert all(common(rest_arm, b) < EPS_VOLUME for b in buttons)
                hits = [j for j, b in enumerate(buttons, start=1)
                        if common(active_arm, b) > EPS_VOLUME]
                assert hits == [i], (i, hits)
            else:
                assert common(rest_arm, rocker) < EPS_VOLUME
                assert common(active_arm, rocker) > EPS_VOLUME
        if i == 5:
            moved_rocker, tilt = rocker_pose(d, rocker, end)
            bar = Manifold.cube((d["top_span"]-1, d["top_rise"], d["top_depth"])).translate((
                -(d["top_span"]-1)/2, d["edge_y"],
                d["clock_d"]-d["top_back_gap"]-d["top_depth"]))
            assert common(rocker, bar) < EPS_VOLUME
            assert common(moved_rocker, bar) > EPS_VOLUME, "Snooze foot missed the bar"
            y = d["pivot_y"]+(d["top_rest"]-d["pivot_y"])*np.cos(np.radians(tilt)) + (
                d["top_z"]-d["pivot_z"])*np.sin(np.radians(tilt))
            print(f"Modeled snooze foot motion: {d['top_rest']-y:.2f} mm")
    rear = d["p"]-d["press_z"]+d["press_r"]*np.sin(np.radians(pressed))+d["tip_r"]
    print(f"Modeled rear stroke: {rear:.2f} mm past the released button face")
    print("All four rear stations and the snooze input engage selectively.")


def render(d, m, path):
    from PIL import Image, ImageDraw
    sys.path.insert(0, str(ROOT.parent / "verification"))
    from render_preview import COLORS, font, render_scene

    COLORS.update({"frame": (140, 157, 169), "carriage": (225, 168, 79),
                   "servo": (58, 109, 177), "arm": (233, 100, 40), "snooze": (73, 156, 146)})
    def scene(x, a, on_clock):
        selector, arm, carriage, servo = make_pose(d, m, x, a)
        moving_rocker, _ = rocker_pose(
            d, m["raw_snooze"], a if x == d["snooze_x"] else d["release_angle"])
        components = [
            ("frame", m["raw_frame"]), ("carriage", carriage), ("servo", servo),
            ("servo", m["raw_selector_servo"]), ("arm", selector), ("arm", arm),
            ("snooze", moving_rocker),
        ]
        if on_clock:
            components.extend((("cradle", m["raw_cradle"]), ("clock", m["raw_clock"])))
            for i in range(4):
                components.append(("clock", Manifold.cylinder(d["rear_rise"], 2.5).translate(
                    ((i-1.5)*d["rear_pitch"],0,d["clock_d"]))))
        return [SimpleNamespace(kind=kind, solid=solid) for kind, solid in components]

    image = Image.new("RGB", (1450, 710), "#f5f8f9")
    image.paste(render_scene(scene(-d["rear_pitch"]/2, d["press_angle"], True),
                             (-1.4, 1.05, 2.5), (680, 494)), (30, 138))
    image.paste(render_scene(scene(d["snooze_x"], d["snooze_press_angle"], False),
                             (-1.25, 1.06, 2.5), (685, 494)), (735, 138))
    draw = ImageDraw.Draw(image)
    draw.text((30, 25), "Two-servo clock actuator", font=font(38, True), fill="#172e3a")
    draw.text((30, 75), "One traveling pusher serves all five controls", font=font(23), fill="#365f6a")
    draw.text((30, 111), "REAR BUTTON 2", font=font(17, True), fill="#365f6a")
    draw.text((735, 111), "SNOOZE LEVER · FRAME DETAIL", font=font(17, True), fill="#365f6a")
    for i, (key, label) in enumerate((("servo", "Two positional servos"), ("arm", "Horn attachments"),
                                     ("carriage", "Printed carriage"), ("snooze", "Snooze lever"))):
        x = 30 + 300*i
        draw.ellipse((x, 663, x+14, 677), fill=COLORS[key])
        draw.text((x+22, 657), label, font=font(20), fill="#2c4651")
    image.save(path)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--openscad", default="openscad")
    parser.add_argument("--export", action="store_true")
    parser.add_argument("--preview", type=Path)
    args = parser.parse_args()
    with tempfile.TemporaryDirectory(prefix="clock-twin-") as tmp:
        scratch = Path(tmp)
        prints = ROOT / "print" if args.export else scratch
        prints.mkdir(exist_ok=True)
        names = PARTS + RAW
        with ThreadPoolExecutor(max_workers=4) as pool:
            files = list(pool.map(
                lambda part: export(args.openscad, part, prints if part in PARTS else scratch), names))
        models = dict(zip(names, map(mesh, files), strict=True))
        for name in PARTS:
            solid = models[name]
            count = len(solid.decompose())
            height = solid.bounding_box()[2]
            print(f"{name:14} solids={count} bed={height:.3f}")
            assert count == 1 and abs(height) < .01, (name, count, height)
        shape_dimensions = evaluate(args.openscad, scratch)
        verify(shape_dimensions, models)
        if args.preview:
            render(shape_dimensions, models, args.preview)


if __name__ == "__main__":
    main()
