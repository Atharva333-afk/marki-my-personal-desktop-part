#!/usr/bin/env python3
"""Render the printable parts and check the assembled clock actuator with mesh booleans."""

import argparse
from concurrent.futures import ThreadPoolExecutor
from dataclasses import dataclass
import itertools
import json
from math import cos, sin, radians
from pathlib import Path
import re
import struct
import subprocess
from tempfile import TemporaryDirectory

import manifold3d as mf
import numpy as np


ROOT = Path(__file__).resolve().parents[1]
SOURCE = ROOT / "clock_actuator_mount.scad"
PROXIES = ROOT / "verification" / "geometry_checks.scad"
PARTS = (
    "cradle", "rear_guide", "rear_upper", "rear_lower", "rear_keeper",
    "top_guide", "top_carrier", "top_keeper", "plunger", "roller",
    "servo_cover", "clock_fit", "servo_fit", "slide_fit",
)
ASSETS = ("clock", "servo", "cover", "horn", "axle", "tip")
OVERLAP_LIMIT = 0.015  # mm³; ignore numerical residue at coincident CAD faces.


def command(openscad, source, output, **defines):
    args = [openscad, "--hardwarnings"]
    if output.suffix == ".stl":
        args += ["--export-format", "binstl"]
    for name, value in defines.items():
        args += ["-D", f"{name}={json.dumps(value)}"]
    args += ["-o", str(output), str(source)]
    result = subprocess.run(args, text=True, capture_output=True, timeout=180)
    if result.returncode or re.search(r"(?:WARNING|ERROR):", result.stderr):
        raise RuntimeError(f"OpenSCAD export failed for {output.name}:\n{result.stderr}")


def read_solid(path):
    raw = path.read_bytes()
    count = struct.unpack_from("<I", raw, 80)[0]
    if not count or len(raw) != 84 + 50 * count:
        raise ValueError(f"{path.name}: invalid binary STL")
    dtype = np.dtype([("normal", "<f4", (3,)), ("points", "<f4", (3, 3)), ("attr", "<u2")])
    points = np.frombuffer(raw, dtype=dtype, offset=84)["points"].reshape(-1, 3)
    vertices, indices = np.unique(points, axis=0, return_inverse=True)
    mesh = mf.Mesh(np.asarray(vertices, dtype=np.float32), indices.reshape(-1, 3).astype(np.uint32))
    solid = mf.Manifold(mesh)
    if solid.status() != mf.Error.NoError or solid.num_tri() == 0:
        raise ValueError(f"{path.name}: mesh failed manifold validation ({solid.status()})")
    if solid.volume() <= 0:
        raise ValueError(f"{path.name}: expected positive volume")
    return solid


def translate(mesh, xyz):
    return mesh.translate(tuple(float(x) for x in xyz))


def transform(mesh, matrix, offset=(0, 0, 0)):
    return mesh.transform(np.column_stack((matrix, offset)))


def offset_z(mesh, z):
    return translate(mesh, (0, 0, z))


def volume_overlap(a, b):
    a0, a1 = np.asarray(a.bounding_box()).reshape(2, 3)
    b0, b1 = np.asarray(b.bounding_box()).reshape(2, 3)
    if np.any(np.minimum(a1, b1) - np.maximum(a0, b0) < 0.0001):
        return 0.0
    return abs((a ^ b).volume())


TOP_ROT = ((-1, 0, 0), (0, 0, 1), (0, 1, 0))
FLIP_Z = ((1, 0, 0), (0, -1, 0), (0, 0, -1))
TURN_Z = ((-1, 0, 0), (0, -1, 0), (0, 0, 1))


@dataclass(frozen=True)
class Piece:
    name: str
    kind: str
    solid: object


class Assembly:
    def __init__(self, dims, raw):
        self.d = dims
        self.m = raw
        self.m["cradle"] = offset_z(raw["cradle"], -dims["front_lip"])
        for name in ("rear_guide", "top_guide"):
            self.m[name] = offset_z(raw[name], dims["guide_front"])
        for name in ("rear_keeper", "top_keeper"):
            self.m[name] = offset_z(raw[name], dims["keeper_z"])
        for name in ("rear_upper", "rear_lower", "top_carrier"):
            self.m[name] = offset_z(raw[name], -dims["carrier_t"])
        self.m["plunger"] = transform(raw["plunger"], FLIP_Z, (0, 0, dims["thumb_z"]))

    def placement(self, mesh, index):
        if index == 4:
            return transform(mesh, TOP_ROT, self.d["top_origin"])
        return translate(mesh, self.d["rear_origin"])

    def bank(self, index):
        return (1, 0) if index == 4 else (1 if index % 2 == 0 else -1, self.d["rear_positions"][index])

    def servo_pose(self, mesh, sign, x):
        return transform(mesh, ((sign, 0, 0), (0, 0, -sign), (0, 1, 0)),
                         (x, sign*self.d["flange_y"], 0))

    def stationary(self):
        m = self.m
        parts = [Piece("cradle", "cradle", m["cradle"]), Piece("clock", "clock", m["clock"])]
        parts += [Piece(name, "guide" if name.endswith("guide") else "keeper",
                        self.placement(m[name], index))
                  for name, index in (("rear_guide", 0), ("rear_keeper", 0),
                                      ("top_guide", 4), ("top_keeper", 4))]
        for name, index, sign in (("rear_upper", 0, 1), ("rear_lower", 1, -1), ("top_carrier", 4, 1)):
            parts.append(Piece(name, "carrier", self.placement(self.servo_pose(m[name], sign, 0), index)))
        for i in range(5):
            for name in ("servo", "cover"):
                placed = self.placement(self.servo_pose(m[name], *self.bank(i)), i)
                parts.append(Piece(f"{name}{i+1}", name, placed))
        return parts

    def travel(self, angle):
        return max(0, self.d["horn_radius"] * (sin(radians(angle)) - sin(radians(self.d["touch"]))))

    def moving(self, index, angle, manual=None):
        d, m = self.d, self.m
        sign, x = self.bank(index)
        travel = min(d["stop"], self.travel(angle)) if manual is None else manual
        pieces = []
        for kind in ("plunger", "tip"):
            mesh = m[kind] if sign == 1 else transform(m[kind], TURN_Z)
            mesh = self.placement(translate(mesh, (x, 0, -travel)), index)
            pieces.append(Piece(f"{kind}{index+1}", kind, mesh))

        c, s = cos(radians(angle)), sin(radians(angle))
        for kind in ("horn", "roller", "axle"):
            mesh = m[kind]
            if kind == "roller":
                mesh = translate(mesh, (d["horn_radius"], 0, d["roller_start_w"]))
            mesh = transform(mesh, ((c, s, 0), (-s, c, 0), (0, 0, 1)), (d["shaft_u"], d["shaft_v"], 0))
            mesh = self.placement(self.servo_pose(mesh, sign, x), index)
            pieces.append(Piece(f"{kind}{index+1}", kind, mesh))
        return pieces


def check_motion(a):
    d = a.d
    report = []
    collisions = []
    stationary = a.stationary()
    rest = [a.moving(i, d["rest"]) for i in range(5)]

    def check(left, right, context):
        amount = volume_overlap(left.solid, right.solid)
        if amount > OVERLAP_LIMIT:
            collisions.append((context, left.name, right.name, amount))

    for left, right in itertools.combinations(stationary, 2):
        check(left, right, "mounting")
    # Check the cassette at both ends of both alignment axes, as mounted on the same cradle.
    rear_fixed_names = {"rear_guide", "rear_keeper", "rear_upper", "rear_lower"}
    rear_fixed_names |= {f"{kind}{i}" for kind in ("servo", "cover") for i in range(1, 5)}
    other_fixed = [p for p in stationary if p.name not in rear_fixed_names]
    floor_y = -d["frame_y"] - 1.2
    for x_sign, y_sign in itertools.product((-1, 1), repeat=2):
        change = (x_sign*d["rear_x_adjust"] - d["rear_origin"][0],
                  d["rear_bolt_y"] + y_sign*d["rear_y_adjust"] - d["rear_origin"][1], 0)
        for original in stationary:
            if original.name in rear_fixed_names:
                shifted = Piece(original.name, original.kind, translate(original.solid, change))
                for other in other_fixed:
                    check(shifted, other, f"alignment slot corner ({x_sign}, {y_sign})")
                if shifted.solid.bounding_box()[1] < floor_y:
                    raise ValueError(f"Alignment adjustment puts {shifted.name} below the feet")

    extraction_steps = (0.5, 2, 4, 8, 14, 22, 32, 45, 65, 85)
    rear_cassette = [p for p in stationary if p.name in rear_fixed_names]
    rear_cassette += [part for parts in rest[:4] for part in parts]
    top_and_cradle = [p for p in other_fixed if p.name != "clock"] + rest[4]
    clock = next(p for p in stationary if p.name == "clock")
    for distance in extraction_steps:
        for p in rear_cassette:
            shifted = Piece(p.name, p.kind, offset_z(p.solid, distance))
            for other in top_and_cradle + [clock]:
                check(shifted, other, f"cassette removal at {distance:g} mm")
        shifted_clock = Piece("clock", "clock", offset_z(clock.solid, distance))
        for other in top_and_cradle:
            check(shifted_clock, other, f"clock removal at {distance:g} mm")

    num_servo, num_manual = 0, 0
    for i in range(5):
        others = [p for j, parts in enumerate(rest) if j != i for p in parts]
        states = [(float(angle), None) for angle in range(d["rest"], d["end"] + 1)]
        states += [(d["rest"], float(stroke)) for stroke in np.linspace(0, d["stop"], 9)]
        for angle, stroke in states:
            parts = a.moving(i, angle, stroke)
            context = f"button {i+1} at {angle:.0f}°" if stroke is None else f"manual button {i+1} at {stroke:.3f} mm"
            for p, q in itertools.product(parts, stationary + others):
                check(p, q, context)
            # The tip screw intentionally engages its own plunger. The hub, axle,
            # and roller also touch each other, so check those against the plunger and tip.
            for p, q in itertools.product(parts[:2], parts[2:]):
                check(p, q, context)
            if stroke is None:
                num_servo += 1
            else:
                num_manual += 1

        # Confirm that the hard stop is functional rather than just free travel:
        # at the limit the plunger clears the fixed guide, and beyond it the flange hits.
        guide = next(p for p in stationary if p.name == ("top_guide" if i == 4 else "rear_guide"))
        past_stop = a.moving(i, d["rest"], d["stop"] + 0.15)[0]
        if volume_overlap(past_stop.solid, guide.solid) <= OVERLAP_LIMIT:
            raise ValueError(f"Button {i+1}: the overtravel stop does not engage")

    pair_angles = (d["touch"], d["press"], d["end"])
    both_active = [[a.moving(i, angle) for angle in pair_angles] for i in range(5)]
    num_pairs = 0
    for i, j in itertools.combinations(range(5), 2):
        for first, second in itertools.product(both_active[i], both_active[j]):
            for left, right in itertools.product(first, second):
                check(left, right, f"simultaneous buttons {i+1} and {j+1}")
            num_pairs += 1

    if collisions:
        distinct = {}
        for context, left, right, amount in collisions:
            prior = distinct.get((left, right), ("", 0))
            if amount > prior[1]:
                distinct[left, right] = (context, amount)
        for (left, right), (context, amount) in distinct.items():
            print(f"  {context}: {left} intersects {right} by {amount:.4f} mm³")
        raise ValueError(f"{len(collisions)} overlap(s) above the mesh tolerance")

    samples = np.linspace(d["touch"], d["end"], 1701)
    strokes = [a.travel(angle) for angle in samples]
    assert a.travel(d["rest"]) == 0 and d["gap"] > 0
    assert all(prev < following for prev, following in itertools.pairwise(strokes))
    assert 0 < a.travel(d["press"]) - d["gap"]
    assert strokes[-1] < d["stop"]
    assert all(abs(d["shaft_u"] + d["horn_radius"]*cos(radians(angle))) + d["roller_d"]/2
               < d["wing_width"]/2 for angle in samples)
    assert d["spring_id"] > d["slider_d"] and d["spring_len"] - d["stop"] >= 4.6
    assert d["thumb_z"] - d["stop"] - d["pad_t"] > d["seat_hi"]
    assert d["pad_w"] < min(np.diff(d["rear_positions"]))
    report += [
        f"No unintended solid overlaps in the installed model, four alignment slot corners, {num_servo} single-servo poses, {num_manual} manual poses, and {num_pairs} two-button poses.",
        f"The cassette and clock each clear the installed parts at {len(extraction_steps)} sampled positions along their removal paths.",
        "Each of the five stops engages when the corresponding model plunger is moved past its limit.",
        f"Servo drive travel is {a.travel(d['press']):.3f} mm at {d['press']}° and {a.travel(d['end']):.3f} mm at {d['end']}°.",
        f"The model leaves {d['gap']:.2f} mm at release and predicts {a.travel(d['press'])-d['gap']:.3f} mm of net press at the nominal touch point.",
        f"Manual stop: {d['stop']:.2f} mm. Spring space remaining at the stop: {d['spring_len']-d['stop']:.2f} mm.",
    ]
    return report


def load_dials(path):
    source = path.read_text()
    return {key: json.loads(value) for key, value in re.findall(
        r"(\w+) = (\[[^]]*\]|-?[\d.]+)", source)}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--openscad", default="openscad")
    parser.add_argument("--jobs", default=3, type=int)
    parser.add_argument("--reuse-prints", action="store_true")
    parser.add_argument("--report", type=Path)
    parser.add_argument("--preview", type=Path)
    args = parser.parse_args()
    out = ROOT / "stl-v3"
    out.mkdir(exist_ok=True)
    with TemporaryDirectory(prefix="clock_verify_") as tmp:
        tmp = Path(tmp)
        with ThreadPoolExecutor(args.jobs) as pool:
            jobs = [pool.submit(command, args.openscad, PROXIES, tmp / "dims.echo",
                                part="verify", probe="dimensions")]
            for name in ASSETS:
                jobs.append(pool.submit(command, args.openscad, PROXIES, tmp / f"{name}.stl",
                                        part="verify", probe=name))
            if not args.reuse_prints:
                for name in PARTS:
                    jobs.append(pool.submit(command, args.openscad, SOURCE, out / f"{name}.stl", part=name))
            for job in jobs:
                job.result()
        exported = {name: read_solid(out / f"{name}.stl") for name in PARTS}
        for name, mesh in exported.items():
            if len(mesh.decompose()) != 1 or abs(mesh.bounding_box()[2]) > 0.002:
                raise ValueError(f"{name}: mesh is disconnected or off the build plane")
        print(f"{len(PARTS)} printed parts are single manifold solids on the build plane.", flush=True)
        dials = load_dials(tmp / "dims.echo")
        assets = {name: read_solid(tmp / f"{name}.stl") for name in ASSETS}
        assembly = Assembly(dials, exported | assets)
        report = check_motion(assembly)
        if args.preview:
            from render_preview import render_preview
            render_preview(assembly, args.preview)
        result = "\n".join([
            "# Clock actuator geometry verification", "",
            f"- {len(PARTS)} STL exports are connected manifold solids on their build planes.",
            *[f"- {line}" for line in report],
            "",
            "These are CAD checks against the assumed clock and servo geometry.",
            "They do not measure fit, friction, switch travel, or force on the real hardware.",
            "",
        ])
        print(result, end="")
        if args.report:
            args.report.write_text(result)


if __name__ == "__main__":
    main()
