hl.env("XCURSOR_SIZE", "24")
hl.env("XCURSOR_THEME", "Breeze")
hl.env("HYPRCURSOR_SIZE", "24")

hl.env("GDK_BACKEND, wayland", "x11, *")
-- hl.env("GDK_SCALE", "1")
-- hl.env("GDK_DPI_SCALE, "1.5")

hl.env("QT_QPA_PLATFORM", "wayland;xcb")
hl.env("QT_AUTO_SCREEN_SCALE_FACTOR", "1")
-- hl.env("QT_ENABLE_HIGHDPI_SCALING", "1")
hl.env("QT_WAYLAND_DISABLE_WINDOWDECORATION", "1")

hl.env("SDL_VIDEODRIVER, wayland", "x11")

hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_TYPE", "wayland")
hl.env("XDG_SESSION_DESKTOP", "Hyprland")

hl.env("ELECTRON_OZONE_PLATFORM_HINT", "auto")

hl.env("DXVK_HDR", "1")
hl.env("ENABLE_HDR_WSI", "1")
