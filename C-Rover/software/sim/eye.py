"""What the camera on the virtual car sees: a lit room with a wooden floor, plain walls and boxes, as JPEG."""
import io

import numpy as np
from PIL import Image

WIDTH, HEIGHT = 480, 270
AHEAD, UP = 0.074, 0.24                 # where the lens is, metres
FOCAL = WIDTH / 2 / np.tan(np.radians(33))      # Camera Module 3: 66 degrees wide
HORIZON = HEIGHT / 2 - FOCAL * np.tan(np.radians(20))       # it looks 20 degrees down
TALL, LOW = 0.9, 0.12                   # height of what the LiDAR sees, and of what it does not
COLUMN = np.arange(WIDTH)
SIDEWAYS = np.arctan((WIDTH / 2 - COLUMN - 0.5) / FOCAL)
ROW = np.arange(HEIGHT)[:, None]


def facing(at, angles, r):
    """How brightly each column's wall is lit: by the way it faces, which its neighbours tell."""
    hit = at + np.where(np.isfinite(r), r, 0)[:, None] * np.stack([np.cos(angles), np.sin(angles)], -1)
    step = np.diff(hit, axis=0, append=hit[-1:])
    back = np.roll(step, 1, 0)
    step = np.where((np.hypot(*step.T) < np.hypot(*back.T))[:, None] & (np.hypot(*step.T) > 0)[:, None], step, back)
    return 0.8 + 0.2 * np.cos(2 * (np.arctan2(step[:, 1], step[:, 0]) - 0.5))


FIRST = int(np.ceil(HORIZON + 0.5))              # the first row that sees the floor
DEPTH = (FOCAL * UP / (ROW[FIRST:] - HORIZON)).astype(np.float32)           # of the floor in each of those rows
THIN = np.clip(DEPTH / FOCAL * 1.5, 0.004, 0.03)                            # a gap is never finer than a pixel
DARK = 1 - 0.3 * np.clip(1.3 - DEPTH / 1.6, 0, 1)
FADE = lambda d: np.clip(1.12 - d / 9, 0.35, 1)
WOOD = np.array([150, 116, 82], np.float32)


def picture(world, pose):
    at = pose[:2] + AHEAD * np.array([np.cos(pose[2]), np.sin(pose[2])])
    origins, angles = np.repeat(at[None], WIDTH, 0), pose[2] + SIDEWAYS
    image = np.full((HEIGHT, WIDTH, 3), (60, 62, 66), np.float32)
    x, y = (at[i] + DEPTH * (f(angles) / np.cos(SIDEWAYS)).astype(np.float32) for i, f in enumerate((np.cos, np.sin)))
    board = np.floor(x / 0.14)                                              # boards 14 cm wide, 1.2 m long
    row = y / 1.2 + board * 0.37
    piece = np.floor(row)
    tint = (1 + 0.07 * np.sin(board * 12.9898 + piece * 78.233)) * FADE(DEPTH)
    tint = np.where((x - board * 0.14 < THIN) | ((row - piece) * 1.2 < THIN), tint * DARK, tint)
    image[FIRST:] = tint[..., None] * WOOD
    for low, height, colour in ((False, TALL, [226, 217, 198]), (True, LOW, [228, 140, 58])):
        r = world.cast(origins, angles, low=low)
        if low:                         # the nearest of everything; only where that is a low thing
            r = np.where(r < walls - 1e-6, r, np.inf)
        else:
            walls = r
        seen = np.nonzero(np.isfinite(r))[0]
        if not len(seen):
            continue
        d = np.maximum(r * np.cos(SIDEWAYS), 0.02)[seen]
        top, bottom = HORIZON - FOCAL * (height - UP) / d, HORIZON + FOCAL * UP / d
        part = image[:, seen]
        part[(ROW > bottom) & (ROW < bottom + 0.05 * FOCAL / d)] *= 0.72    # it stands on the floor, not above it
        rows, cols = np.nonzero((ROW >= top) & (ROW <= bottom))
        foot = (bottom[cols] - rows) / np.maximum(bottom - top, 1)[cols]    # 0 at the floor, 1 at the top
        light = (FADE(d) * facing(at, angles, r)[seen])[cols] * (0.86 + 0.14 * np.clip(foot * 2, 0, 1))
        light = np.where(rows < top[cols] + 2, light * 1.15, light)
        if not low:
            light = np.where(foot < 0.07, light * 0.6, light)               # a skirting board
        part[rows, cols] = (light[:, None] * np.array(colour)).astype(np.float32)
        image[:, seen] = part
    out = io.BytesIO()
    Image.fromarray(np.clip(image, 0, 255).astype(np.uint8)).save(out, 'JPEG', quality=70)
    return out.getvalue()
