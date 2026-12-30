------------
-- misc  --
------------

-- See https://wiki.hypr.land/Configuring/Basics/Variables/#misc

hl.config({
  misc = {
    disable_hyprland_logo    = true,   -- disables the random hyprland logo / anime girl background
    disable_splash_rendering = true,   -- disables splash rendering
    force_default_wallpaper  = -1,     -- -1 = default, 0 or 1 to disable anime mascot wallpapers
    -- font_family              = "Sans",
    -- splash_font_family       = "Sans",
    -- vfr                      = true,   -- variable frame rate (saves battery)
    -- vrr                      = 0,      -- VRR (Adaptive Sync): 0=off, 1=on, 2=fullscreen only
    -- mouse_move_enables_dpms  = false,
    -- key_press_enables_dpms   = false,
    -- animate_manual_resizes   = false,
    -- animate_mouse_windowdrag = true,
    -- focus_on_activate        = false,
    -- swallow_regex            = "",
    -- swallow_exception_regex  = "",
    -- no_direct_scanout        = false,
    -- exit_window_retains_fullscreen = false,
    -- initial_workspace_tracking = 1,
    -- middle_click_paste       = true,
  },
})
