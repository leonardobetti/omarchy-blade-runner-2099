# Blade Runner 2099 Theme Plan

## Goal

Create an Omarchy theme called Blade Runner 2099. The theme ships as one PR (never merge). The smallest deliverable that meets the goal: one palette source (`colors.toml`), a generator that renders every app config from it, 5 wallpapers, README and CREDITS.

## Palette Source

The palette comes from https://github.com/alibi85/blade-runner.nvim (file `lua/blade-runner/palette.lua`). This is the single source of truth for all color parameters.

### Color Table

| Name | Hex | Terminal ANSI | UI Role |
|------|-----|---------------|---------|
| **Surfaces & Borders** | | | |
| bg | #141A28 | - | Main background |
| bg_dark | #101520 | - | Dark background variant |
| bg_elevated | #1A2233 | - | Elevated surfaces |
| bg_highlight | #1B2335 | - | Highlight background |
| border | #303840 | - | Main border color |
| border_subtle | #242C38 | - | Subtle border |
| indent | #283242 | - | Indentation guides |
| **Foregrounds** | | | |
| fg | #E8EEF5 | ANSI 7 | Main foreground |
| fg_muted | #8090A0 | - | Muted text |
| fg_dim | #606870 | - | Dimmed text |
| fg_disabled | #505860 | - | Disabled text |
| gutter | #404850 | - | Gutter text |
| white | #FFFFFF | ANSI 15 | Bright white |
| **Syntax Neons** | | | |
| teal | #72E7CC | ANSI 10 | Functions, methods |
| pink | #FF83A8 | - | Keywords, control flow |
| coral | #FF876D | - | Built-in types |
| red | #FF5266 | - | Numbers, special vars |
| gold | #FFD088 | - | Types, interfaces |
| cream | #FCEEA8 | - | Strings |
| yellow | #FEF998 | - | Builtins, booleans |
| blue | #55A2FF | - | Operators, brackets |
| ice | #AEE6FC | - | Properties, fields |
| **Semantic Accents** | | | |
| cursor | #FF2870 | ANSI 5 | Cursor |
| selection | #16335B | - | Selection background |
| selection_solid | #1858A8 | - | Solid selection |
| accent | #20C8B0 | - | Accent, links, git added |
| link | #FF6090 | - | Link text |
| amber | #F0B040 | ANSI 3 | Active line, git modified |
| crimson | #EE0850 | - | Git deleted, conflicts |
| **Diagnostics** | | | |
| error | #FF0040 | - | Errors |
| warning | #EB4614 | - | Warnings |
| info | #80A8D0 | ANSI 12 | Info messages |
| hint | #8090A0 | - | Hints |
| **ANSI Terminal Colors** | | | |
| ansi[0] | #3B4658 | ANSI 0 | Black |
| ansi[1] | #F2245C | ANSI 1 | Red |
| ansi[2] | #34BA9A | ANSI 2 | Green |
| ansi[3] | #F0B040 | ANSI 3 | Yellow |
| ansi[4] | #3878D0 | ANSI 4 | Blue |
| ansi[5] | #FF2870 | ANSI 5 | Magenta |
| ansi[6] | #20C8D0 | ANSI 6 | Cyan |
| ansi[7] | #E8EEF5 | ANSI 7 | White |
| ansi[8] | #606D80 | ANSI 8 | Bright black |
| ansi[9] | #FF6488 | ANSI 9 | Bright red |
| ansi[10] | #72E7CC | ANSI 10 | Bright green |
| ansi[11] | #F8D080 | ANSI 11 | Bright yellow |
| ansi[12] | #80A8D0 | ANSI 12 | Bright blue |
| ansi[13] | #FF88B4 | ANSI 13 | Bright magenta |
| ansi[14] | #8CE6F5 | ANSI 14 | Bright cyan |
| ansi[15] | #FFFFFF | ANSI 15 | Bright white |

### Mapping to Omarchy colors.toml

The blade-runner palette maps to Omarchy theme fields:

- `mode = "dark"`
- `accent = teal (#72E7CC)`
- `selection = selection (#16335B)`
- `muted = fg_muted (#8090A0)`
- `background = bg (#141A28)`
- `dark_background = bg_dark (#101520)`
- `darker_background = bg_dark (#101520)` (no darker variant in source)
- `lighter_background = bg_elevated (#1A2233)`
- `foreground = fg (#E8EEF5)`
- `dark_foreground = fg_dim (#606870)`
- `light_foreground = fg (#E8EEF5)` (using main fg)
- `bright_foreground = white (#FFFFFF)`
- `red = ansi[1] (#F2245C)`
- `yellow = ansi[3] (#F0B040)`
- `orange = coral (#FF876D)`
- `green = ansi[2] (#34BA9A)`
- `cyan = ansi[6] (#20C8D0)`
- `blue = ansi[4] (#3878D0)`
- `magenta = ansi[5] (#FF2870)`
- `brown = coral (#FF876D)` (no brown in source; coral is the closest warm tone)
- `bright_red = ansi[9] (#FF6488)`
- `bright_yellow = ansi[11] (#F8D080)`
- `bright_green = ansi[10] (#72E7CC)`
- `bright_cyan = ansi[14] (#8CE6F5)`
- `bright_blue = ansi[12] (#80A8D0)`
- `bright_magenta = ansi[13] (#FF88B4)`

## File Tree Structure

The theme mirrors tokyo-night structure with additions:

```
blade-runner-2099/
├── colors.toml           # Palette source (all colors defined)
├── neovim.lua            # Points to blade-runner.nvim plugin
├── vscode.json           # (optional, may be dropped by installer)
├── hyprland.lua          # (optional, custom border colors)
├── btop.theme            # (optional, custom btop colors)
├── chromium.theme        # (optional, theme number)
├── keyboard.rgb          # (optional, keyboard backlight color)
├── kitty.conf            # (generated) Kitty terminal config
├── ghostty.conf          # (generated) Ghostty terminal config
├── foot.ini              # (generated) Foot terminal config
├── bottom.toml           # (generated) Bottom (btm) config
├── zed.json              # (generated) Zed editor config
├── backgrounds/          # Wallpapers directory
│   ├── 01.jpg            # Cyberpunk neon cityscape
│   ├── 02.jpg            # Neon digital art night city
│   ├── 03.jpg            # AI art megacity circuitry
│   ├── 04.jpg            # Synthwave vaporwave road
│   └── 05.jpg            # Rainy neon cityscape
├── preview.png           # Theme preview screenshot
├── README.md             # Theme description and usage
└── CREDITS.md            # Wallpaper attributions
```

Configs generated by Omarchy from colors.toml:
- Alacritty, Foot, Ghostty, Kitty (terminal emulators)
- btop (if no custom btop.theme)
- Hyprland (if no custom hyprland.lua)
- Neovim, Helix (if no custom neovim.lua)
- VSCode (if no custom vscode.json)
- Obsidian
- Qt apps
- Keyboard backlight
- Input method
- Screen-share picker
- App icons
- AI tools (Claude, Pi, Hermes, T3 Code, Herdr)
- Omarchy shell (top bar, menu, notifications, OSD, lock screen)

Additional configs to generate manually (not covered by Omarchy):
- kitty.conf (not in default generation list)
- ghostty.conf (not in default generation list)
- foot.ini (covered by Omarchy)
- bottom.toml (for bottom/btm, not covered by Omarchy)
- zed.json (for Zed editor, not covered by Omarchy)

## Generator Design

### What Omarchy Actually Generates

Investigation of tokyo-night theme (quattro branch) confirms it ships only: `colors.toml`, `keyboard.rgb`, `neovim.lua`, `preview.png`, `shell.lock.toml`, `vscode.json`. No terminal configs. The manual states Omarchy generates configs from `colors.toml` for: terminals (Foot, Alacritty, Ghostty, Kitty), btop, Chromium, Hyprland, Neovim (if no custom neovim.lua), Helix, VSCode (if no custom vscode.json), Obsidian, Qt apps, keyboard backlight, input method, screen-share picker, app icons, AI tools, and Omarchy shell.

### What We Generate

Since Omarchy generates terminal configs (kitty, ghostty, foot, alacritty) automatically, we do not ship them. We generate only:
- `bottom.toml` (bottom/btm is not in Omarchy's generation list)
- `zed.json` (Zed editor is not in Omarchy's generation list)

Minimal generator: two configs only. Everything else is Omarchy-generated or optional customisation (neovim.lua, vscode.json, keyboard.rgb).

### Approach

Build a single generator script that reads `colors.toml` and produces bottom and Zed configs. Less code wins.

### Language

Python 3.11+ with built-in `tomllib`. No external dependencies.

### Input

The generator reads `colors.toml` from the theme directory.

### Outputs

The generator writes:
- `bottom.toml` (bottom/btm theme, documented at https://bottom.pages.dev)
- `zed.json` (Zed theme, schema at https://zed.dev/schema/themes/v0.2.0.json)

### How to Rerun

Run `python generate.py` from the theme directory. It reads `colors.toml` and writes all output configs. Running it again produces the same files (idempotent).

### Diff Check

After running the generator, `git diff` shows no changes if the colors.toml is unchanged. If colors.toml changes, only the color values in output configs change. The script writes deterministic output (no timestamps, no random values).

### Why Not Hand-Edit

Hand-editing creates divergence. Each config copy becomes a source that can drift. The generator makes colors.toml the single source. Any color change in colors.toml propagates to all configs with one command. Reviewers can rerun the generator to verify outputs match the palette.

## Wallpaper Candidates

Five wallpapers from wallhaven.cc, all SFW, original artwork, cyberpunk mood matching blade-runner neon colors.

1. **wylz2p** - Cyberpunk futuristic cityscape with neon sunset
   - URL: https://wallhaven.cc/w/wylz2p
   - Resolution: 3840x2160
   - Uploader: arg81 (7 years ago)
   - License: Not specified (SFW, General category)
   - Notes: Blade Runner tagged, neon cityscape, spaceship

2. **96pd3x** - Cyberpunk neon digital art night city
   - URL: https://wallhaven.cc/w/96pd3x
   - Resolution: 3840x2160
   - Uploader: AntiStar (6 years ago)
   - License: Not specified (SFW, General category)
   - Notes: Clean neon cityscape, futuristic

3. **3lprw6** - AI art megacity with neon circuitry
   - URL: https://wallhaven.cc/w/3lprw6
   - Resolution: 3840x2160
   - Uploader: 00xBAD (2 years ago)
   - License: Not specified (SFW, General category, PNG)
   - Notes: Abstract megastructure, intricate, dark blue with neon

4. **vmjemm** - Neon cyberpunk artwork with pink, turquoise, cyan
   - URL: https://wallhaven.cc/w/vmjemm
   - Resolution: 3840x2160
   - Uploader: AntiStar (9 years ago)
   - License: Not specified (SFW, General category, PNG)
   - Notes: Perfect palette match (teal/pink/cyan), dark digital art

5. **oxwj1l** - Rainy cyberpunk cityscape with umbrella and neon
   - URL: https://wallhaven.cc/w/oxwj1l
   - Resolution: 3840x2160
   - Uploader: arg81 (7 years ago)
   - License: Not specified (SFW, General category)
   - Notes: Moody rain scene, neon lights, urban night

All are 3840x2160 (4K UHD), SFW, General category. Verified: wylz2p is tagged "Blade Runner" but shows original fan art of a futuristic cityscape (not a spinner or film shot). vmjemm replaced dgj3qj (retrowave purple grid was off-palette). None show recognizable characters or film stills.

## Verification Plan

Each unit has a check that proves it works on real artifacts.

### Unit 1: Palette Source (colors.toml)

**Check:** Parse colors.toml with Python 3.11+ tomllib. Verify all required fields exist. Confirm hex colors match the blade-runner.nvim palette.

**How:** `python3 -c "import tomllib; tomllib.load(open('colors.toml', 'rb'))"` exits zero if parseable. Script validates required keys and hex format.

### Unit 2: Generator Idempotence

**Check:** Run generator twice. Second run produces no diff.

**How:** 
```bash
python generate.py
cp -r . /tmp/first
python generate.py
diff -r . /tmp/first
```
Exit code 0 means idempotent.

### Unit 3: Generated Configs Parse

**Check:** Each generated config validates with its checker.

**How:**
- Bottom: `btm -C bottom.toml` (if btm installed) or skip with note
- Zed: validate zed.json against https://zed.dev/schema/themes/v0.2.0.json with jsonschema

Terminal configs (kitty, ghostty, foot, alacritty) are Omarchy-generated, not shipped by theme.

### Unit 4: ANSI Colors in colors.toml

**Check:** colors.toml defines ANSI 0-15 matching blade-runner.nvim ansi array.

**How:** Script reads colors.toml and validates that red, yellow, green, cyan, blue, magenta, plus bright variants match blade-runner ansi[0-15]. Omarchy generates terminal configs from these values.

### Unit 5: Neovim Plugin Reference

**Check:** neovim.lua references the blade-runner.nvim plugin.

**How:** Grep neovim.lua for plugin reference. Verify it installs blade-runner.nvim and sets it as colorscheme. Manual neovim load test confirms no errors.

### Unit 6: Wallpaper Dimensions

**Check:** All wallpapers are at least 2560x1440.

**How:** Script checks image dimensions with PIL or imagemagick. All must be >= 2560x1440. Preferably 3840x2160.

```bash
for img in backgrounds/*.jpg; do
  identify -format "%wx%h\n" "$img"
done
```

Each output must be at least 2560x1440.

### Unit 7: Preview Composite

**Check:** preview.png exists and is a valid image >= 1024x768.

**How:** Generate a palette swatch and wallpaper composite programmatically (no faked desktop screenshot). Script creates the image. Dimension check passes.

### Unit 8: Documentation Complete

**Check:** README.md describes theme (plain British English, no em dashes, no hype). CREDITS.md lists all wallpaper attributions (URL, uploader, resolution, tags, licence) and blade-runner.nvim (MIT licence).

**How:** File existence checks. All checks run via `scripts/check.sh`.

## Open Questions and Risks

### Open Questions

**Resolved:**

1. Terminal configs: Omarchy generates kitty, ghostty, foot, alacritty from colors.toml. Theme does not ship them. Confirmed by tokyo-night structure.
2. Zed schema: Available at https://zed.dev/schema/themes/v0.2.0.json. Ship zed.json and validate.
3. Bottom config: Documented at https://bottom.pages.dev. Ship bottom.toml and validate with `btm -C` if available.
4. Brown colour: Use coral (#FF876D) as the closest warm tone from palette.
5. Wallpapers: Replaced dgj3qj (off-palette) with vmjemm (perfect teal/pink/cyan match). Verified wylz2p is original fan art.
6. Preview: Generate palette swatch composite programmatically, not a faked desktop screenshot.
7. Credits: Include blade-runner.nvim MIT licence.
8. Checks: All in scripts/check.sh using tomllib, jsonschema, real commands.

**Still open:**

1. Chromium theme number: Some themes have `chromium.theme` with a number. Not critical. Omitted.
2. Hardware file: anduril-bluechip has one. Not needed for blade-runner.
3. shell.lock.toml: tokyo-night has one. Purpose unknown. Omitted unless needed.

### Risks

1. **Wallpaper licensing:** Wallhaven images are user-uploaded. License info is not always clear. All selected images are tagged SFW and General/Anime category. Uploaders are credited. If any image has restrictive licensing discovered later, it can be replaced. Mitigation: Document uploader and URL in CREDITS.md. Private repo reduces exposure.

2. **Generated config drift:** If Omarchy updates its generation logic, hand-generated configs may diverge. Mitigation: Document which configs are hand-generated vs Omarchy-generated. Reviewer can compare with Omarchy output.

3. **Missing app support:** Zed and bottom theme formats are not documented in references. May need trial and error or community examples. Mitigation: Start with known formats (kitty, ghostty). Defer or omit unsupported apps if schema unavailable.

4. **Preview.png creation:** Creating a preview screenshot requires running Omarchy with the theme applied, then capturing the desktop. This may need a live Omarchy system or VM. Mitigation: Can use a composite mockup or screenshot from one of the references as a placeholder until phase 2.

5. **Neovim plugin dependency:** The theme references blade-runner.nvim plugin. Users must install it separately. Omarchy theme installer may not handle Neovim plugin installation. Mitigation: Document in README.md that users should install the plugin via their Neovim package manager.

6. **Terminal config installer stripping:** Omarchy theme installer drops `.lua`, terminal configs, and `vscode.json` when installing from a repo. If this theme is installed via `omarchy theme install`, kitty.conf, ghostty.conf, etc. will be dropped and regenerated by Omarchy. Mitigation: This is expected behavior. The generator exists for local development and verification, not for installed themes. Document this in README.

## Next Steps (Phase 2)

Phase 2 (not in this phase 1 plan-only run):

1. Write `colors.toml` with all colors from blade-runner palette.
2. Write `generate.py` to produce kitty, ghostty, bottom, zed configs.
3. Write `neovim.lua` referencing blade-runner.nvim.
4. Download wallpapers and place in `backgrounds/`.
5. Create `preview.png` (mockup or screenshot).
6. Write `README.md` and `CREDITS.md`.
7. Write optional files: `keyboard.rgb`, `vscode.json` (optional).
8. Run generator and verify all checks pass.
9. Commit all files.
10. Create PR with theme description.

---

**End of Phase 1 Plan Document**
