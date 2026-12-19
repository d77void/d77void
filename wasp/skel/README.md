## Hello

Thank you for trying d77void wasp edition.

This ISO uses wasp — a dwl fork (dwm for Wayland) with a live-reloadable
Lua config (no recompile needed, just `mod+shift+r`) — together with
Frost, my Wayland shell written in Rust (bar, launcher, dashboard,
wallpaper picker, OSD and lock screen).

To install use Calamares from the menu.

## Keybinds

alt + shift + return -> terminal

alt + p -> menu

alt + grave (`) -> scratchpad terminal

alt + j / alt + k -> focus next/previous window

alt + shift + j / alt + shift + k -> swap window next/previous

alt + t / alt + f / alt + m / alt + r -> tile / floating / monocle / dwindle layout

alt + shift + space -> toggle floating

alt + space -> cycle layout

alt + h / alt + l -> shrink/grow master column

alt + i / alt + d -> increase/decrease master count

alt + 1..9 -> focus workspace

alt + shift + 1..9 -> move window to workspace

super + space -> launcher

super + r -> d77run

super + a -> dashboard

super + v -> clipboard history

super + t -> lock screen

super + x -> session menu

super + y -> wallpaper picker

alt + shift + r -> reload config

alt + shift + q -> quit wasp

## Idle

After 5 minutes without input the screen locks (Frost's lock screen, as
super + t), after 5.5 it turns off, and it always locks before suspending.
amorphis-idle does this; change it in ~/.config/amorphis/idle.toml.

## wasp tweaks

To alter the autostart programs, add/swap keybinds and keyboard layout
configure ~/.config/wasp/config.lua ; the file is self explanatory and
with several examples already configured.

Have fun!
