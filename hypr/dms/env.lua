-----------
-- env   --
-----------

-- Environment variables set before the display server initializes
-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Environment-variables/

-- Note: cursor-related env vars (XCURSOR_SIZE, HYPRCURSOR_SIZE) are in cursors.lua

-- ===========================
-- NVIDIA (tested with the open kernel modules, driver 550+)
-- ===========================
-- See https://wiki.hypr.land/Nvidia/

-- [Arch/NVIDIA only] hl.env("LIBVA_DRIVER_NAME", "nvidia") -- VA-API hardware video acceleration via NVIDIA
hl.env("XDG_SESSION_TYPE", "wayland")
-- [Arch/NVIDIA only] hl.env("GBM_BACKEND", "nvidia-drm") -- GBM backend for NVIDIA
-- [Arch/NVIDIA only] hl.env("__GLX_VENDOR_LIBRARY_NAME", "nvidia") -- Force GLX to use NVIDIA
-- [Arch/NVIDIA only] hl.env("NVD_BACKEND", "direct") -- Better VA-API performance; requires driver 550+

-- NOT needed on driver 530+ — hardware cursors work correctly
-- hl.env("WLR_NO_HARDWARE_CURSORS", "1")

-- NOT needed — Hyprland manages VRR/G-Sync directly via the vrr option in misc.lua
-- hl.env("__GL_GSYNC_ALLOWED", "0")
-- hl.env("__GL_VRR_ALLOWED", "0")

-- ===========================
-- Toolkit / Backend
-- ===========================

-- Force Wayland backend for most toolkits
-- hl.env("GDK_BACKEND", "wayland,x11,*")        -- GTK: prefer Wayland, fallback to X11
-- hl.env("QT_QPA_PLATFORM", "wayland;xcb")       -- Qt: prefer Wayland, fallback to XCB
-- hl.env("SDL_VIDEODRIVER", "wayland")            -- SDL2 apps
-- hl.env("CLUTTER_BACKEND", "wayland")            -- Clutter apps

-- ===========================
-- Qt theming
-- ===========================
hl.env("QT_AUTO_SCREEN_SCALE_FACTOR", "1")
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct") -- or "gtk2" depending on your setup
-- hl.env("QT_WAYLAND_DISABLE_WINDOWDECORATION", "1")
hl.env("QT_QPA_PlATFORMTHEME_QT6", "qt6ct")

-- ===========================
-- XDG
-- ===========================
-- hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
-- hl.env("XDG_SESSION_TYPE", "wayland")
-- hl.env("XDG_SESSION_DESKTOP", "Hyprland")

-- ===========================
-- Electron / Chromium apps
-- ===========================
-- hl.env("ELECTRON_OZONE_PLATFORM_HINT", "auto")  -- enables Wayland for Electron apps

-- ===========================
-- Mozilla / Firefox
-- ===========================
hl.env("MOZ_ENABLE_WAYLAND", "1")
