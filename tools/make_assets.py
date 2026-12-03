"""Generate placeholder art and page textures.

Placeholders: one PNG per slot in assets/art/art.yaml, written to assets/art/placeholders/<id>.png.
Textures:     assets/textures/parchment.jpg and night.jpg, used as page backgrounds.

Usage: python tools/make_assets.py [--force]
Existing files are kept unless --force is given.
"""

import math
import random
import sys
import textwrap
from pathlib import Path

import yaml
from PIL import Image, ImageChops, ImageDraw, ImageFilter, ImageFont

ROOT = Path(__file__).resolve().parent.parent
ART = ROOT / "assets" / "art"
PLACEHOLDERS = ART / "placeholders"
TEXTURES = ROOT / "assets" / "textures"
FONTS = ROOT / "assets" / "fonts"

GOLD = (169, 131, 47)
PALE_GOLD = (214, 186, 120)
NIGHT_TOP = (16, 18, 32)
NIGHT_BOTTOM = (46, 10, 18)
SILHOUETTE = (8, 6, 10)
MOON = (226, 228, 236)

LONG_SIDE = 1400


def font(name, size):
    return ImageFont.truetype(str(FONTS / name), size)


def vertical_gradient(w, h, top, bottom):
    img = Image.new("RGB", (w, h))
    px = img.load()
    for y in range(h):
        t = y / max(h - 1, 1)
        c = tuple(int(top[i] + (bottom[i] - top[i]) * t) for i in range(3))
        for x in range(w):
            px[x, y] = c
    return img


def draw_moon(img, cx, cy, r):
    glow = Image.new("L", img.size, 0)
    ImageDraw.Draw(glow).ellipse((cx - r * 2, cy - r * 2, cx + r * 2, cy + r * 2), fill=70)
    glow = glow.filter(ImageFilter.GaussianBlur(r * 0.8))
    img.paste(Image.new("RGB", img.size, (120, 130, 170)), mask=glow)
    d = ImageDraw.Draw(img)
    d.ellipse((cx - r, cy - r, cx + r, cy + r), fill=MOON)
    rnd = random.Random(7)
    for _ in range(6):
        a, dist, cr = rnd.random() * math.tau, rnd.random() * r * 0.6, r * (0.08 + rnd.random() * 0.12)
        x, y = cx + math.cos(a) * dist, cy + math.sin(a) * dist
        d.ellipse((x - cr, y - cr, x + cr, y + cr), fill=(200, 202, 214))


def draw_ground(d, w, h, base):
    pts = [(0, h), (0, base)]
    rnd = random.Random(3)
    for i in range(0, w + 40, 40):
        pts.append((i, base - rnd.randint(0, int(h * 0.03))))
    pts += [(w, h)]
    d.polygon(pts, fill=SILHOUETTE)


def motif_wolf(d, w, h):
    base = h * 0.78
    draw_ground(d, w, h, base)
    s = min(w, h) / 600
    cx = w * 0.5
    # A sitting, howling wolf silhouette built from simple polygons.
    body = [(-70, 0), (-60, -80), (-30, -150), (0, -190), (25, -235), (40, -290), (60, -300),
            (70, -280), (62, -250), (55, -215), (45, -180), (50, -120), (60, -40), (75, 0)]
    d.polygon([(cx + x * s, base + y * s) for x, y in body], fill=SILHOUETTE)
    ear = [(30, -275), (38, -320), (48, -285)]
    d.polygon([(cx + x * s, base + y * s) for x, y in ear], fill=SILHOUETTE)
    tail = [(-65, -5), (-120, -10), (-140, -30), (-100, -25), (-60, -30)]
    d.polygon([(cx + x * s, base + y * s) for x, y in tail], fill=SILHOUETTE)


def motif_fang(d, w, h):
    s = min(w, h) / 600
    cx, cy = w * 0.5, h * 0.52
    d.arc((cx - 200 * s, cy - 160 * s, cx + 200 * s, cy + 60 * s), 200, 340, fill=SILHOUETTE, width=int(18 * s))
    for side in (-1, 1):
        x = cx + side * 70 * s
        d.polygon([(x - 26 * s, cy - 40 * s), (x + 26 * s, cy - 40 * s), (x + side * 6 * s, cy + 120 * s)], fill=MOON)
    dx, dy = cx + 75 * s, cy + 170 * s
    d.ellipse((dx - 14 * s, dy - 4 * s, dx + 14 * s, dy + 26 * s), fill=(140, 14, 24))
    d.polygon([(dx - 13 * s, dy + 8 * s), (dx + 13 * s, dy + 8 * s), (dx, dy - 22 * s)], fill=(140, 14, 24))


def motif_bow(d, w, h):
    base = h * 0.8
    draw_ground(d, w, h, base)
    s = min(w, h) / 600
    cx, cy = w * 0.5, base - 150 * s
    d.line((cx - 160 * s, cy, cx + 160 * s, cy), fill=SILHOUETTE, width=int(16 * s))
    d.arc((cx - 40 * s, cy - 170 * s, cx + 260 * s, cy + 170 * s), 120, 240, fill=SILHOUETTE, width=int(14 * s))
    d.line((cx + 56 * s, cy - 147 * s, cx - 10 * s, cy), fill=SILHOUETTE, width=int(4 * s))
    d.line((cx + 56 * s, cy + 147 * s, cx - 10 * s, cy), fill=SILHOUETTE, width=int(4 * s))
    d.polygon([(cx + 170 * s, cy - 14 * s), (cx + 205 * s, cy), (cx + 170 * s, cy + 14 * s)], fill=MOON)


def motif_castle(d, w, h):
    base = h * 0.82
    draw_ground(d, w, h, base)
    s = min(w, h) / 600
    cx = w * 0.5
    for off, tw, th in ((-150, 60, 240), (-60, 90, 330), (60, 70, 280), (150, 55, 200)):
        x0, x1 = cx + (off - tw / 2) * s, cx + (off + tw / 2) * s
        top = base - th * s
        d.rectangle((x0, top, x1, base), fill=SILHOUETTE)
        d.polygon([(x0 - 8 * s, top), (x1 + 8 * s, top), ((x0 + x1) / 2, top - 90 * s)], fill=SILHOUETTE)
        wy = top + 50 * s
        d.rectangle(((x0 + x1) / 2 - 6 * s, wy, (x0 + x1) / 2 + 6 * s, wy + 22 * s), fill=(230, 170, 70))


def motif_figure(d, w, h):
    base = h * 0.84
    draw_ground(d, w, h, base)
    s = min(w, h) / 600
    cx = w * 0.5
    d.polygon([(cx - 110 * s, base), (cx - 40 * s, base - 260 * s), (cx + 40 * s, base - 260 * s), (cx + 110 * s, base)], fill=SILHOUETTE)
    d.ellipse((cx - 42 * s, base - 345 * s, cx + 42 * s, base - 255 * s), fill=SILHOUETTE)
    d.polygon([(cx - 60 * s, base - 280 * s), (cx - 120 * s, base - 200 * s), (cx - 40 * s, base - 240 * s)], fill=SILHOUETTE)
    d.polygon([(cx + 60 * s, base - 280 * s), (cx + 120 * s, base - 200 * s), (cx + 40 * s, base - 240 * s)], fill=SILHOUETTE)
    for ex in (-14, 14):
        d.ellipse((cx + (ex - 4) * s, base - 305 * s, cx + (ex + 4) * s, base - 298 * s), fill=(200, 30, 40))


def motif_moon(d, w, h):
    base = h * 0.86
    draw_ground(d, w, h, base)
    s = min(w, h) / 600
    rnd = random.Random(11)
    for i in range(7):
        x = w * (0.05 + i * 0.15) + rnd.randint(-20, 20)
        th = (120 + rnd.randint(0, 160)) * s
        d.polygon([(x - 30 * s, base), (x, base - th), (x + 30 * s, base)], fill=SILHOUETTE)


def motif_eye(d, w, h):
    s = min(w, h) / 600
    cx, cy = w * 0.42, h * 0.55
    rx, ry = 190 * s, 95 * s
    # Almond eye: two arcs closed into a lens, with an iris and a slit pupil.
    top = [(cx + rx * math.cos(a), cy - ry * math.sin(a) * 1.0) for a in [i * math.pi / 40 for i in range(41)]]
    bottom = [(cx - rx * math.cos(a), cy + ry * math.sin(a)) for a in [i * math.pi / 40 for i in range(41)]]
    d.polygon(top + bottom, fill=SILHOUETTE)
    d.ellipse((cx - 70 * s, cy - 70 * s, cx + 70 * s, cy + 70 * s), fill=(110, 80, 150))
    d.ellipse((cx - 12 * s, cy - 62 * s, cx + 12 * s, cy + 62 * s), fill=SILHOUETTE)
    d.ellipse((cx + 22 * s, cy - 40 * s, cx + 36 * s, cy - 26 * s), fill=MOON)


MOTIFS = {"eye": motif_eye, "wolf": motif_wolf, "fang": motif_fang, "bow": motif_bow, "castle": motif_castle,
          "figure": motif_figure, "moon": motif_moon}


def size_for(aspect):
    aw, ah = (float(v) for v in aspect.split(":"))
    if aw >= ah:
        return LONG_SIDE, int(LONG_SIDE * ah / aw)
    return int(LONG_SIDE * aw / ah), LONG_SIDE


def make_placeholder(slot, out):
    w, h = size_for(slot["aspect"])
    img = vertical_gradient(w, h, NIGHT_TOP, NIGHT_BOTTOM)
    m = min(w, h)
    moon_y = h * 0.3 if slot["motif"] != "fang" else h * 0.25
    draw_moon(img, int(w * 0.68), int(moon_y), int(m * 0.13))
    d = ImageDraw.Draw(img)
    MOTIFS.get(slot["motif"], motif_moon)(d, w, h)

    # Double gold frame.
    pad = int(m * 0.03)
    d.rectangle((pad, pad, w - pad, h - pad), outline=GOLD, width=max(2, m // 220))
    pad2 = pad + max(6, m // 70)
    d.rectangle((pad2, pad2, w - pad2, h - pad2), outline=GOLD, width=1)

    # Labels.
    label = font("cinzel-700-normal.ttf", max(14, m // 22))
    small = font("eb-garamond-400-italic.ttf", max(12, m // 34))
    tag = font("cinzel-400-normal.ttf", max(10, m // 40))
    x = pad2 + m // 30
    y = int(h * slot["label_y"]) if "label_y" in slot else pad2 + m // 30
    d.text((x, y), "ART PLACEHOLDER", font=tag, fill=PALE_GOLD)
    y += int(tag.size * 1.6)
    d.text((x, y), slot["title"], font=label, fill=(240, 232, 214))
    y += int(label.size * 1.5)
    chars = max(20, int((w * 0.55) / (small.size * 0.45)))
    for line in textwrap.wrap(slot["brief"], chars)[:6]:
        d.text((x, y), line, font=small, fill=(200, 192, 176))
        y += int(small.size * 1.3)
    y += int(small.size * 0.6)
    d.text((x, y), f"assets/art/{slot['id']}.png", font=tag, fill=PALE_GOLD)
    img.save(out, optimize=True)


def make_parchment(out, w=1275, h=1650):
    rnd = random.Random(42)
    base = Image.new("RGB", (w, h), (240, 228, 200))
    noise = Image.effect_noise((w, h), 22).convert("L")
    grain = Image.merge("RGB", [noise] * 3)
    base = Image.blend(base, ImageChops.multiply(base, grain), 0.10)

    stains = Image.new("L", (w, h), 0)
    sd = ImageDraw.Draw(stains)
    for _ in range(18):
        x, y, r = rnd.randint(0, w), rnd.randint(0, h), rnd.randint(60, 260)
        sd.ellipse((x - r, y - r, x + r, y + r), fill=rnd.randint(10, 32))
    stains = stains.filter(ImageFilter.GaussianBlur(90))
    base.paste(Image.new("RGB", (w, h), (196, 168, 118)), mask=stains)

    vignette = Image.new("L", (w, h), 0)
    ImageDraw.Draw(vignette).rectangle((0, 0, w, h), outline=150, width=70)
    vignette = vignette.filter(ImageFilter.GaussianBlur(110))
    base.paste(Image.new("RGB", (w, h), (170, 132, 84)), mask=vignette)
    base.save(out, quality=82)


def make_night(out, w=1275, h=1650):
    base = vertical_gradient(w, h, (14, 13, 22), (30, 9, 14))
    noise = Image.effect_noise((w, h), 30).convert("L")
    base = Image.blend(base, Image.merge("RGB", [noise] * 3), 0.035)
    vignette = Image.new("L", (w, h), 0)
    ImageDraw.Draw(vignette).rectangle((0, 0, w, h), outline=200, width=120)
    vignette = vignette.filter(ImageFilter.GaussianBlur(140))
    base.paste(Image.new("RGB", (w, h), (4, 3, 6)), mask=vignette)
    base.save(out, quality=85)


def main():
    force = "--force" in sys.argv
    PLACEHOLDERS.mkdir(parents=True, exist_ok=True)
    TEXTURES.mkdir(parents=True, exist_ok=True)
    slots = yaml.safe_load((ART / "art.yaml").read_text(encoding="utf-8"))["slots"]
    made = 0
    for slot in slots:
        out = PLACEHOLDERS / f"{slot['id']}.png"
        if force or not out.exists():
            make_placeholder(slot, out)
            made += 1
    for name, fn in (("parchment.jpg", make_parchment), ("night.jpg", make_night)):
        out = TEXTURES / name
        if force or not out.exists():
            fn(out)
            made += 1
    print(f"make_assets: {made} file(s) generated")


if __name__ == "__main__":
    main()
