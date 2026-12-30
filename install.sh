#!/usr/bin/env bash
# Deploy the sanitized Arch Hyprland (Lua) + DMS config onto a fresh Fedora DMS install.
# Run from inside the bundle dir, as your normal user, inside a Hyprland session.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
ts="$(date +%Y%m%d-%H%M%S)"

# 1. Back up whatever `dms setup` wrote
for d in ~/.config/hypr ~/.config/dms; do
  [ -e "$d" ] && cp -a "$d" "$d.pre-bundle.$ts" && echo "backup: $d.pre-bundle.$ts"
done

# 2. Hyprland (Lua). Remove any stale hyprland.conf so the .lua is the only config.
mkdir -p ~/.config/hypr/dms ~/.config/hypr/shaders
cp "$here"/hypr/hyprland.lua ~/.config/hypr/
cp "$here"/hypr/dms/*.lua ~/.config/hypr/dms/
cp "$here"/hypr/shaders/*.glsl ~/.config/hypr/shaders/
[ -f ~/.config/hypr/hyprland.conf ] && mv ~/.config/hypr/hyprland.conf ~/.config/hypr/hyprland.conf.disabled.$ts

# 3. DMS settings (stop DMS first, or it overwrites settings.json from memory)
systemctl --user stop dms.service || true
# DMS 2.x keeps its settings in ~/.config/dms (1.x used ~/.config/DankMaterialShell)
mkdir -p ~/.config/dms
cp "$here"/dms/settings.json ~/.config/dms/
systemctl --user start dms.service

# 3b. DMS plugins, from the DMS plugin registry (they belong to their authors and aren't copied here)
for p in mpvpaperWallpaper dmsScreenshot wallpaperCarousel; do
  dms plugins install "$p" || echo "!!! plugin $p failed to install: retry with  dms plugins install $p"
done
systemctl --user restart dms.service

# 4. Apply + report
hyprctl reload
sleep 2
echo "--- hyprctl configerrors ---"; hyprctl configerrors
echo "--- dms: $(systemctl --user is-active dms.service)"
