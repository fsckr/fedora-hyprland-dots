#!/usr/bin/env bash
# Download a starter set of free 1080p wallpaper loops (Coverr, no account needed)
# into ~/Videos/Wallpapers. Use when your own library isn't available.
# Each file is checked with ffprobe; broken/partial downloads are deleted.
set -uo pipefail
dir="${1:-$HOME/Videos/Wallpapers}"
mkdir -p "$dir"
command -v ffprobe >/dev/null || { echo "ffprobe missing: install ffmpeg first"; exit 1; }

# name (becomes the filename) <TAB> Coverr slug
list="city-window	coverr-a-city-view-through-a-window-1190
neon-sign	coverr-bar-neon-sign-1956
rain-car	coverr-car-in-the-rain-outside-6155
beach-rock	coverr-a-big-rock-on-the-beach-6635"

ok=0
while IFS=$'\t' read -r name slug; do
  out="$dir/$name.mp4"
  if [ -s "$out" ]; then echo "have $out"; ok=$((ok+1)); continue; fi
  if curl -fsSL --retry 2 -A 'Mozilla/5.0' -o "$out.part" "https://cdn.coverr.co/videos/$slug/1080p.mp4" \
     && ffprobe -v error -select_streams v:0 -show_entries stream=codec_name -of csv=p=0 "$out.part" | grep -q .; then
    mv "$out.part" "$out"; echo "ok   $out"; ok=$((ok+1))
  else
    rm -f "$out.part"; echo "FAIL $name (slug $slug)"
  fi
done <<< "$list"

echo "--- $ok video(s) in $dir"
[ "$ok" -gt 0 ]
