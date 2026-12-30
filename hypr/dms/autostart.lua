-----------------
--- autostart ---
-----------------

-- See https://wiki.hypr.land/Configuring/Basics/Autostart/

hl.on("hyprland.start", function()
  -- Export all env vars to the systemd user session and D-Bus.
  hl.exec_cmd("dbus-update-activation-environment --systemd --all")
  -- Activate the Hyprland session target; dms.service is WantedBy this target.
  hl.exec_cmd("systemctl --user start hyprland-session.target")
  -- Activate hyprpolkitagent
  hl.exec_cmd("systemctl --user enable --now hyprpolkitagent.service")
  -- Portal / Wayland environment
  hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
  -- Ensure portals restart cleanly
  hl.exec_cmd("systemctl --user import-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
  -- Activate polkit-kde-agent
  -- [not on Fedora yet] hl.exec_cmd("exec-once= /usr/lib/polkit-kde-authentication-agent-1")
  -- Secret Service provider. Electron's safeStorage has no backend on Hyprland
  -- without this, which breaks Claude Desktop's workspace trust allowlist.
  -- [not on Fedora yet] hl.exec_cmd("gnome-keyring-daemon --start --components=secrets")
  -- Start noctalia
  -- [not on Fedora yet] hl.exec_cmd("noctalia")
  -- Speech to text. Tray only; SUPER+D drives it over the CLI (see dms/binds.lua).
  -- [not on Fedora yet] hl.exec_cmd("handy --start-hidden")
  -- Load enabled hyprpm plugins (e.g. HyprWindowShade) into the session.
  -- [not on Fedora yet] hl.exec_cmd("hyprpm reload -n")
end)
