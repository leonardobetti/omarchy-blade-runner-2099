#!/usr/bin/env python3
"""
Generate preview.png as a palette swatch composite
Not a faked desktop screenshot
"""

from PIL import Image, ImageDraw, ImageFont
import tomllib


def load_colors():
    """Load colors from colors.toml"""
    with open("colors.toml", "rb") as f:
        return tomllib.load(f)


def hex_to_rgb(hex_color):
    """Convert hex color to RGB tuple"""
    hex_color = hex_color.lstrip('#')
    return tuple(int(hex_color[i:i+2], 16) for i in (0, 2, 4))


def create_preview():
    """Create preview.png: palette swatches + wallpaper composite"""
    colors = load_colors()
    
    # Create a 1920x1080 canvas
    width, height = 1920, 1080
    img = Image.new('RGB', (width, height), hex_to_rgb(colors['background']))
    draw = ImageDraw.Draw(img)
    
    # Load one wallpaper as background (resized)
    try:
        wallpaper = Image.open('backgrounds/01-rainy-city.jpg')
        wallpaper = wallpaper.resize((width, height))
        # Darken it
        img = Image.blend(img, wallpaper, 0.3)
        draw = ImageDraw.Draw(img)
    except Exception:
        pass
    
    # Title
    title = "Blade Runner 2099"
    subtitle = "Palette Composite (Generated)"
    
    # Draw title area with semi-transparent overlay
    overlay_height = 180
    overlay = Image.new('RGBA', (width, overlay_height), 
                       hex_to_rgb(colors['background']) + (230,))
    img.paste(overlay, (0, 0), overlay)
    
    # Draw title text
    draw = ImageDraw.Draw(img)
    try:
        # Try to use a reasonable font size
        font_title = ImageFont.truetype("/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf", 60)
        font_subtitle = ImageFont.truetype("/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf", 24)
    except Exception:
        font_title = ImageFont.load_default()
        font_subtitle = ImageFont.load_default()
    
    # Center the title
    title_bbox = draw.textbbox((0, 0), title, font=font_title)
    title_width = title_bbox[2] - title_bbox[0]
    title_x = (width - title_width) // 2
    
    draw.text((title_x, 30), title, fill=hex_to_rgb(colors['accent']), font=font_title)
    
    # Center the subtitle
    subtitle_bbox = draw.textbbox((0, 0), subtitle, font=font_subtitle)
    subtitle_width = subtitle_bbox[2] - subtitle_bbox[0]
    subtitle_x = (width - subtitle_width) // 2
    
    draw.text((subtitle_x, 110), subtitle, fill=hex_to_rgb(colors['muted']), font=font_subtitle)
    
    # Draw color swatches in a grid
    swatch_size = 140
    swatch_gap = 20
    start_y = 220
    start_x = 60
    
    # Key colors to display
    palette_colors = [
        ("Teal", colors['accent']),
        ("Pink", colors['magenta']),
        ("Coral", colors['orange']),
        ("Cyan", colors['cyan']),
        ("Yellow", colors['yellow']),
        ("Red", colors['red']),
        ("Blue", colors['blue']),
        ("Green", colors['green']),
    ]
    
    # Draw swatches
    for i, (name, color) in enumerate(palette_colors):
        row = i // 4
        col = i % 4
        x = start_x + col * (swatch_size + swatch_gap)
        y = start_y + row * (swatch_size + swatch_gap + 40)
        
        # Draw swatch background
        swatch_bg = Image.new('RGBA', (swatch_size, swatch_size), 
                             hex_to_rgb(colors['lighter_background']) + (200,))
        img.paste(swatch_bg, (x, y), swatch_bg)
        
        # Draw color
        draw.rectangle([x + 10, y + 10, x + swatch_size - 10, y + swatch_size - 10],
                      fill=hex_to_rgb(color))
        
        # Draw label
        draw.text((x + 10, y + swatch_size + 10), 
                 name, 
                 fill=hex_to_rgb(colors['foreground']),
                 font=font_subtitle)
        draw.text((x + 10, y + swatch_size + 36), 
                 color, 
                 fill=hex_to_rgb(colors['muted']),
                 font=font_subtitle)
    
    # Add footer
    footer_text = "Theme palette from blade-runner.nvim (MIT)"
    footer_bbox = draw.textbbox((0, 0), footer_text, font=font_subtitle)
    footer_width = footer_bbox[2] - footer_bbox[0]
    footer_x = (width - footer_width) // 2
    
    draw.text((footer_x, height - 50), 
             footer_text, 
             fill=hex_to_rgb(colors['dark_foreground']),
             font=font_subtitle)
    
    # Save
    img.save('preview.png')
    print(f"Created preview.png ({width}x{height})")


if __name__ == "__main__":
    create_preview()
