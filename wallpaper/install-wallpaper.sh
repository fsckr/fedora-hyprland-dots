#!/usr/bin/env bash
# Enable the DMS mpvpaper video-wallpaper plugin on this machine's first monitor.
# plugin_settings.json is a template written for the VM (Virtual-1); the real
# monitor name is detected here, so the same file works on bare metal.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
ts="$(date +%Y%m%d-%H%M%S)"
for b in mpvpaper mpv ffmpeg hyprctl python3; do command -v "$b" >/dev/null || { echo "missing: $b (install first)"; exit 1; }; done
ls ~/Videos/Wallpapers/*.mp4 >/dev/null 2>&1 || { echo "no videos in ~/Videos/Wallpapers"; exit 1; }

mon="${1:-$(hyprctl monitors -j | python3 -c 'import json,sys;m=json.load(sys.stdin);print(m[0]["name"] if m else "")')}"
[ -n "$mon" ] || { echo "could not detect a monitor (run inside Hyprland, or pass the name: $0 DP-2)"; exit 1; }
echo "--- monitor: $mon"

d=~/.config/DankMaterialShell
# Starting video: the first one in ~/Videos/Wallpapers, alphabetically.
vid="$(find "$HOME/Videos/Wallpapers" -maxdepth 1 -type f \( -iname '*.mp4' -o -iname '*.webm' -o -iname '*.mkv' \) | sort | head -1)"
echo "--- video: $vid"
# DMS rewrites its JSON from memory, so stop it before editing
systemctl --user stop dms.service
for f in settings.json plugin_settings.json; do [ -f "$d/$f" ] && cp "$d/$f" "$d/$f.pre-wallpaper.$ts"; done
cp "$here/settings.json" "$d/"
# Write plugin settings: this monitor, its mpv IPC socket, and an ABSOLUTE video path
# (the plugin's ffmpeg frame grab tests `[ -f "$video_path" ]`, so a literal ~ breaks theming).
python3 - "$here/plugin_settings.json" "$d/plugin_settings.json" "$mon" "$vid" <<'PY'
import json, sys
src, dst, mon, vid = sys.argv[1:]
d = json.load(open(src))
m = d["mpvpaperWallpaper"]
m["monitorPaths"] = {mon: vid}
m["customMpvOptions"] = "input-ipc-server=/tmp/mpvpaper-%s.sock" % mon
json.dump(d, open(dst, "w"), indent=2)
PY
systemctl --user start dms.service
sleep 4
echo "--- dms: $(systemctl --user is-active dms.service)"
echo "--- mpvpaper:"; pgrep -a mpvpaper || echo "NOT RUNNING"
ls -la "/tmp/mpvpaper-$mon.sock" 2>/dev/null || echo "no ipc socket yet (wait a few seconds and: ls /tmp/mpvpaper-*.sock)"
