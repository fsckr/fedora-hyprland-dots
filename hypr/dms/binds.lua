--------------
-- binds   --
--------------

-- See https://wiki.hypr.land/Configuring/Basics/Binds/

local mainMod = "SUPER"
local terminal = "kitty"
local fileManager = "thunar"
local browser = "google-chrome-stable"

-- ===========================
-- Application Launchers
-- ===========================

hl.bind(mainMod .. " + T", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(browser))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + space", hl.dsp.exec_cmd("dms ipc call spotlight toggle"))
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd("dms ipc call clipboard toggle"))
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd("dms ipc call processlist focusOrToggle"))
hl.bind(mainMod .. " + comma", hl.dsp.exec_cmd("dms ipc call settings focusOrToggle"))
hl.bind(mainMod .. " + N", hl.dsp.exec_cmd("dms ipc call notifications toggle"))
hl.bind(mainMod .. " + SHIFT + N", hl.dsp.exec_cmd("dms ipc call notepad toggle"))
hl.bind(mainMod .. " + Y", hl.dsp.exec_cmd("dms ipc call dankdash wallpaper"))
-- [not on Fedora yet] hl.bind(mainMod .. " + SHIFT + Y", hl.dsp.exec_cmd(os.getenv("HOME") .. "/.local/bin/we-picker"))
hl.bind(mainMod .. " + TAB", hl.dsp.exec_cmd("dms ipc call hypr toggleOverview"))
hl.bind(mainMod .. " + X", hl.dsp.exec_cmd("dms ipc call powermenu toggle"))

-- ===========================
-- Cheat Sheet
-- ===========================

hl.bind(mainMod .. " + SHIFT + Slash", hl.dsp.exec_cmd("dms ipc call keybinds toggle hyprland"))

-- ===========================
-- Security
-- ===========================

hl.bind(mainMod .. " + ALT + L", hl.dsp.exec_cmd("dms ipc call lock lock"))
hl.bind(mainMod .. " + SHIFT + E", hl.dsp.exit())
hl.bind("CTRL + ALT + Delete", hl.dsp.exec_cmd("dms ipc call processlist focusOrToggle"))

-- ===========================
-- Audio Controls
-- ===========================

-- bindel (locked + repeating)
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("dms ipc call audio increment 3"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("dms ipc call audio decrement 3"), { locked = true, repeating = true })
hl.bind(
  "CTRL + XF86AudioRaiseVolume",
  hl.dsp.exec_cmd("dms ipc call mpris increment 3"),
  { locked = true, repeating = true }
)
hl.bind(
  "CTRL + XF86AudioLowerVolume",
  hl.dsp.exec_cmd("dms ipc call mpris decrement 3"),
  { locked = true, repeating = true }
)

-- bindl (locked)
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("dms ipc call audio mute"), { locked = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("dms ipc call audio micmute"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("dms ipc call mpris playPause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("dms ipc call mpris playPause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("dms ipc call mpris previous"), { locked = true })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("dms ipc call mpris next"), { locked = true })

-- ===========================
-- Brightness Controls
-- ===========================

hl.bind(
  "XF86MonBrightnessUp",
  hl.dsp.exec_cmd('dms ipc call brightness increment 5 ""'),
  { locked = true, repeating = true }
)
hl.bind(
  "XF86MonBrightnessDown",
  hl.dsp.exec_cmd('dms ipc call brightness decrement 5 ""'),
  { locked = true, repeating = true }
)

-- ===========================
-- Window Management
-- ===========================

hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen(1)) -- maximize
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.window.fullscreen(0)) -- true fullscreen
hl.bind(mainMod .. " + SHIFT + T", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + W", hl.dsp.group.toggle())
hl.bind(mainMod .. " + SHIFT + W", hl.dsp.exec_cmd("dms ipc call window-rules toggle"))

-- ===========================
-- Focus Navigation
-- ===========================

hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "down" }))
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }))

-- ===========================
-- Window Movement
-- ===========================

hl.bind(mainMod .. " + SHIFT + left", hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + down", hl.dsp.window.move({ direction = "down" }))
hl.bind(mainMod .. " + SHIFT + up", hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + right", hl.dsp.window.move({ direction = "right" }))
hl.bind(mainMod .. " + SHIFT + H", hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + J", hl.dsp.window.move({ direction = "down" }))
hl.bind(mainMod .. " + SHIFT + K", hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.window.move({ direction = "right" }))

-- ===========================
-- Column Navigation (Scrolling Layout)
-- ===========================

hl.bind(mainMod .. " + Home", hl.dsp.focus({ window = "first" }))
hl.bind(mainMod .. " + End", hl.dsp.focus({ window = "last" }))

-- ===========================
-- Monitor Navigation
-- ===========================

hl.bind(mainMod .. " + CTRL + left", hl.dsp.focus({ monitor = "left" }))
hl.bind(mainMod .. " + CTRL + right", hl.dsp.focus({ monitor = "right" }))
hl.bind(mainMod .. " + CTRL + H", hl.dsp.focus({ monitor = "left" }))
hl.bind(mainMod .. " + CTRL + J", hl.dsp.focus({ monitor = "down" }))
hl.bind(mainMod .. " + CTRL + K", hl.dsp.focus({ monitor = "up" }))
hl.bind(mainMod .. " + CTRL + L", hl.dsp.focus({ monitor = "right" }))

-- ===========================
-- Move Window to Monitor
-- ===========================

hl.bind(mainMod .. " + SHIFT + CTRL + left", hl.dsp.window.move({ monitor = "left" }))
hl.bind(mainMod .. " + SHIFT + CTRL + down", hl.dsp.window.move({ monitor = "down" }))
hl.bind(mainMod .. " + SHIFT + CTRL + up", hl.dsp.window.move({ monitor = "up" }))
hl.bind(mainMod .. " + SHIFT + CTRL + right", hl.dsp.window.move({ monitor = "right" }))
hl.bind(mainMod .. " + SHIFT + CTRL + H", hl.dsp.window.move({ monitor = "left" }))
hl.bind(mainMod .. " + SHIFT + CTRL + J", hl.dsp.window.move({ monitor = "down" }))
hl.bind(mainMod .. " + SHIFT + CTRL + K", hl.dsp.window.move({ monitor = "up" }))
hl.bind(mainMod .. " + SHIFT + CTRL + L", hl.dsp.window.move({ monitor = "right" }))

-- ===========================
-- Workspace Navigation
-- ===========================

hl.bind(mainMod .. " + Page_Down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + Page_Up", hl.dsp.focus({ workspace = "e-1" }))
hl.bind(mainMod .. " + U", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + I", hl.dsp.focus({ workspace = "e-1" }))

hl.bind(mainMod .. " + CTRL + down", hl.dsp.window.move({ workspace = "e+1" }))
hl.bind(mainMod .. " + CTRL + up", hl.dsp.window.move({ workspace = "e-1" }))
hl.bind(mainMod .. " + CTRL + U", hl.dsp.window.move({ workspace = "e+1" }))
hl.bind(mainMod .. " + CTRL + I", hl.dsp.window.move({ workspace = "e-1" }))

-- ===========================
-- Workspace Management
-- ===========================

hl.bind("CTRL + SHIFT + R", hl.dsp.exec_cmd("dms ipc call workspace-rename open"))

-- ===========================
-- Move Window to Workspace
-- ===========================

hl.bind(mainMod .. " + SHIFT + Page_Down", hl.dsp.window.move({ workspace = "e+1" }))
hl.bind(mainMod .. " + SHIFT + Page_Up", hl.dsp.window.move({ workspace = "e-1" }))
hl.bind(mainMod .. " + SHIFT + U", hl.dsp.window.move({ workspace = "e+1" }))
hl.bind(mainMod .. " + SHIFT + I", hl.dsp.window.move({ workspace = "e-1" }))

-- ===========================
-- Mouse Wheel Workspace Scroll
-- ===========================

hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))
hl.bind(mainMod .. " + CTRL + mouse_down", hl.dsp.window.move({ workspace = "e+1" }))
hl.bind(mainMod .. " + CTRL + mouse_up", hl.dsp.window.move({ workspace = "e-1" }))

-- ===========================
-- Numbered Workspaces 1–9
-- ===========================

for i = 1, 9 do
  hl.bind(mainMod .. " + " .. i, hl.dsp.focus({ workspace = i }))
  hl.bind(mainMod .. " + SHIFT + " .. i, hl.dsp.window.move({ workspace = i }))
end

-- ===========================
-- Column / Layout Management
-- ===========================

hl.bind(mainMod .. " + bracketleft", hl.dsp.layout("preselect l"))
hl.bind(mainMod .. " + bracketright", hl.dsp.layout("preselect r"))
hl.bind(mainMod .. " + R", hl.dsp.layout("togglesplit"))

-- Note: resizeactive exact 100% 100% has no clean Lua equivalent (x/y require integers).
-- SUPER+F (fullscreen 1) and SUPER+SHIFT+F (fullscreen 0) already cover this use case.
-- hl.bind(mainMod .. " + CTRL + F", hl.dsp.window.resize({ x = 9999, y = 9999 }))

-- ===========================
-- Move / Resize with Mouse
-- ===========================

-- bindmd (mouse + description)
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true, description = "Move window" })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true, description = "Resize window" })

-- bindd (description only)
hl.bind(
  mainMod .. " + code:20",
  hl.dsp.window.resize({ x = -100, y = 0, relative = true }),
  { description = "Expand window left" }
)
hl.bind(
  mainMod .. " + code:21",
  hl.dsp.window.resize({ x = 100, y = 0, relative = true }),
  { description = "Shrink window left" }
)

-- ===========================
-- Manual Resize (Repeating)
-- ===========================

hl.bind(mainMod .. " + minus", hl.dsp.window.resize({ x = -50, y = 0, relative = true }), { repeating = true })
hl.bind(mainMod .. " + equal", hl.dsp.window.resize({ x = 50, y = 0, relative = true }), { repeating = true })
hl.bind(mainMod .. " + SHIFT + minus", hl.dsp.window.resize({ x = 0, y = -50, relative = true }), { repeating = true })
hl.bind(mainMod .. " + SHIFT + equal", hl.dsp.window.resize({ x = 0, y = 50, relative = true }), { repeating = true })

-- ===========================
-- Screenshots
-- ===========================

hl.bind("Print", hl.dsp.exec_cmd("dms screenshot"))
hl.bind("CTRL + Print", hl.dsp.exec_cmd("dms screenshot full"))
hl.bind("ALT + Print", hl.dsp.exec_cmd("dms screenshot window"))

-- ===========================
-- Layout Switching
-- ===========================

hl.bind(mainMod .. " + SHIFT + space", function()
  local layouts = { "dwindle", "master", "scrolling" }
  local current = hl.get_config("general.layout")
  for i, layout in ipairs(layouts) do
    if layout == current then
      hl.config({ general = { layout = layouts[(i % #layouts) + 1] } })
      return
    end
  end
  hl.config({ general = { layout = "dwindle" } }) -- fallback if layout is unrecognized
end)

-- ===========================
-- System Controls
-- ===========================

hl.bind(mainMod .. " + SHIFT + P", hl.dsp.dpms("toggle"))

-- ===========================
-- Linux Reminder App (my project)
-- ===========================
-- Summon/dismiss the reminder window via IPC into the running `qs -c reminders`.
-- [not on Fedora yet] hl.bind(mainMod .. " + SHIFT + R", hl.dsp.exec_cmd("qs -c reminders ipc call reminders toggle"))

-- ===========================
-- Speech to Text (Handy)
-- ===========================
-- Handy's own ctrl+space is a Tauri global shortcut, which grabs on X11 only. Every
-- window here is Wayland-native (`hyprctl clients` -> "xwayland": false), so that grab
-- never fires. Driving the running instance over its CLI from a Hyprland bind does.
-- [not on Fedora yet] hl.bind(mainMod .. " + D", hl.dsp.exec_cmd("handy --toggle-transcription"))
-- [not on Fedora yet] hl.bind(mainMod .. " + SHIFT + D", hl.dsp.exec_cmd("handy --cancel"))
