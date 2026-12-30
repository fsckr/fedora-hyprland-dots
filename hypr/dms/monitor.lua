---------------
-- monitor  --
---------------

-- See https://wiki.hypr.land/Configuring/Basics/Monitors/

hl.monitor({
  output = "",            -- "" = all outputs; or e.g. "DP-1" with mode = "2560x1440@144"
  mode = "preferred",
  position = "auto",
  scale = "auto",

  -- NVIDIA / display options (uncomment as needed)
  -- vrr      = 1,        -- Variable Refresh Rate: 0=off, 1=on, 2=fullscreen only
  -- bitdepth = 10,       -- 10-bit color (requires HDR-capable monitor and driver support)
  -- cm       = "hdr",    -- Color management: "hdr", "sdr", "auto"

  -- Additional monitors — add more hl.monitor({}) blocks here if needed
  -- hl.monitor({ output = "HDMI-A-1", mode = "preferred", position = "auto", scale = "auto" })
})
