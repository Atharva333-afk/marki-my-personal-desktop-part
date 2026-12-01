"""Render the indexed clock attachment from the same meshes used in verification."""
from types import SimpleNamespace

from PIL import Image, ImageDraw

from render_preview import COLORS, font, render_scene


def render_selector(model, ratchet, path):
    from verify_one_servo import lift
    COLORS.update({
        "base": (37, 116, 120), "clock": (61, 70, 86), "guide": (48, 148, 147),
        "mount": (84, 140, 163), "servo": (57, 76, 108), "yoke": (73, 133, 174),
        "rotor": (151, 157, 167), "pusher": (246, 167, 63),
        "driver": (62, 137, 164), "pawl": (213, 138, 56),
        "tip1": (221, 231, 235), "tip2": (221, 231, 235), "tip3": (221, 231, 235),
        "tip4": (221, 231, 235), "tip5": (221, 231, 235),
        "marked": (230, 156, 66),
    })

    def pieces(items):
        return [SimpleNamespace(solid=p.shape, kind="marked" if p.name in {"dial","ratchet","detent","cam 3"} else p.group)
                for p in items]

    d = model.d
    fixed = model.fixed()
    idle = model.moving(0, 180, 0)
    q = d["press_q"]
    pressed = model.moving(q, 180, ratchet.deflection(q,180,lift(d,q)))
    detail = [p for p in fixed if p.name not in {"cradle", "clock", "top base", "top keeper"}]
    detail += [p for p in pressed if not p.name.startswith("top")]
    full = render_scene(pieces(fixed+idle), (-1.13, 0.8, 2.65), (782, 630))
    close = render_scene(pieces(detail), (1.3, 0.96, 2.4), (562, 630))
    frame = Image.new("RGB", (1440, 842), "#f5f8f9")
    frame.paste(full, (30,150))
    frame.paste(close, (842,150))
    draw = ImageDraw.Draw(frame)
    draw.text((30,28), "One-servo clock attachment", font=font(43, True), fill="#172e3a")
    draw.text((32,86), "An indexed drum selects four rear buttons or snooze", font=font(24), fill="#3a5965")
    draw.text((32,120), "INSTALLED · RELEASED", font=font(17, True), fill="#365f6a")
    draw.text((844,120), "SELECTOR · REAR BUTTON 3 PRESSED", font=font(17, True), fill="#365f6a")
    for i,(key, label) in enumerate((("servo","Single servo"),("marked","Selector and dial"),
                                     ("pusher","Manual pushers"),("yoke","Sliding drum support"))):
        x = 32+i*295
        draw.ellipse((x,803,x+15,818), fill=COLORS[key])
        draw.text((x+23,798), label, font=font(20), fill="#2c4651")
    frame.save(path)
