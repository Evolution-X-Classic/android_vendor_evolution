#!/usr/bin/env python3
#
# SPDX-FileCopyrightText: Evolution X
# SPDX-License-Identifier: Apache-2.0
#
# Recolors Lineage's charger animation. Needs rsvg-convert, magick and pngcrush.

import shutil
import struct
import subprocess
import zlib
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

HERE = Path(__file__).resolve().parent
LINEAGE = HERE.parents[1] / 'lineage' / 'charger'
OLD_COLOR, NEW_COLOR = '#167c80', '#0060ff'
SIZES = {'mdpi': 160, 'hdpi': 240, 'xhdpi': 320, 'xxhdpi': 480, 'xxxhdpi': 640}


def render(svg, size):
    """Returns the rows of the recolored SVG as RGB bytes."""
    data = svg.read_text().replace(OLD_COLOR, NEW_COLOR).encode()
    png = subprocess.run(
        ['rsvg-convert', '-w', str(size), '-h', str(size)],
        input=data, stdout=subprocess.PIPE, check=True).stdout
    ppm = subprocess.run(
        ['magick', 'png:-', '-depth', '8', 'rgb:-'],
        input=png, stdout=subprocess.PIPE, check=True).stdout
    stride = size * 3
    assert len(ppm) == stride * size
    return [ppm[i:i + stride] for i in range(0, len(ppm), stride)]


def write_png(path, rows, width, frames=None):
    def chunk(kind, data):
        crc = zlib.crc32(kind + data)
        return struct.pack('>I', len(data)) + kind + data + struct.pack('>I', crc)

    tmp = path.with_suffix('.tmp')
    out = b'\x89PNG\r\n\x1a\n'
    out += chunk(b'IHDR', struct.pack('>IIBBBBB', width, len(rows), 8, 2, 0, 0, 0))
    if frames:
        out += chunk(b'tEXt', b'Frames\0' + str(frames).encode())
    out += chunk(b'IDAT', zlib.compress(b''.join(b'\0' + r for r in rows), 9))
    out += chunk(b'IEND', b'')
    tmp.write_bytes(out)
    subprocess.run(['pngcrush', '-q', tmp, path], check=True)
    tmp.unlink()


def generate(density):
    size = SIZES[density]
    out = HERE / density
    out.mkdir(exist_ok=True)
    write_png(out / 'battery_fail.png', render(LINEAGE / 'svg/battery_fail.svg', size), size)
    frames = [render(s, size) for s in sorted((LINEAGE / 'svg').glob('battery_scale_*.svg'))]
    # minui expects the rows of all frames to be interleaved
    rows = [frame[y] for y in range(size) for frame in frames]
    write_png(out / 'battery_scale.png', rows, size, len(frames))
    shutil.copy(LINEAGE / density / 'percent_font.png', out)


with ThreadPoolExecutor() as pool:
    list(pool.map(generate, SIZES))
