---------------
-- cursors  --
---------------

-- Cursor environment variables
-- These must be set before the display server initializes
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

-- Cursor theme and behavior
-- hl.config({
--   cursor = {
--     -- no_hardware_cursors = false,
--     -- hotspot_padding = 1,
--     -- inactive_timeout = 0,          -- seconds before cursor hides (0 = never)
--     -- no_warps = false,
--     -- persistent_warps = false,
--     -- warp_on_change_workspace = false,
--     -- default_monitor = "",
--     -- zoom_factor = 1.0,
--     -- zoom_rigid = false,
--     -- enable_hyprcursor = true,
--     -- hide_on_key_press = false,
--     -- hide_on_touch = true,
--   },
-- })
