"""What the camera on the virtual car sees: walls and boxes in plain colours, as JPEG."""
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


def picture(world, pose):
    at = pose[:2] + AHEAD * np.array([np.cos(pose[2]), np.sin(pose[2])])
    origins, angles = np.repeat(at[None], WIDTH, 0), pose[2] + SIDEWAYS
    image = np.zeros((HEIGHT, WIDTH, 3))
    depth = FOCAL * UP / np.maximum(ROW - HORIZON, 1e-3)                    # of the floor in each row
    along = depth[:, :, None] / np.cos(SIDEWAYS)[None, :, None] * np.stack([np.cos(angles), np.sin(angles)], -1)[None]
    tiles = (np.floor((at + along) / 0.5).astype(int).sum(-1) % 2)[..., None]
    fade = lambda d: np.clip(1.15 - d / 7, 0.25, 1)[..., None]
    image[:] = np.where(ROW[..., None] > HORIZON, (np.array([96, 84, 74]) + 14 * tiles) * fade(depth), [40, 42, 52])
    for low, height, colour in ((False, TALL, [150, 140, 175]), (True, LOW, [214, 158, 46])):
        r = world.cast(origins, angles, low=low)
        if low:                         # the nearest of everything; only where that is a low thing
            r = np.where(r < walls - 1e-6, r, np.inf)
        else:
            walls = r
        d = np.maximum(r * np.cos(SIDEWAYS), 0.02)
        top, bottom = HORIZON - FOCAL * (height - UP) / d, HORIZON + FOCAL * UP / d
        inside = np.isfinite(r)[None] & (ROW >= top[None]) & (ROW <= bottom[None])
        shade = (np.array(colour) * fade(d))[None] * np.where(ROW[..., None] < top[None, :, None] + 2, 1.25, 1)
        image = np.where(inside[..., None], shade, image)
    out = io.BytesIO()
    Image.fromarray(np.clip(image, 0, 255).astype(np.uint8)).save(out, 'JPEG', quality=70)
    return out.getvalue()
