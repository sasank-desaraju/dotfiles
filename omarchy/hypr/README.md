# Global workspaces after Omarchy 4.5

Omarchy 4.5 switched Hyprland to per-monitor workspaces.
This folder is the desktop copy that puts global workspaces back.
SUPER+1 through SUPER+10 open the same workspace no matter which monitor is focused.
A workspace can move freely between monitors.
This was taken from Hyprland 0.56.2 with the Lua config in `~/.config/hypr`.
This repository is public, so do not add tokens, keys, or passwords here.

## Files

`community-global-workspaces.lua` is the shim, adapted from crmne/hyprmoncfg.
It turns off Omarchy's monitor-local workspace reconcile.
It rebinds SUPER, SUPER+SHIFT, and SUPER+SHIFT+ALT number keys, plus TAB, scroll, and the arrow keys, to global dispatchers.
`hyprland.lua` is the live config.
The line that matters there is `require("hypr.community-global-workspaces")` after the other personal overrides.
`monitors.lua` is the three-monitor layout: DP-2 left portrait, DP-3 center 2560x1440, HDMI-A-1 right.
That file has no persistent workspace-to-monitor rules, so workspaces stay free to move.
`bindings.lua` is the full binding file.
Its workspace keys are hjkl move-workspace-to-monitor, per-monitor cycling (`m+1` / `m-1`) on SUPER+code:35 and SUPER+code:34, and SUPER+M rebound to maximize.
`autostart.lua` starts Herdr on 2, Chromium on 3, Obsidian on 4, and Grok Bot on 5.
It then moves workspace 5 to HDMI-A-1 once at login, so that workspace can still move later.
`global-workspaces.lua.disabled` is an earlier attempt kept for reference.
Leave that file unloaded.

## Install

Stow does not link this folder into `~/.config/hypr`.
Copy `community-global-workspaces.lua` into `~/.config/hypr`.
Add this line to `~/.config/hypr/hyprland.lua` after `require("hypr.autostart")` and before `require("default.hypr.toggles")`.

```lua
require("hypr.community-global-workspaces")
```

Remove any persistent `hl.workspace_rule` that pins a workspace to a monitor.
Copy `monitors.lua`, `bindings.lua`, or `autostart.lua` only when you want this desk's screens, keys, and boot apps.
The checked-in `hyprland.lua` is the full live file, including that require line, when you want this desktop's exact Hyprland config.
Reload Hyprland.

## Undo

Remove the `require("hypr.community-global-workspaces")` line from `~/.config/hypr/hyprland.lua`.
Delete `~/.config/hypr/community-global-workspaces.lua`.
Reload Hyprland.
Omarchy's per-monitor workspaces apply again.

## If an update renames the hooks

The shim runs only when `o` and `o.workspaces` are tables, `o.workspaces.reconcile` is a function, and `o.rebind` is a function.
It then stores each dispatcher label on `o.bind_expressions`.
If an update renames `o.workspaces` or `o.rebind`, that guard skips the shim and per-monitor workspaces stay in effect.
If an update renames only `o.bind_expressions`, the guard still passes and the config errors on that write.
Check `o.workspaces`, `o.rebind`, and `o.bind_expressions` in the new Omarchy Lua before editing the shim.
