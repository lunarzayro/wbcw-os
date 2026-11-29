#!/usr/bin/env python3
"""Genera dal logo ufficiale (assets/logo-original.png) tutte le versioni usate dal sistema.
Il logo NON viene ridisegnato: gli angoli bianchi esterni al cerchio diventano trasparenti, proporzioni invariate."""
from PIL import Image, ImageDraw
import os
R = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
src = Image.open(f"{R}/assets/logo-original.png").convert("RGBA")
w, h = src.size
# trova il cerchio scuro (pixel non bianchi)
px = src.convert("L").point(lambda v: 255 if v < 128 else 0)
bbox = px.getbbox()
mask = Image.new("L", (w*4, h*4), 0)
ImageDraw.Draw(mask).ellipse([c*4 for c in bbox], fill=255)
mask = mask.resize((w, h), Image.LANCZOS)
logo = src.copy(); logo.putalpha(mask); logo = logo.crop(bbox)
S = max(logo.size)
sq = Image.new("RGBA", (S, S), (0,0,0,0)); sq.paste(logo, ((S-logo.width)//2, (S-logo.height)//2))
B = f"{R}/build/config/includes.chroot"
def save(path, size):
    os.makedirs(os.path.dirname(path), exist_ok=True)
    sq.resize((size,size), Image.LANCZOS).save(path)
save(f"{R}/assets/logo.png", 512)
save(f"{B}/usr/share/plymouth/themes/wbcw/logo.png", 256)
save(f"{B}/usr/share/grub/themes/wbcw/logo.png", 160)
save(f"{B}/usr/share/calamares/branding/wbcw/logo.png", 256)
save(f"{B}/usr/share/pixmaps/wbcw-logo.png", 256)
for s in (16,32,48,64,128,256,512):
    save(f"{B}/usr/share/icons/hicolor/{s}x{s}/apps/wbcw-logo.png", s)
print("Branding generato.")
