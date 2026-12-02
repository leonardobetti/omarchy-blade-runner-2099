# Blade Runner 2099

A cyberpunk Omarchy theme inspired by Blade Runner aesthetics. Neon teal, pink, and amber colours on a dark background.

## Palette

The theme palette comes from [blade-runner.nvim](https://github.com/alibi85/blade-runner.nvim) by Jonah Purinton. The colors.toml file is the single source of truth for all configs.

Accent colours: teal (#72E7CC), pink (#FF2870), coral (#FF876D), amber (#F0B040). Dark backgrounds with high-contrast neon syntax highlighting.

## Installation

Install this theme with Omarchy (requires GitHub access already set up, for example gh auth or a credential helper, since the repo is private):

```bash
omarchy theme install https://github.com/leonardobetti/omarchy-blade-runner-2099
```

The installer keeps the colour palette and drops code-running files (neovim.lua) for security. If you want those customisations, clone the repo manually to `~/.config/omarchy/themes/blade-runner-2099`.

## Neovim

For the full Neovim experience, install the blade-runner.nvim plugin separately:

**With LazyVim:**

```lua
return {
  {
    "alibi85/blade-runner.nvim",
    priority = 1000,
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "blade-runner",
    },
  },
}
```

**With other plugin managers:** Follow the blade-runner.nvim installation instructions.

## What Omarchy Generates

Omarchy automatically generates these configs from colors.toml:
- Terminal emulators (foot, alacritty, ghostty, kitty)
- btop
- Chromium
- Hyprland
- Neovim (if no custom neovim.lua)
- Helix
- VSCode (if no custom vscode.json)
- Obsidian
- Qt apps
- Keyboard backlight
- Input method
- Screen-share picker
- App icons
- AI tools
- Omarchy shell (top bar, menu, notifications, OSD, lock screen)

## What We Generate

This theme includes a generator for apps Omarchy does not cover and for shell.lock.toml:

- **shell.lock.toml**: Quickshell lock and shell colours (derived from colors.toml)
- **bottom.toml**: bottom/btm system monitor theme
- **zed.json**: Zed editor theme

To regenerate these after editing colors.toml:

```bash
cd ~/.config/omarchy/themes/blade-runner-2099
python3 generate.py
```

The generator is idempotent. Running it twice produces no diff.

## Wallpapers

Five cyberpunk wallpapers are included (four at 3840x2160, one at 2864x1200). Switch backgrounds with `Super + Ctrl + W`.

## Verification

Run all checks:

```bash
cd ~/.config/omarchy/themes/blade-runner-2099
bash scripts/check.sh
```

The check script validates:
- colors.toml parses correctly
- Generator is idempotent
- Generated configs validate (zed.json against schema)
- Wallpapers meet resolution requirements
- Preview exists

## Licence

The theme configuration files and scripts (colors.toml, generate.py, shell.lock.toml, neovim.lua, keyboard.rgb, bottom.toml, zed.json, scripts/) are released to the public domain under CC0 1.0 Universal.

The backgrounds/ directory is NOT covered by CC0. Wallpapers belong to their respective creators. See CREDITS.md for complete attributions and licences.

The blade-runner.nvim palette is MIT licensed (Copyright 2026 Jonah Purinton).
