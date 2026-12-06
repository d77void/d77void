## Hello

Thank you for trying d77void whiplash edition.

whiplash is my xmonad-style tiling window manager with a Haskell brain. It
runs both as a Wayland compositor and as an X11 window manager, and this ISO
ships both sessions, picked at the login screen:

- **Whiplash** (Wayland), with Utumno, my Quickshell shell for Wayland:
  bar, launcher, wallpaper picker, session menu, dashboard, AI panel and
  volume/brightness OSD, driven through the qsd77 CLI.
- **Whiplash · X11** (Xorg), with ATG (At the Gates), the same idea as a
  Quickshell shell for Xorg.

In both, the screen is locked after 5 minutes idle (amorphis-idle): by
Utumno's locker on Wayland and by Amorphis on X11. Kantele (in the menu)
edits whiplash's settings from a GUI and changes or turns off the shell of
each session.

To install use Calamares from the menu.

## Your settings

- ~/.config/whiplash/config.toml: one file for both sessions; the [x11]
  tables at the end hold what differs on Xorg. whiplash reloads it on save.
  Every option, with comments, is in /usr/share/whiplash/config.toml.
- ~/.config/amorphis/: idle timeout and the X11 lock screen's look.
- ~/.config/kantele/: the shell chosen for each session.

The keyboard layout is "us". To change it, edit [keyboard] in config.toml
(for example layout = "pt") and save.

If something misbehaves, the log is ~/.local/state/whiplash/whiplash.log
(the previous session's is whiplash.log.old).

## After Install

Don't forget to run d77-welcome after install.

I strongly advise you to uninstall Calamares using d77-welcome.

## Keybinds

mod is alt.

alt + shift + return -> terminal (alacritty)

alt + p -> menu (wmenu on Wayland, dmenu on X11)

alt + s -> scratchpad terminal

alt + j / alt + k -> focus next/previous window

alt + shift + j / alt + shift + k -> swap window next/previous

alt + return -> swap with master

alt + h / alt + l -> shrink/grow master area

alt + t / alt + w / alt + m -> tall / wide / full layout

alt + space -> cycle layout

alt + shift + space -> toggle floating

alt + e -> fullscreen

alt + tab -> previous workspace

alt + 1..9 -> focus workspace

alt + shift + 1..9 -> move window to workspace

alt + , / alt + . -> focus previous/next screen

alt + shift + , / alt + shift + . -> move window to previous/next screen

alt + shift + c -> close window

alt + shift + r -> reload config

alt + shift + q -> quit

alt + left drag / right drag -> move / resize window

super + space or super + p -> launcher

super + r -> d77run

super + n -> dashboard

super + y -> wallpaper picker

super + x -> session menu

super + t or super + z -> lock screen

super + a -> AI panel (Wayland)

print -> screenshot to ~/screenshot-<date>.png

3-finger swipe left/right -> previous/next workspace

If you want to dig more, clone https://github.com/dani-77/whiplash and play
with it.
