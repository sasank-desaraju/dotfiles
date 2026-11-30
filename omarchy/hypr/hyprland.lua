-- Learn how to configure Hyprland: https://wiki.hypr.land/Configuring/Start/

-- Omarchy's bootstrap keeps path setup out of this user config.
dofile((os.getenv("OMARCHY_PATH") or "/usr/share/omarchy") .. "/default/hypr/bootstrap.lua")

-- Disable all Omarchy default bindings. Add your own in hypr/bindings.lua.
-- omarchy_default_bindings = false
--
-- Or disable only bindings for Omarchy's preinstalled apps/web apps while
-- keeping core window-manager bindings:
-- omarchy_preinstalled_bindings = false

-- Load Omarchy defaults.
require("default.hypr.omarchy")

-- Put your personal overrides in these files. They're loaded after Omarchy's
-- defaults so package updates can improve the defaults without rewriting your
-- ~/.config/hypr files.
require("hypr.monitors")
require("hypr.input")
require("hypr.bindings")
require("hypr.looknfeel")
require("hypr.autostart")

-- Global workspace compatibility from crmne/hyprmoncfg (bar unchanged).
require("hypr.community-global-workspaces")

-- Toggle config flags dynamically.
require("default.hypr.toggles")

-- Add any other personal Hyprland configuration below.
-- Treat ZSA Keymapp like a normal tiled window rather than a floating overlay.
o.window("keymapp", { tile = true, pin = false })

-- Keep Ghostty fully opaque, including when it is not focused.
o.window("com.mitchellh.ghostty", {
  tag = "-default-opacity",
  opacity = "1.0 override 1.0 override 1.0 override",
})

-- Keep native Zoom and every Zoom web-app route fully opaque.
o.window("^(zoom|.+-app\\.zoom\\.us__.*)$", {
  tag = "-default-opacity",
  opacity = "1.0 override 1.0 override 1.0 override",
})

-- Default float is 875x600, which is 66x20 cells in Ghostty here. btop needs 80x24.
o.window("org.omarchy.btop", { size = { 1100, 750 } })
o.window("org.omarchy.btop", { min_size = { 1100, 750 } })
-- o.window("qemu", { workspace = "5" })
