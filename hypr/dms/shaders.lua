-- ============================================================
-- HyprWindowShade — per-window shader config
-- Plugin: https://github.com/ManofJELLO/HyprWindowShade
-- Loaded at session start via dms/autostart.lua ("hyprpm reload -n").
-- This module only sets window rules (parse-time, safe) and binds
-- (closures looked up at keypress time, safe even if the plugin
-- failed to load). Do NOT call hl.plugin.HyprWindowShade.* at the
-- top level here — it isn't loaded yet when the config parses.
-- ============================================================

local HOME = os.getenv("HOME")
local DIR  = HOME .. "/.config/hypr/shaders/"

local shaders = {
  dim      = DIR .. "dim_inactive.glsl",
  reading  = DIR .. "reading_mode.glsl",
  glitch   = DIR .. "glitch.glsl",
  open     = DIR .. "dissolve_open.glsl",
  close    = DIR .. "dissolve_close.glsl",
  ropen    = DIR .. "random_open.glsl",
  rclose   = DIR .. "random_close.glsl",
}

-- ---------- Window rules (declarative, applied at parse time) ----------

-- Dim any window while it is unfocused (cheap: no `time`, only redraws on change).
hl.window_rule({
  name  = "shade-dim-inactive",
  match = { class = ".*" },
  tag   = "+shader_inactive_default:" .. shaders.dim,
})

-- Chrome: warm "reading mode" always on.
hl.window_rule({
  name  = "shade-chrome-reading",
  match = { class = "google-chrome" },
  tag   = "+shader:" .. shaders.reading,
})

-- Every window opens and closes with a random effect (chosen per-window by the
-- `seed` uniform inside the shader). Cheap: driven by `progress`, not `time`,
-- so it only runs during the animation. Uses _default so per-app open/close
-- rules can still override for specific classes.
hl.window_rule({
  name  = "shade-open-all",
  match = { class = ".*" },
  tag   = "+shader_open_default:" .. shaders.ropen .. "@0.45",
})
hl.window_rule({
  name  = "shade-close-all",
  match = { class = ".*" },
  tag   = "+shader_close_default:" .. shaders.rclose .. "@0.45",
})

-- ---------- Keybinds (safe closure pattern) ----------

-- Wrap a plugin function so a missing plugin toasts instead of erroring.
local function shade(fn, ...)
  local args = { ... }
  return function()
    local ns = hl.plugin.HyprWindowShade
    if not ns then
      hl.notification.create({
        text    = "[HyprWindowShade] plugin not loaded",
        timeout = 3000,
        color   = "rgb(ff5555)",
      })
      return
    end
    ns[fn](table.unpack(args))
  end
end

-- SUPER+ALT+R : toggle reading mode on the focused window
hl.bind("SUPER + ALT + R", shade("togglewindowshader", shaders.reading))

-- SUPER+ALT+G : toggle glitch on the focused window
hl.bind("SUPER + ALT + G", shade("togglewindowshader", shaders.glitch))

-- SUPER+ALT+D : toggle dim on the focused window
hl.bind("SUPER + ALT + D", shade("togglewindowshader", shaders.dim))

-- SUPER+ALT+C : clear all shaders from the focused window
hl.bind("SUPER + ALT + C", shade("togglewindowshader", "clear"))

-- SUPER+ALT+X : force-reload every .glsl from disk (usually auto on save)
hl.bind("SUPER + ALT + X", shade("reloadshaders"))

-- SUPER+ALT+S : cycle the focused window through every look shader, then off.
-- Order: reading -> glitch -> dim -> off -> (repeat). Each press clears the
-- current look first, then toggles the next on, so state stays clean.
local cycle = { shaders.reading, shaders.glitch, shaders.dim, "clear" }
local cycleNames = { "reading mode", "glitch", "dim", "off" }
local cycleIdx = 0
hl.bind("SUPER + ALT + S", function()
  local ns = hl.plugin.HyprWindowShade
  if not ns then
    hl.notification.create({ text = "[HyprWindowShade] plugin not loaded",
                             timeout = 3000, color = "rgb(ff5555)" })
    return
  end
  ns.togglewindowshader("clear")            -- drop whatever's on now
  cycleIdx = (cycleIdx % #cycle) + 1
  local target = cycle[cycleIdx]
  if target ~= "clear" then
    ns.togglewindowshader(target)           -- turn the next one on
  end
  hl.notification.create({ text = "Shader: " .. cycleNames[cycleIdx],
                           timeout = 1200, color = "rgb(88c0d0)" })
end)
