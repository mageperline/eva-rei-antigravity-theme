# EVA-00 // Rei Ayanami Theme for Antigravity

[English](./README.en.md) | [简体中文](./README.md)

> **EVA-00 Deep Cobalt Cockpit Theme** — A full *Neon Genesis Evangelion* Rei Ayanami / NERV UI theme for Antigravity 2.38+ (with `chuanban-antigravity-theme-patch`).

![EVA-00 Rei Ayanami Theme Preview](./assets/preview-main.png)

---

## ✨ Features

| Module | Visual Design & Interactive Details |
|---|---|
| **Left Sidebar Armor (`EVA-00 Deck`)** | Deep cobalt matte finish, dual ice-blue right-edge armor seams, bottom-left `NERV // UNIT-00 DECK` inscription, and breathing red **NERV** watermark |
| **Entry Plug Active Bar (`PLUG-00`)** | Beveled red `PLUG-00` entry-plug lock with periodic scan beam on the active session/project; switches to **NERV alert orange-red** while running |
| **Dual Octagonal A.T. Field Quota Rings** | 4-layer concentric regular octagon force-field progress rings (`Weekly` / `5-hour`) + 8-way radial corner lines + out-of-phase `1.7s` ripple, framed in `10px` EVA chamfers |
| **Chamfered Frosted-Glass Command Deck** | Red-left / blue-right 6-sided chamfered border + high-translucency deep-sea frosted glass + L-shaped HUD corner reticles; displays `UNIT-00 // COMMAND INPUT` on idle and `EMERGENCY // PROCESSING` while generating |
| **MAGI Tri-Core Telemetry & Alert Abort** | Bottom telemetry pill with animated `MAGI` tri-core diamond indicators; abort button with flowing red-black hazard stripes and `NERV ABORT` badge |
| **Wallpaper Switcher & Opacity Slider** | Built-in EVA-00 / Rei Ayanami wallpapers (default: **Rei Plush**), switchable in **Settings → Appearance** with a `15%–85%` opacity slider |
| **High-Brightness Wallpaper Readability** | Transparent dual-end scroll fade, deep cobalt frosted Markdown tables/callouts/code cards, `inline-pill` file chips, and sharp **EVA diamond** turn navigation |

---

## 📦 Repository Layout

```text
eva-rei-antigravity-theme/
├── theme/
│   ├── custom.css           # Core EVA-00 theme styles (diamond nav, chamfers, frosted glass, combat state)
│   ├── custom.js            # 4-layer octagonal A.T. Field builder, wallpaper switcher & runtime state sync
│   └── config.eva00.json    # Deep cobalt color variables & module toggles
├── scripts/
│   ├── install.ps1          # Windows one-click installer (auto-backups & merges config)
│   └── install.sh           # macOS / Linux one-click installer
├── assets/
│   ├── preview-main.png     # Live screenshot
│   ├── nerv-logo.png        # NERV logo asset
│   └── rei-plush-bg.jpg     # Default wallpaper
├── LICENSE
├── README.md
└── README.en.md
```

---

## 🚀 Installation

### Prerequisites
- **Antigravity** (2.38+) with `chuanban-antigravity-theme-patch` enabled (user custom styles directory: `~/.gemini/antigravity/theme-patch/user/`).

### Option 1: One-Click Installer (Recommended)

**Windows (PowerShell)**
```powershell
git clone https://github.com/mageperline/eva-rei-antigravity-theme.git
cd eva-rei-antigravity-theme
powershell -ExecutionPolicy Bypass -File .\scripts\install.ps1
```

**macOS / Linux**
```bash
git clone https://github.com/mageperline/eva-rei-antigravity-theme.git
cd eva-rei-antigravity-theme
bash ./scripts/install.sh
```

> The script automatically backs up your existing `custom.css`, `custom.js`, and `config.json` (with `.bak-*` timestamps), copies the theme files, and enables `customCss`, `customJs`, and `darkThemeVars` while preserving your current language/context settings. If Antigravity is running, changes hot-reload within ~3 seconds.

### Option 2: Manual Installation

1. Copy `theme/custom.css` and `theme/custom.js` to:
   - Windows: `%USERPROFILE%\.gemini\antigravity\theme-patch\user\`
   - macOS / Linux: `~/.gemini/antigravity/theme-patch/user/`
2. Open `config.json` in the same directory and enable:
   ```json
   "modules": {
     "customCss": true,
     "customJs": true
   }
   ```
3. Merge `darkPreset` and `darkThemeVars` from `theme/config.eva00.json` into your `config.json` (dark mode recommended).

---

## 🎨 Customization & Uninstall

- **Switch Wallpaper / Adjust Opacity**: Open Antigravity **Settings → Appearance** and use the `EVA-00 // Rei Ayanami Wallpaper` panel.
- **Uninstall**: Delete `custom.css` and `custom.js` from `~/.gemini/antigravity/theme-patch/user/`, or restore from your `.bak-*` backup files.

---

## 📄 License & Disclaimer

- The CSS / JS theme code and installation scripts in this repository are open-sourced under the **MIT License**.
- *Neon Genesis Evangelion*, *Rei Ayanami*, *EVA-00*, *NERV*, and related marks are trademarks/copyrights of **khara, Inc. / GAINAX**. This project is a non-commercial fan-made UI theme for personal desktop customization.
