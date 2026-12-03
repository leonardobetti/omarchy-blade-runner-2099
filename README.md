# omarchy-blade-runner-2099

A cyberpunk dark theme for [Omarchy Linux](https://omarchy.org/) (4.5+) inspired by Blade Runner aesthetics — neon teal (`#72E7CC`), pink (`#FF2870`), coral (`#FF876D`), and amber (`#F0B040`) on deep slate backgrounds. Palette adapted from [blade-runner.nvim](https://github.com/alibi85/blade-runner.nvim).

## Installation

Install directly using the Omarchy CLI:

```bash
omarchy theme install https://github.com/leonardobetti/omarchy-blade-runner-2099
```

Switch between the 5 included wallpapers with `Super + Ctrl + W`.

> **Note:** `omarchy theme install` drops `.lua` files for security and generates a Neovim theme from `colors.toml`. To use the bundled `neovim.lua` (`alibi85/blade-runner.nvim`) directly, clone the repo manually into `~/.config/omarchy/themes/blade-runner-2099`.

## Compatibility (Omarchy 4.5+)

This theme uses Omarchy's centralized `colors.toml` palette to automatically theme all supported Omarchy 4.5 software, plus bundled themes for extra apps:

- **Desktop & Shell**: Omarchy Shell (bar, notifications, launcher, OSD, lockscreen via `shell.lock.toml`), Hyprland borders & share picker, GTK/GNOME (`Yaru-magenta` icons), `gum`, `fcitx5`
- **Terminals**: Alacritty, Kitty, Ghostty, Foot, and tmux
- **Editors & IDEs**: VS Code / VSCodium / Cursor (auto-generated local theme), Neovim (`blade-runner.nvim`), Helix, Obsidian, and **Zed** (`zed.json`)
- **AI & Dev Tools**: Claude Code, OpenCode, Pi, Hermes, T3 Code, Hunk
- **Browsers**: Chromium, Google Chrome, Microsoft Edge, Brave
- **System & Hardware**: `btop`, **`bottom` / `btm`** (`bottom.toml`), RGB keyboards (`keyboard.rgb` for ASUS ROG / Framework 16)

## Preview

![preview](preview.png)

## Wallpapers

![01-hologram](backgrounds/01-hologram.jpg)
![02-rainy-street](backgrounds/02-rainy-street.jpg)
![03-skyline](backgrounds/03-skyline.jpg)
![04-neon-city](backgrounds/04-neon-city.png)
![05-cyberpunk-night](backgrounds/05-cyberpunk-night.jpg)

---

## Development & Credits

To regenerate `shell.lock.toml`, `bottom.toml`, and `zed.json` after editing `colors.toml`, or run theme checks:

```bash
python3 generate.py
bash scripts/check.sh
```

Theme configs and scripts are CC0 1.0 Universal; the palette is MIT licensed from [blade-runner.nvim](https://github.com/alibi85/blade-runner.nvim). See [CREDITS.md](CREDITS.md) for full wallpaper attributions.
