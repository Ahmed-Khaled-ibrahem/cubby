#!/usr/bin/env python3
"""Turns plain phone screenshots into store screenshots with a caption.

Reads screenshots/raw/<language>/<name>.png and writes
screenshots/<store>/<language>/<name>.png. Needs Google Chrome, which also takes
care of drawing Arabic correctly.
"""

import html
import subprocess
import tempfile
from pathlib import Path

CHROME = "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
FOLDER = Path(__file__).resolve().parent.parent / "screenshots"
SIZES = {"google-play": (1080, 1920), "app-store": (1320, 2868)}

# The phone's own status bar and navigation bar, as parts of the height.
CROP_TOP = 0.04
CROP_BOTTOM = 0.025

CAPTIONS = {
    "1-solve": ("Solve your cube, move by move", "حل مكعبك حركة بعد حركة"),
    "2-scan": ("Scan it with your camera", "صوّره بالكاميرا"),
    "3-learn": ("Learn to solve it yourself", "تعلّم كيف تحله بنفسك"),
    "4-teach": ("Every step explained", "كل خطوة مشروحة"),
    "5-practice": ("Practice with hints", "تدرّب مع التلميحات"),
    "6-play": ("Play with a real 3D cube", "العب بمكعب ثلاثي الأبعاد"),
}

PAGE = """<!DOCTYPE html><html dir="{direction}"><meta charset="utf-8"><style>
* {{ margin: 0; box-sizing: border-box; }}
body {{ width: {width}px; height: {height}px; overflow: hidden; display: flex;
  flex-direction: column; align-items: center; color: white;
  background: linear-gradient(160deg, #3d4f9f, #1b2148);
  font-family: system-ui, "Geeza Pro", sans-serif; }}
h1 {{ height: {caption}px; padding: 0 6%; display: flex; align-items: center;
  text-align: center; font-size: {font}px; line-height: 1.2; }}
div {{ height: {frame}px; aspect-ratio: {ratio}; overflow: hidden;
  border-radius: {radius}px; border: {border}px solid #0c0f22;
  box-shadow: 0 20px 60px #0008; }}
img {{ display: block; width: 100%; margin-top: -{shift}%; }}
</style><h1>{text}</h1><div><img src="{image}"></div></html>"""


def png_size(path):
    header = path.read_bytes()[:24]
    return int.from_bytes(header[16:20], "big"), int.from_bytes(header[20:24], "big")


def frame(source, target, text, direction, width, height):
    image_width, image_height = png_size(source)
    visible = image_height * (1 - CROP_TOP - CROP_BOTTOM)
    page = PAGE.format(
        direction=direction, width=width, height=height,
        caption=round(height * 0.16), font=round(width * 0.075),
        frame=min(round(height * 0.8), round(width * 0.88 * visible / image_width)),
        ratio=image_width / visible, radius=round(width * 0.05),
        border=round(width * 0.008), text=html.escape(text),
        shift=100 * CROP_TOP * image_height / image_width, image=source.as_uri(),
    )
    target.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory() as folder:
        file = Path(folder) / "page.html"
        file.write_text(page, encoding="utf-8")
        subprocess.run(
            [CHROME, "--headless", "--hide-scrollbars", "--force-device-scale-factor=1",
             "--allow-file-access-from-files", f"--user-data-dir={folder}/profile",
             f"--window-size={width},{height}", f"--screenshot={target}", file.as_uri()],
            check=True, capture_output=True, timeout=60,
        )


def main():
    for language, index in (("en", 0), ("ar", 1)):
        for name, captions in CAPTIONS.items():
            source = FOLDER / "raw" / language / f"{name}.png"
            if not source.exists():
                print(f"Missing: {source.relative_to(FOLDER)}")
                continue
            for store, (width, height) in SIZES.items():
                target = FOLDER / store / language / f"{name}.png"
                direction = "rtl" if language == "ar" else "ltr"
                frame(source, target, captions[index], direction, width, height)
                print(f"Made: {target.relative_to(FOLDER)}")


if __name__ == "__main__":
    main()
