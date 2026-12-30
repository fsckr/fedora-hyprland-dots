-- Hyprland Lua Configuration
-- https://wiki.hypr.land/Configuring/Start/
--
-- Modules are located in ~/.config/hypr/dms/
-- To switch layouts: change general.layout in dms/appearance.lua
--   Options: "dwindle" | "master" | "scrolling"

-- ===========================
-- Environment (load first)
-- ===========================
require("dms.env")        -- general environment variables
require("dms.cursors")    -- XCURSOR_SIZE, HYPRCURSOR_SIZE, cursor config

-- ===========================
-- Hardware
-- ===========================
require("dms.monitor")    -- monitor outputs and modes
require("dms.input")      -- keyboard, mouse, touchpad

-- ===========================
-- Startup
-- ===========================
require("dms.autostart")  -- exec-once commands via hl.on("hyprland.start")

-- ===========================
-- Look and Feel
-- ===========================
require("dms.appearance") -- general, decoration, animations (curves + animation leaves)
require("dms.colors")     -- border and group colors (overrides appearance.lua defaults)
require("dms.layout")     -- dwindle, master, and scrolling layout settings
require("dms.animations") -- animation leaf overrides
require("dms.misc")       -- logo, splash, wallpaper, vfr, etc.

-- ===========================
-- Rules and Workspaces
-- ===========================
require("dms.windowrules") -- window rules and layer rules
require("dms.workspaces")  -- workspace rules (smart gaps, etc.)
require("dms.shaders")     -- HyprWindowShade per-window shader rules + binds

-- ===========================
-- Keybindings (load last)
-- ===========================
require("dms.binds")       -- all keybinds and mouse binds
