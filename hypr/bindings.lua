-- Keep only your personal keybinding overrides here. Add new bindings with
-- o.bind or replace defaults with o.rebind.

hl.unbind("SUPER + SHIFT + B")
hl.unbind("SUPER + SHIFT + ALT + B")
hl.unbind("SUPER + CTRL + RETURN")
hl.unbind("SUPER + CTRL + K")
hl.unbind("SUPER + CTRL + Z")
hl.unbind("SUPER + CTRL + ALT + Z")
hl.unbind("SUPER + code:61")
hl.unbind("SUPER + ALT + code:61")
hl.unbind("SUPER + W")
hl.unbind("SUPER + O")
hl.unbind("ALT + SPACE")
hl.unbind("ALT + Alt_R")
hl.unbind("ISO_Level3_Shift")

o.rebind("SUPER + SHIFT + S", "Capture screen region", "omarchy capture screenshot region")
o.rebind("SUPER + SHIFT + I", "Instagram", "omarchy-launch-webapp https://instagram.com")
o.rebind("SUPER + SHIFT + P", "Proton Mail", "omarchy-launch-webapp https://mail.proton.me")
o.rebind("SUPER + SHIFT + G", "Github", "omarchy-launch-webapp https://github.com")

o.bind("SUPER + SHIFT + D", "Discord", "omarchy-launch-webapp https://discord.com/app")
o.bind("ALT + CTRL + SPACE", "Switch keyboard layout", "hyprctl switchxkblayout all next")
o.bind("Menu", "Start dictation (push-to-talk)", "omarchy dictation start")
o.bind("Menu", "Stop dictation (push-to-talk)", "omarchy dictation stop", { release = true })

-- See current bindings and descriptions:
--   omarchy menu keybindings --print

-- To disable every Omarchy default binding, set this in
-- ~/.config/hypr/hyprland.lua before require("default.hypr.omarchy"), then add
-- only the bindings you want below:
--   omarchy_default_bindings = false

-- To disable only the preinstalled app/webapp bindings, set this in the same
-- place in ~/.config/hypr/hyprland.lua:
--   omarchy_preinstalled_bindings = false

-- Add a new binding. xdg-terminal-exec opens the default terminal.
-- o.bind("SUPER + SHIFT + R", "SSH", "xdg-terminal-exec -e ssh your-server")

-- Change an existing binding. o.rebind takes the same arguments as o.bind.
-- This example replaces the default file manager with Flea.
-- o.rebind("SUPER + SHIFT + F", "File manager", { launch = "flea" })

-- Disable a default binding without replacing it.
-- hl.unbind("SUPER + SHIFT + B")

-- Logitech MX Keys examples:
-- o.bind("SUPER + H", nil, "voxtype record toggle")
-- o.bind("SUPER + PERIOD", nil, { panel = "omarchy.emojis" })
