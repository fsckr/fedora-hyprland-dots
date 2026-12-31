-- Wallpaper picker (SUPER+SHIFT+Y): a full-width strip across the middle of the screen
-- instead of a tiled window. Installed by workspaces/install-ws.sh.
hl.window_rule({
  match = { title = "^(wallpaper-picker)$" },
  float = true,
  size = { "monitor_w", "min(monitor_w*0.33, monitor_h*0.95)" },
  center = true,
  border_size = 0,
  no_shadow = true,
  no_blur = true,
  rounding = 0,
})
