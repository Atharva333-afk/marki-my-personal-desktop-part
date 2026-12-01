"""Render a labelled isometric preview from the verified assembly meshes."""

from pathlib import Path

import numpy as np
from PIL import Image, ImageDraw, ImageFont


COLORS = {
    "cradle": (28, 104, 112),
    "guide": (48, 144, 148),
    "keeper": (89, 177, 171),
    "carrier": (76, 134, 176),
    "servo": (45, 73, 107),
    "cover": (45, 71, 83),
    "clock": (55, 62, 76),
    "plunger": (246, 167, 63),
    "roller": (255, 197, 94),
    "tip": (224, 231, 233),
    "axle": (190, 201, 210),
    "horn": (235, 227, 202),
}


def unit(v):
    return v / np.linalg.norm(v)


def render_scene(parts, direction, size):
    width, height = size
    camera = unit(np.array(direction, dtype=float))
    right = unit(np.cross((0, 1, 0), camera))
    up = unit(np.cross(camera, right))
    projection = np.array((right, -up, camera)).T
    light = unit(np.array((-0.65, 1.1, 1.45)))
    geometry = []
    for part in parts:
        mesh = part.solid.to_mesh()
        world = mesh.vert_properties[:, :3]
        geometry.append((world, world @ projection, mesh.tri_verts, COLORS[part.kind]))
    points = np.concatenate([item[1] for item in geometry])
    lo, hi = points.min(axis=0), points.max(axis=0)
    scale = min((width - 36) / (hi[0] - lo[0]), (height - 26) / (hi[1] - lo[1]))
    center = np.array((width, height)) / 2 - scale * (hi[:2] + lo[:2]) / 2
    canvas = np.empty((height, width, 3), dtype=np.uint8)
    canvas[:] = (234, 240, 242)
    depth = np.full((height, width), -np.inf)
    for world, projected, faces, rgb in geometry:
        xy = projected[:, :2] * scale + center
        for tri in faces:
            p, q, r = world[tri]
            normal = np.cross(q - p, r - p)
            norm = np.linalg.norm(normal)
            if norm < 1e-9 or normal @ camera <= 0:
                continue
            a, b, c = xy[tri]
            lower = np.maximum(0, np.floor(np.min((a, b, c), axis=0))).astype(int)
            upper = np.minimum((width-1, height-1), np.ceil(np.max((a, b, c), axis=0))).astype(int)
            xs = np.arange(lower[0], upper[0]+1) + 0.5
            ys = np.arange(lower[1], upper[1]+1) + 0.5
            dx, dy = xs[None, :] - a[0], ys[:, None] - a[1]
            v, w = b-a, c-a
            denominator = v[0]*w[1] - v[1]*w[0]
            if abs(denominator) < 1e-8:
                continue
            u0 = (dx*w[1] - dy*w[0]) / denominator
            u1 = (v[0]*dy - v[1]*dx) / denominator
            inside = (u0 >= -1e-6) & (u1 >= -1e-6) & (u0 + u1 <= 1.000001)
            az, bz, cz = projected[tri, 2]
            z = az + u0*(bz-az) + u1*(cz-az)
            yslice, xslice = slice(lower[1], upper[1]+1), slice(lower[0], upper[0]+1)
            tiles = depth[yslice, xslice]
            visible = inside & (z > tiles)
            if np.any(visible):
                shade = 0.61 + 0.39*max(0, (normal/norm) @ light)
                color = np.asarray(rgb)*shade
                canvas[yslice, xslice][visible] = color
                tiles[visible] = z[visible]
    return Image.fromarray(canvas)


def font(size, bold=False):
    mac = Path("/System/Library/Fonts/Supplemental") / ("Arial Bold.ttf" if bold else "Arial.ttf")
    return ImageFont.truetype(str(mac), size) if mac.exists() else ImageFont.load_default(size=size)


def render_preview(assembly, path):
    still = assembly.stationary()
    all_parts = still + [p for i in range(5) for p in assembly.moving(i, assembly.d["rest"])]
    top = [p for p in still if p.name in ("top_guide", "top_keeper", "top_carrier", "servo5")]
    top += assembly.moving(4, assembly.d["press"])
    full = render_scene(all_parts, (1.15, 0.72, 2.8), (865, 718))
    detail = render_scene(top, (-2.1, 1.35, 1.95), (530, 718))
    preview = Image.new("RGB", (1495, 940), "#f5f8f9")
    preview.paste(full, (36, 152))
    preview.paste(detail, (925, 152))
    draw = ImageDraw.Draw(preview)
    draw.text((36, 28), "Clock servo attachment", font=font(43, True), fill="#172e3a")
    draw.text((38, 86), "Four rear controls and a separate snooze actuator", font=font(24), fill="#3a5965")
    draw.text((38, 121), "ASSEMBLED · REAR VIEW", font=font(17, True), fill="#365f6a")
    draw.text((925, 121), "SINGLE CHANNEL · PRESS POSITION", font=font(17, True), fill="#365f6a")
    labels = (("plunger", "Manual thumb pads"), ("carrier", "Servo carriers"),
              ("guide", "Guide and travel stops"), ("cover", "Servo covers"))
    x = 38
    for color, label in labels:
        draw.ellipse((x, 895, x+14, 909), fill=COLORS[color])
        draw.text((x+23, 889), label, font=font(21), fill="#2c4651")
        x += 270
    preview.save(path)
