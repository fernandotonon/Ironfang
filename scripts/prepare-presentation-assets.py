#!/usr/bin/env python3
"""Prepare small UI derivatives and deterministic terrain surfaces (requires Pillow).

Run after changing concept art. Source images stay intact. These surfaces are purely
visual; roads and scatter never modify navigation or mission conditions.
"""
from pathlib import Path
import argparse
import math
import random
from PIL import Image, ImageDraw, ImageFilter

ROOT = Path(__file__).resolve().parents[1]
ICONS = {
    'goblin_worker': 'Goblin', 'orc_warrior': 'Orc', 'orc_archer': 'Orc Archer',
    'ironhide_ogre': 'Ogre', 'clan_fortress': 'Clan Fortress', 'war_foundry': 'War Foundry',
    'enemy_fortress': 'Bloodmaw Fortress', 'enemy_outpost': 'Bloodmaw Outpost',
    'iron_deposit': 'Iron Deposit', 'watchtower': 'Watchtower', 'gate': 'Bloodmaw Gate',
    'prisoner_cage': 'Prisoner Cage', 'steam_vent': 'Steam Vent', 'ruined_foundry': 'Ruined Foundry',
    'iron_crown': 'Iron Crown', 'rocks_large': 'Large Rocks', 'rocks_small': 'Small Rocks',
    'dead_tree': 'Dead Ironwood tree', 'broken_cart': 'Broken Cart'
}


def derivatives(rendered_icons=None):
    target = ROOT / 'assets/runtime/icons'
    target.mkdir(exist_ok=True)
    for type_id, name in ICONS.items():
        rendered = rendered_icons / f'icon-{type_id}.png' if rendered_icons else None
        if rendered and rendered.exists():
            image = Image.open(rendered)
        elif (target / f'{type_id}.png').exists():
            continue  # Preserve approved model renders on ordinary regeneration.
        else:
            image = Image.open(ROOT / f'assets/source-images/{name}.png')
        image.thumbnail((192, 192), Image.Resampling.LANCZOS)
        image.save(target / f'{type_id}.png', optimize=True)
    for name in ('rukhar', 'grizzle', 'matriarch', 'varkul'):
        image = Image.open(ROOT / f'assets/source-images/portraits/{name}-v1.png').convert('RGB')
        image.thumbnail((512, 512), Image.Resampling.LANCZOS)
        image.save(ROOT / f'assets/runtime/portraits/{name}-v1.jpg', quality=90, optimize=True)
    for name in ('classic_siege', 'm2_stolen_mine', 'm3_hold', 'm5_hammerfall', 'm6_traitors_gate', 'm7_broken_crown', 'epilogue'):
        image = Image.open(ROOT / f'assets/source-images/illustrations/{name}-v1.png').convert('RGB')
        image.thumbnail((1280, 720), Image.Resampling.LANCZOS)
        image.save(ROOT / f'assets/runtime/illustrations/{name}-v1.jpg', quality=88, optimize=True)


def terrain(name, size, paths, seed):
    rng = random.Random(seed)
    edge = 1024
    base = Image.new('RGB', (edge, edge), (67, 63, 53))
    draw = ImageDraw.Draw(base)
    # Soft mineral/ash variation under crisp gravel and cracks.
    for _ in range(420):
        x, y = rng.randrange(edge), rng.randrange(edge)
        r = rng.randrange(12, 100)
        color = rng.choice([(75, 68, 54), (55, 54, 48), (83, 75, 59), (61, 59, 51)])
        draw.ellipse((x-r, y-r, x+r, y+r), fill=color)
    base = base.filter(ImageFilter.GaussianBlur(18))
    draw = ImageDraw.Draw(base)
    for path in paths:
        points = [(int(x / size * edge), int(z / size * edge)) for x, z in path]
        draw.line(points, fill=(84, 74, 56), width=int(edge / size * 2.8), joint='curve')
        draw.line(points, fill=(95, 84, 64), width=int(edge / size * 1.9), joint='curve')
    base = base.filter(ImageFilter.GaussianBlur(3))
    draw = ImageDraw.Draw(base)
    for _ in range(32000):
        x, y = rng.randrange(edge), rng.randrange(edge)
        color = rng.choice([(73, 69, 58), (98, 89, 70), (48, 48, 43)])
        radius = rng.choice([0, 0, 0, 1, 1, 2])
        draw.ellipse((x, y, x+radius, y+radius), fill=color)
    for _ in range(140):
        x, y = rng.randrange(edge), rng.randrange(edge)
        points = [(x, y)]
        for _ in range(rng.randrange(2, 5)):
            x += rng.randrange(-12, 13); y += rng.randrange(3, 14)
            points.append((x, y))
        draw.line(points, fill=(45, 45, 40), width=1)
    base.save(ROOT / f'assets/runtime/environment/{name}.jpg', quality=88, optimize=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--rendered-icons", type=Path, help="Directory produced by ironfang --capture-icons")
    args = parser.parse_args()
    derivatives(args.rendered_icons)
    (ROOT / 'assets/runtime/environment').mkdir(exist_ok=True)
    shadow = Image.new('RGBA', (128, 128))
    pixels = shadow.load()
    for y in range(128):
        for x in range(128):
            radius = math.hypot((x-63.5)/63.5, (y-63.5)/63.5)
            alpha = int(140 * max(0, 1-radius)**1.7)
            pixels[x, y] = (20, 17, 13, alpha)
    shadow.save(ROOT / 'assets/runtime/environment/contact.png')
    terrain('m1_embers', 48, [[(8, 44), (16, 36), (22, 30), (29, 23), (30, 16)], [(24, 26), (31, 26), (38, 22), (42, 10)]], 173)
    terrain('m2_stolen_mine', 64, [[(13, 51), (23, 46), (26, 34), (30, 22), (38, 16), (52, 12)], [(25, 56), (35, 50), (44, 44), (52, 33), (58, 26)]], 271)
    terrain('m4_ashlands', 64, [[(10, 54), (22, 40), (24, 34), (36, 35), (42, 24), (53, 18)], [(36, 35), (48, 32)]], 481)
    terrain('m5_hammerfall', 64, [[(16, 50), (16, 39), (24, 35), (32, 30), (32, 9)]], 581)
    terrain('m6_traitors_gate', 64, [[(20, 51), (32, 40), (32, 30), (32, 16), (46, 7)], [(32, 25), (16, 22)]], 681)
    terrain('m7_broken_crown', 64, [[(24, 49), (32, 40), (32, 20), (32, 7)], [(12, 29), (32, 29), (52, 29)]], 781)
    terrain('m3_hold', 64, [[(32, 62), (32, 54), (32, 38), (32, 26), (32, 6)], [(18, 52), (25, 48), (32, 48), (40, 48), (46, 52)]], 381)


if __name__ == '__main__':
    main()
