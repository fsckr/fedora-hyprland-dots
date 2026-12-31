#!/usr/bin/env bash
# 7.2b: per-workspace video wallpaper (we-wallpaper-ws daemon + qs picker on SUPER+SHIFT+Y)
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
miss=""; for b in python3 ffmpeg magick quickshell mpvpaper hyprctl; do command -v "$b" >/dev/null || miss="$miss $b"; done
[ -z "$miss" ] || { echo "missing:$miss  -> sudo dnf install -y python3 ImageMagick quickshell"; exit 1; }

# scripts + picker
mkdir -p ~/.local/bin ~/.local/share ~/.config/systemd/user ~/.config/we-wallpaper
install -m755 "$here"/bin/* ~/.local/bin/
rm -rf ~/.local/share/qs-wallpaper-picker
cp -r "$here/qs-wallpaper-picker" ~/.local/share/
chmod +x ~/.local/share/qs-wallpaper-picker/scripts/*.sh
# the picker git-ignores its own Settings.qml, so a fresh clone only has the example
p=~/.local/share/qs-wallpaper-picker/config
[ -f "$p/Settings.qml" ] || cp "$p/Settings.qml.example" "$p/Settings.qml"
cp "$here/systemd/we-wallpaper-ws.service" ~/.config/systemd/user/

# workspace map (backup any existing one): ws1..N = the videos in ~/Videos/Wallpapers
# in name order (up to 9), default = the first one. Change it later with SUPER+SHIFT+Y.
c=~/.config/we-wallpaper/workspaces.conf
[ -f "$c" ] && cp "$c" "$c.bak.$(date +%s)"
{
  mapfile -t vids < <(find "$HOME/Videos/Wallpapers" -maxdepth 1 -type f \( -iname '*.mp4' -o -iname '*.webm' -o -iname '*.mkv' \) | sort)
  [ "${#vids[@]}" -gt 0 ] || { echo "no videos in ~/Videos/Wallpapers"; exit 1; }
  { echo "# per-workspace video wallpaper map (generated from ~/Videos/Wallpapers)"
    echo "# format:  <workspace><TAB><video>   or   <monitor>:<workspace><TAB><video>"
    printf 'default\t%s\n' "${vids[0]}"
    i=1; for v in "${vids[@]}"; do [ "$i" -le 9 ] || break; printf '%s\t%s\n' "$i" "$v"; i=$((i+1)); done
  } > "$c"
  echo "--- generated workspace map from ${#vids[@]} video(s)"
}
echo "--- videos referenced by workspaces.conf:"
cut -f2 "$c" | grep '^/' | while IFS= read -r v; do [ -f "$v" ] && echo "ok   $v" || echo "MISSING $v"; done

# re-enable the picker bind that hypr/dms/binds.lua ships commented out
sed -i 's|^-- \[not on Fedora yet\] \(hl.bind(mainMod .. " + SHIFT + Y".*we-picker.*\)$|\1|' ~/.config/hypr/dms/binds.lua
# window rule: the picker opens as a floating full-width strip instead of a tiled window
cp "$here/picker.lua" ~/.config/hypr/dms/picker.lua
grep -qF 'require("dms.picker")' ~/.config/hypr/hyprland.lua || printf '\nrequire("dms.picker")      -- wallpaper picker window rule (added by install-ws.sh)\n' >> ~/.config/hypr/hyprland.lua
hyprctl reload >/dev/null

# the mpv IPC socket is already in plugin_settings.json (step 7.2); just start the daemon
systemctl --user daemon-reload
systemctl --user enable --now we-wallpaper-ws.service
sleep 2
echo "--- we-wallpaper-ws: $(systemctl --user is-active we-wallpaper-ws.service)"
ls -la /tmp/mpvpaper-*.sock 2>/dev/null || echo "no mpv socket (is the 7.2 wallpaper running?)"
hyprctl binds -j | python3 -c 'import json,sys;print("SUPER+SHIFT+Y bound:", any(b.get("key")=="Y" and b.get("modmask")==65 for b in json.load(sys.stdin)))'
