"""
create_icons.py - Generates 3ds Max toolbar icon BMP strips for AutoSnapToggle.

3ds Max icon naming convention:
  <Name>_16i.bmp  - 16x16 pixel icons (normal state)
  <Name>_24i.bmp  - 24x24 pixel icons (normal state)
  <Name>_16a.bmp  - 16x16 pixel icons (active/highlighted state) [optional]
  <Name>_24a.bmp  - 24x24 pixel icons (active/highlighted state) [optional]

Each .bmp is a horizontal strip of N icons side by side.
We only need 1 icon (N=1), so width == icon_size.

Run: python create_icons.py
Output files placed in the same directory as this script.
"""

from PIL import Image, ImageDraw
import os, struct

OUTPUT_DIR = os.path.dirname(os.path.abspath(__file__))

# Color palette
BG      = (38, 38, 45)       # Dark slate background
CYAN    = (0, 212, 255)      # Cyan - magnet body
ORANGE  = (255, 140, 0)      # Orange - magnet poles  
WHITE   = (220, 220, 220)    # White - lightning bolt
ACTIVE_BG = (60, 120, 60)    # Green tint for active state

def draw_autosnap_icon(size: int, active: bool = False) -> Image.Image:
    """Draw the AutoSnap icon at the given size (16 or 24)."""
    img = Image.new("RGB", (size, size), ACTIVE_BG if active else BG)
    d = ImageDraw.Draw(img)

    s = size / 16.0  # Scale factor

    def px(x, y):
        return (round(x * s), round(y * s))

    def rect(x1, y1, x2, y2, color):
        d.rectangle([px(x1, y1), (round(x2 * s) - 1, round(y2 * s) - 1)], fill=color)

    # Magnet U-shape - left arm
    rect(1.5, 2,  4.5, 10, CYAN)
    # Magnet U-shape - right arm
    rect(11.5, 2, 14.5, 10, CYAN)
    # Magnet U-shape - bottom bar
    rect(1.5, 10, 14.5, 13, CYAN)
    # Magnet poles (orange tips)
    rect(1.5, 0, 4.5, 2, ORANGE)
    rect(11.5, 0, 14.5, 2, ORANGE)

    # Lightning bolt in center (snap indicator)
    # Draw a simple Z/lightning shape
    bolt = [
        (8, 2), (9, 2), (10, 2),
        (7, 3), (8, 3),
        (8, 4), (9, 4),
        (7, 5), (8, 5), (9, 5),
        (6, 6), (7, 6),
        (7, 7), (8, 7),
    ]
    for (bx, by) in bolt:
        x0, y0 = round(bx * s), round(by * s)
        x1, y1 = round((bx + 1) * s) - 1, round((by + 1) * s) - 1
        d.rectangle([x0, y0, x1, y1], fill=WHITE)

    return img


def save_bmp(img: Image.Image, path: str):
    """Save image as BMP with no color profile issues."""
    img.save(path, format="BMP")
    print(f"  Created: {path}")


def main():
    for size in (16, 24):
        # Normal state
        icon_n = draw_autosnap_icon(size, active=False)
        save_bmp(icon_n, os.path.join(OUTPUT_DIR, f"AutoSnapToggle_{size}i.bmp"))

        # Active/highlighted state (lighter background)
        icon_a = draw_autosnap_icon(size, active=True)
        save_bmp(icon_a, os.path.join(OUTPUT_DIR, f"AutoSnapToggle_{size}a.bmp"))

    print("\nAll icons created successfully!")
    print("Place the .bmp files in:")
    print("  [3dsMax install]/UI_ln/Icons/AutoSnapToggle/")


if __name__ == "__main__":
    main()
