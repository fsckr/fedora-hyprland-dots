# fedora-hyprland-dots

My Hyprland + [Dux Modular Shell](https://github.com/duxlabs-dev/dux-shell) (DMS, formerly DankMaterialShell) setup for Fedora 44: a Lua Hyprland config, DMS bar and settings, video wallpapers that re-theme the bar, GTK/Qt apps and Neovim, a different video on every workspace, and window shaders.

**Full walkthrough, from a minimal Fedora install to the finished desktop:**
https://chm0d.com/2026/12/30/fedora-44-hyprland-install-guide/

## Quick start

These scripts expect the base system from steps 1–3 of the guide (Fedora 44 minimal, the COPR repos and packages, `dms setup`). Run them from a terminal inside Hyprland:

```bash
git clone https://github.com/fsckr/fedora-hyprland-dots ~/bundle
~/bundle/wallpaper/get-videos.sh          # 4 free 1080p loops from Coverr into ~/Videos/Wallpapers
~/bundle/install.sh                       # Hyprland + DMS config and plugins (backs up yours first)
# Neovim prep (step 6 of the guide), then:
~/bundle/wallpaper/install-wallpaper.sh   # video wallpaper on your monitor
~/bundle/workspaces/install-ws.sh         # a different video per workspace + SUPER+SHIFT+Y picker
```

It needs DMS 2.x from the `duxlabs` COPRs; the old `avengemedia` ones are deprecated.

`install.sh` copies your existing `~/.config/hypr` and `~/.config/dms` to `*.pre-bundle.<timestamp>` before touching anything.

## What's in here

| Path | What it is |
| --- | --- |
| `hypr/` | Hyprland config in Lua (`hyprland.lua` + `dms/*.lua`) and the HyprWindowShade shaders |
| `dms/settings.json` | DMS bar layout and theme settings |
| `install.sh` | Installs the two above, plus three DMS plugins from the DMS plugin registry |
| `wallpaper/` | Starter video download and the mpvpaper wallpaper setup |
| `workspaces/` | `we-wallpaper-ws` (per-workspace video swapper), `we-picker`, and QS Wallpaper Picker |
| `nvim/init.lua` | Neovim config that follows the DMS colours |

On NVIDIA, uncomment the lines marked `[Arch/NVIDIA only]` in `hypr/dms/env.lua`. To force a resolution or refresh rate, edit `hypr/dms/monitor.lua`.

## Credits and licenses

- My config and scripts: MIT, see [LICENSE](LICENSE).
- `workspaces/qs-wallpaper-picker/`: QS Wallpaper Picker by Magetsu, MIT (its own LICENSE file is included).
- DMS plugins, installed from the registry by `install.sh` and **not included here**: [mpvpaper Video Wallpaper](https://github.com/kanghengliu/dms-mpvpaper) by kanghengliu, [DMS Screenshot](https://github.com/JDKamalakar/DMS-Screenshot) by JDKamalakar, and [Wallpaper Carousel](https://github.com/motor-dev/wallpaperCarousel) by yngwe.
- Built on [Hyprland](https://hypr.land), [Dux Modular Shell](https://github.com/duxlabs-dev/dux-shell), [mpvpaper](https://github.com/GhostNaN/mpvpaper), [HyprWindowShade](https://github.com/ManofJELLO/HyprWindowShade) and [matugen](https://github.com/InioX/matugen).
