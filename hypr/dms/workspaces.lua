------------------
-- workspaces  --
------------------

-- See https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/

-- "Smart gaps" / "No gaps when only one window"
-- Uncomment all three blocks below if you want this behavior.

-- hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 0, gaps_in = 0 })
-- hl.workspace_rule({ workspace = "f[1]",   gaps_out = 0, gaps_in = 0 })

-- hl.window_rule({
--   name  = "no-gaps-wtv1",
--   match = { float = false, workspace = "w[tv1]" },
--   border_size = 0,
--   rounding    = 0,
-- })

-- hl.window_rule({
--   name  = "no-gaps-f1",
--   match = { float = false, workspace = "f[1]" },
--   border_size = 0,
--   rounding    = 0,
-- })
--
hl.window_rule({
  name = "obs-float",
  match = { class = "com.obsproject.Studio" },
  float = true,
})

-- Or pin it to workspace 9 instead:
-- hl.window_rule({
--     name      = "obs-workspace",
--     match     = { class = "com.obsproject.Studio" },
--     workspace = "9",
-- })
