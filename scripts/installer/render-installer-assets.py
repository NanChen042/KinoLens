"""Generate supersampled 24-bit BMP UI assets for KinoLens's Inno Setup 6
single-card modern installer (Plan B), plus a 3-panel visual preview PNG.

Run:
    uv run --with pillow python scripts/installer/render-installer-assets.py
"""
from __future__ import annotations

import os
from pathlib import Path
from PIL import Image, ImageDraw, ImageFilter, ImageFont

REPO_ROOT = Path(__file__).resolve().parents[2]
ICON_PATH = REPO_ROOT / "assets" / "veyra-app-icon.png"
OUT_DIR = Path(__file__).resolve().parent / "assets"
PREVIEW_PATH = Path(
    r"C:\Users\11590\.gemini\antigravity\brain\63ca9e70-50a3-4052-a693-e58b5539136c\kinolens-installer-preview.png"
)

# Color tokens matching KinoLens Light Paper + Brand Orange
BG_WHITE = (255, 255, 255)
BG_DRAWER = (247, 248, 250)
ACCENT = (255, 107, 44)          # #FF6B2C
ACCENT_SHADOW = (255, 107, 44, 72)
BORDER_LIGHT = (209, 213, 219)   # #D1D5DB
BADGE_BG = (255, 247, 237)       # #FFF7ED
BADGE_BORDER = (254, 215, 170)   # #FED7AA
TRACK_GRAY = (229, 231, 235)     # #E5E7EB
TEXT_DARK = (17, 24, 39)         # #111827
TEXT_MUTED = (107, 114, 128)     # #6B7280
TEXT_WARM = (194, 65, 12)        # #C2410C
DIVIDER = (229, 231, 235)        # #E5E7EB


def save_bmp(img: Image.Image, path: Path) -> None:
    rgb = img.convert("RGB")
    rgb.save(path, format="BMP")
    print(f"  wrote {path.name} ({rgb.width}x{rgb.height}, {path.stat().st_size} bytes)")


def make_hero_logo() -> Image.Image:
    # 2x supersampled inside 192x192 target (rendered at 384x384 -> 192x192)
    scale = 2
    w, h = 192 * scale, 192 * scale
    icon_size = 164 * scale
    canvas = Image.new("RGBA", (w, h), (*BG_WHITE, 255))

    src = Image.open(ICON_PATH).convert("RGBA")
    icon = src.resize((icon_size, icon_size), Image.Resampling.LANCZOS)

    # Soft bottom contact shadow matching rounded icon alpha
    alpha = icon.split()[3]
    shadow_layer = Image.new("RGBA", (w, h), (0, 0, 0, 0))
    shadow_mask = Image.new("L", (w, h), 0)
    ox = (w - icon_size) // 2
    oy = (h - icon_size) // 2 - 4 * scale
    shadow_mask.paste(alpha, (ox, oy + 10 * scale))
    shadow_mask = shadow_mask.filter(ImageFilter.GaussianBlur(radius=11 * scale))
    shadow_mask = shadow_mask.point(lambda p: int(p * 0.22))
    shadow_solid = Image.new("RGBA", (w, h), (17, 24, 39, 255))
    shadow_layer.paste(shadow_solid, (0, 0), shadow_mask)

    canvas = Image.alpha_composite(canvas, shadow_layer)
    canvas.paste(icon, (ox, oy), icon)
    return canvas.resize((192, 192), Image.Resampling.LANCZOS).convert("RGB")


def make_btn_primary() -> Image.Image:
    # 448x96 at 2x (for 224x48 display)
    scale = 2
    w, h = 448 * scale, 96 * scale
    pad_x, pad_top, pad_bot = 4 * scale, 2 * scale, 10 * scale
    rect = (pad_x, pad_top, w - pad_x, h - pad_bot)
    radius = 18 * scale

    canvas = Image.new("RGBA", (w, h), (*BG_WHITE, 255))

    # Subtle warm shadow under button
    sh = Image.new("RGBA", (w, h), (0, 0, 0, 0))
    sd = ImageDraw.Draw(sh)
    sd.rounded_rectangle(
        (rect[0] + 4 * scale, rect[1] + 5 * scale, rect[2] - 4 * scale, rect[3] + 5 * scale),
        radius=radius,
        fill=ACCENT_SHADOW,
    )
    sh = sh.filter(ImageFilter.GaussianBlur(radius=5 * scale))
    canvas = Image.alpha_composite(canvas, sh)

    # Crisp flat orange button body
    draw = ImageDraw.Draw(canvas)
    draw.rounded_rectangle(rect, radius=radius, fill=(*ACCENT, 255))
    # Tiny crisp top inner highlight for tactile polish
    draw.rounded_rectangle(
        (rect[0] + scale, rect[1] + scale, rect[2] - scale, rect[3] - scale),
        radius=max(1, radius - scale),
        outline=(255, 255, 255, 36),
        width=scale,
    )
    return canvas.resize((448, 96), Image.Resampling.LANCZOS).convert("RGB")


def make_btn_secondary() -> Image.Image:
    # 164x64 at 2x (for 82x32 display on #F7F8FA drawer)
    scale = 2
    w, h = 164 * scale, 64 * scale
    canvas = Image.new("RGBA", (w, h), (*BG_DRAWER, 255))
    draw = ImageDraw.Draw(canvas)
    draw.rounded_rectangle(
        (scale, scale, w - scale - 1, h - scale - 1),
        radius=12 * scale,
        fill=(*BG_WHITE, 255),
        outline=(*BORDER_LIGHT, 255),
        width=2 * scale,
    )
    return canvas.resize((164, 64), Image.Resampling.LANCZOS).convert("RGB")


def make_badge_upgrade() -> Image.Image:
    # 680x56 at 2x (for 340x28 display on #FFFFFF)
    scale = 2
    w, h = 680 * scale, 56 * scale
    canvas = Image.new("RGBA", (w, h), (*BG_WHITE, 255))
    draw = ImageDraw.Draw(canvas)
    draw.rounded_rectangle(
        (scale, scale, w - scale - 1, h - scale - 1),
        radius=28 * scale,
        fill=(*BADGE_BG, 255),
        outline=(*BADGE_BORDER, 255),
        width=2 * scale,
    )
    return canvas.resize((680, 56), Image.Resampling.LANCZOS).convert("RGB")


def make_progress_track() -> Image.Image:
    # 760x16 at 2x (for 380x8 display on #FFFFFF)
    scale = 2
    w, h = 760 * scale, 16 * scale
    canvas = Image.new("RGBA", (w, h), (*BG_WHITE, 255))
    draw = ImageDraw.Draw(canvas)
    draw.rounded_rectangle((0, 0, w - 1, h - 1), radius=8 * scale, fill=(*TRACK_GRAY, 255))
    return canvas.resize((760, 16), Image.Resampling.LANCZOS).convert("RGB")


def make_progress_fill() -> Image.Image:
    # 760x16 at 2x (orange fill over track gray so cropping cleanly fills track)
    scale = 2
    w, h = 760 * scale, 16 * scale
    canvas = Image.new("RGBA", (w, h), (*TRACK_GRAY, 255))
    draw = ImageDraw.Draw(canvas)
    draw.rounded_rectangle((0, 0, w - 1, h - 1), radius=8 * scale, fill=(*ACCENT, 255))
    return canvas.resize((760, 16), Image.Resampling.LANCZOS).convert("RGB")


def load_font(size: int, bold: bool = False) -> ImageFont.FreeTypeFont:
    candidates = (
        [r"C:\Windows\Fonts\msyhbd.ttc", r"C:\Windows\Fonts\segoeuib.ttf"]
        if bold
        else [r"C:\Windows\Fonts\msyh.ttc", r"C:\Windows\Fonts\segoeui.ttf"]
    )
    for c in candidates:
        if os.path.exists(c):
            return ImageFont.truetype(c, size)
    return ImageFont.load_default()


def draw_centered_text(draw: ImageDraw.ImageDraw, cx: int, cy: int, text: str, font, fill) -> None:
    bbox = draw.textbbox((0, 0), text, font=font)
    tw, th = bbox[2] - bbox[0], bbox[3] - bbox[1]
    draw.text((cx - tw / 2, cy - th / 2 - bbox[1]), text, font=font, fill=fill)


def build_preview(hero: Image.Image, btn_p: Image.Image, btn_s: Image.Image, badge: Image.Image, track: Image.Image, fill: Image.Image) -> None:
    PREVIEW_PATH.parent.mkdir(parents=True, exist_ok=True)
    f_title = load_font(24, bold=True)
    f_ver = load_font(12, bold=False)
    f_badge = load_font(11, bold=False)
    f_btn = load_font(15, bold=True)
    f_link = load_font(12, bold=False)
    f_small = load_font(11, bold=False)
    f_label = load_font(12, bold=False)

    def make_card(cw: int, ch: int, header_tag: str) -> tuple[Image.Image, ImageDraw.ImageDraw]:
        card = Image.new("RGBA", (cw, ch), (*BG_WHITE, 255))
        d = ImageDraw.Draw(card)
        # Subtle simulated Windows 11 titlebar strip
        d.text((16, 8), header_tag, font=f_small, fill=(156, 163, 175))
        d.text((cw - 60, 8), "—    ×", font=f_small, fill=(107, 114, 128))
        return card, d

    def paste_hero(card: Image.Image, cw: int, y: int) -> None:
        h_img = hero.resize((84, 84), Image.Resampling.LANCZOS)
        card.paste(h_img, ((cw - 84) // 2, y))

    # Card 1: Collapsed Ready (540x380)
    cw, ch1 = 540, 380
    c1, d1 = make_card(cw, ch1, "1. Ready (Collapsed · Migrate)")
    paste_hero(c1, cw, 24)
    draw_centered_text(d1, cw // 2, 128, "KinoLens", f_title, TEXT_DARK)
    draw_centered_text(d1, cw // 2, 156, "v2.2.6.3", f_ver, TEXT_MUTED)
    b_img = badge.resize((380, 28), Image.Resampling.LANCZOS)
    c1.paste(b_img, ((cw - 380) // 2, 176))
    draw_centered_text(d1, cw // 2, 190, "检测到原 VeyraMod · 将自动迁移运行库、四库字幕与个人设置", f_badge, TEXT_WARM)
    bp = btn_p.resize((224, 48), Image.Resampling.LANCZOS)
    c1.paste(bp, ((cw - 224) // 2, 226))
    draw_centered_text(d1, cw // 2, 248, "迁移并安装", f_btn, BG_WHITE)
    draw_centered_text(d1, cw // 2, 304, "自定义安装选项  ∨", f_link, TEXT_MUTED)
    draw_centered_text(d1, cw // 2, 328, "将安装至 D:\\Game\\KinoLens", f_small, (156, 163, 175))
    draw_centered_text(d1, cw // 2, 355, "原 VeyraMod · 基于开源项目 Veyra (Likely7) 与 LocalizationPlus (GPL-3.0)", load_font(10), (156, 163, 175))

    # Card 2: Expanded Custom Drawer (540x486)
    ch2 = 486
    c2, d2 = make_card(cw, ch2, "2. Ready (Expanded Drawer)")
    paste_hero(c2, cw, 24)
    draw_centered_text(d2, cw // 2, 128, "KinoLens", f_title, TEXT_DARK)
    draw_centered_text(d2, cw // 2, 156, "v2.2.6.3", f_ver, TEXT_MUTED)
    c2.paste(b_img, ((cw - 380) // 2, 176))
    draw_centered_text(d2, cw // 2, 190, "检测到原 VeyraMod · 将自动迁移运行库、四库字幕与个人设置", f_badge, TEXT_WARM)
    c2.paste(bp, ((cw - 224) // 2, 226))
    draw_centered_text(d2, cw // 2, 248, "迁移并安装", f_btn, BG_WHITE)
    draw_centered_text(d2, cw // 2, 304, "收起安装选项  ∧", f_link, ACCENT)
    draw_centered_text(d2, cw // 2, 328, "将安装至 D:\\Game\\KinoLens", f_small, (156, 163, 175))
    draw_centered_text(d2, cw // 2, 355, "原 VeyraMod · 基于开源项目 Veyra (Likely7) 与 LocalizationPlus (GPL-3.0)", load_font(10), (156, 163, 175))
    d2.rectangle((0, ch1, cw, ch2), fill=BG_DRAWER)
    d2.line((0, ch1, cw, ch1), fill=DIVIDER, width=1)
    d2.text((34, ch1 + 18), "安装位置", font=f_label, fill=TEXT_DARK)
    d2.rounded_rectangle((100, ch1 + 12, 418, ch1 + 44), radius=6, fill=BG_WHITE, outline=BORDER_LIGHT, width=1)
    d2.text((112, ch1 + 20), "D:\\Game\\KinoLens", font=f_label, fill=TEXT_DARK)
    bs = btn_s.resize((82, 32), Image.Resampling.LANCZOS)
    c2.paste(bs, (426, ch1 + 12))
    draw_centered_text(d2, 467, ch1 + 28, "浏览…", f_label, TEXT_DARK)
    # Checkboxes
    d2.rounded_rectangle((100, ch1 + 60, 114, ch1 + 74), radius=3, fill=ACCENT)
    d2.text((122, ch1 + 59), "创建桌面快捷方式", font=f_label, fill=TEXT_DARK)
    d2.rounded_rectangle((286, ch1 + 60, 300, ch1 + 74), radius=3, fill=ACCENT)
    d2.text((308, ch1 + 59), "安装完成后启动 KinoLens", font=f_label, fill=TEXT_DARK)

    # Card 3: Installing Progress (540x380)
    c3, d3 = make_card(cw, ch1, "3. Installing Progress")
    paste_hero(c3, cw, 54)
    draw_centered_text(d3, cw // 2, 166, "正在迁移并安装 KinoLens…", load_font(19, bold=True), TEXT_DARK)
    draw_centered_text(d3, cw // 2, 198, "正在写入新程序，完成后将自动迁移原 VeyraMod 运行库与字幕", f_label, TEXT_MUTED)
    tr = track.resize((380, 8), Image.Resampling.LANCZOS)
    fl = fill.resize((380, 8), Image.Resampling.LANCZOS).crop((0, 0, int(380 * 0.64), 8))
    c3.paste(tr, ((cw - 380) // 2, 244))
    c3.paste(fl, ((cw - 380) // 2, 244))
    draw_centered_text(d3, cw // 2, 272, "64%", f_ver, ACCENT)

    # Stitch into presentation board
    margin = 32
    board_w = cw * 3 + margin * 4
    board_h = ch2 + margin * 2
    board = Image.new("RGBA", (board_w, board_h), (235, 238, 243, 255))

    def place(card: Image.Image, x: int, y: int) -> None:
        sh = Image.new("RGBA", board.size, (0, 0, 0, 0))
        sd = ImageDraw.Draw(sh)
        sd.rounded_rectangle((x, y + 8, x + card.width, y + card.height + 8), radius=10, fill=(15, 23, 42, 34))
        sh = sh.filter(ImageFilter.GaussianBlur(radius=12))
        board.alpha_composite(sh)
        board.paste(card, (x, y), card)
        bd = ImageDraw.Draw(board)
        bd.rectangle((x, y, x + card.width, y + card.height), outline=(220, 224, 230, 255), width=1)

    place(c1, margin, margin + (ch2 - ch1) // 2)
    place(c2, margin * 2 + cw, margin)
    place(c3, margin * 3 + cw * 2, margin + (ch2 - ch1) // 2)

    board.convert("RGB").save(PREVIEW_PATH, format="PNG")
    print(f"  wrote preview {PREVIEW_PATH}")


def main() -> None:
    OUT_DIR.mkdir(parents=True, exist_ok=True)
    print(f"Rendering KinoLens installer assets from {ICON_PATH} ...")
    hero = make_hero_logo()
    btn_p = make_btn_primary()
    btn_s = make_btn_secondary()
    badge = make_badge_upgrade()
    track = make_progress_track()
    fill = make_progress_fill()

    save_bmp(hero, OUT_DIR / "hero-logo.bmp")
    save_bmp(btn_p, OUT_DIR / "btn-primary.bmp")
    save_bmp(btn_s, OUT_DIR / "btn-secondary.bmp")
    save_bmp(badge, OUT_DIR / "badge-upgrade.bmp")
    save_bmp(track, OUT_DIR / "progress-track.bmp")
    save_bmp(fill, OUT_DIR / "progress-fill.bmp")
    build_preview(hero, btn_p, btn_s, badge, track, fill)
    print("Done.")


if __name__ == "__main__":
    main()
