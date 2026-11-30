-- Extra autostart processes.
-- o.launch_on_start("my-service")

-- cua-driver native Wayland (Hyprland). X11 path cannot see native Chromium.
hl.env("CUA_DRIVER_RS_ENABLE_WAYLAND", "1")

-- Save Print Screen captures under Pictures/Screenshots instead of Pictures.
hl.env("OMARCHY_SCREENSHOT_DIR", os.getenv("HOME") .. "/Pictures/Screenshots")

-- After default autostart imports session PATH into systemd --user (Omarchy
-- bin first), put ~/.local/bin first so reminder timers hit the alarm wrapper.
-- Also place the boot layout: Herdr in Ghostty on 2, Chromium on 3, Obsidian on 4, Grok Bot on 5 (right monitor).
-- Use xdg-terminal-exec (not omarchy-launch-terminal-herdr) so uwsm-app stays
-- the exec child and the workspace rule still applies; Super+Return remains
-- the only other Herdr launch path, so other Ghostty windows stay shells.
hl.on("hyprland.start", function()
  hl.exec_cmd("sleep 3 && " .. os.getenv("HOME") .. "/.config/omarchy/hooks/post-boot.d/omarchy-local-bin-first-path.sh")
  hl.exec_cmd(o.launch("xdg-terminal-exec herdr"), { workspace = "2 silent" })
  hl.exec_cmd(o.launch("chromium"), { workspace = "3 silent" })
  hl.exec_cmd(o.launch("/usr/bin/obsidian"), { workspace = "4 silent" })
  -- Grok Bot on 5, and put workspace 5 on the right monitor (HDMI-A-1).
  -- One-time move at login, not a workspace rule, so 5 can still move later.
  hl.exec_cmd(o.launch("grok-bot"), { workspace = "5 silent" })
  hl.exec_cmd([[sleep 4 && hyprctl dispatch 'hl.dsp.workspace.move({ workspace = "5", monitor = "HDMI-A-1" })']])
end)
