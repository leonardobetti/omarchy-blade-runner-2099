#!/usr/bin/env python3
"""Check image dimensions"""
from PIL import Image
import sys

files = [
    "/cursor/stores/self/leo-wallpapers/wallpaper-1.jpg",
    "/cursor/stores/self/leo-wallpapers/wallpaper-2.jpg",
    "/cursor/stores/self/leo-wallpapers/wallpaper-3.jpg",
]

for f in files:
    try:
        img = Image.open(f)
        print(f"{f.split('/')[-1]}: {img.width}x{img.height}")
    except Exception as e:
        print(f"{f}: Error - {e}", file=sys.stderr)
