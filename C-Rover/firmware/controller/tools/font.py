"""Writes controller/font.h: the letters of the screen, drawn from a TrueType font.

    python3 tools/font.py [/path/to/DejaVuSans-Bold.ttf]"""
import sys
from pathlib import Path

from PIL import Image, ImageDraw, ImageFont

LETTERS = ''.join(chr(c) for c in range(32, 127)) + 'ÇĞİÖŞÜçğıöşü°'
SIZES = {'SMALL': 13, 'MIDDLE': 17, 'LARGE': 26}
source = sys.argv[1] if len(sys.argv) > 1 else '/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf'
out = ['/* Written by tools/font.py from DejaVu Sans Bold (Bitstream Vera licence, https://dejavu-fonts.github.io/License.html).',
       ' * Four bits per point. */', '#pragma once', '#include <stdint.h>', '',
       'struct Glyph { uint16_t code; uint8_t width, height, advance; int8_t x, y; uint16_t data; };',
       'struct Font { const Glyph *glyph; int count; const uint8_t *data; };', '']
for name, size in SIZES.items():
    font = ImageFont.truetype(source, size)
    top = font.getbbox('H')[1]
    data, glyphs = [], []
    for c in LETTERS:
        x0, y0, x1, y1 = font.getbbox(c)
        w, h = max(x1 - x0, 0), max(y1 - y0, 0)
        glyphs.append(f'{{{ord(c)},{w},{h},{round(font.getlength(c))},{x0},{y0 - top},{len(data)}}}')
        image = Image.new('L', (max(w, 1), max(h, 1)))
        ImageDraw.Draw(image).text((-x0, -y0), c, 255, font)
        points = [v // 17 for v in image.tobytes()][:w * h]
        points += [0] * (len(points) % 2)
        data += [a << 4 | b for a, b in zip(points[::2], points[1::2])]
    rows = [','.join(map(str, data[i:i + 40])) for i in range(0, len(data), 40)]
    out += [f'static const uint8_t {name}_DATA[] = {{', *(r + ',' for r in rows), '};',
            f'static const Glyph {name}_GLYPHS[] = {{', *(','.join(glyphs[i:i + 8]) + ',' for i in range(0, len(glyphs), 8)), '};',
            f'static const Font {name} = {{ {name}_GLYPHS, {len(glyphs)}, {name}_DATA }};', '']
(Path(__file__).resolve().parent.parent / 'controller' / 'font.h').write_text('\n'.join(out))
