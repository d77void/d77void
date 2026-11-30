-- d77void pmMac edition: spitfire with the pmMac desktop shell.
--
-- spitfire reloads this file with Mod+Shift+R or `spitfirectl reload`.
-- pmMac's own shortcuts and its window look come from the two files
-- loaded at the end; put your own changes after them to override.

-- Keyboard layout: the system's, as set by the installer (or localectl)
-- in /etc/X11/xorg.conf.d/00-keyboard.conf; xkbcommon's default ("us")
-- when that file doesn't exist. Set the fields here to choose another.
local xkb = { layout = "", variant = "", model = "", options = "" }
local file = io.open("/etc/X11/xorg.conf.d/00-keyboard.conf")
if file then
  for line in file:lines() do
    local key, value = line:match('Option%s+"Xkb(%a+)"%s+"([^"]*)"')
    if key then
      xkb[key:lower()] = value
    end
  end
  file:close()
end
spitfire.keyboard = { layout = xkb.layout, variant = xkb.variant, model = xkb.model,
  options = xkb.options, repeat_delay = 600, repeat_rate = 25 }
spitfire.focus_follows_mouse = false

-- What the Niri config's environment {} set: Qt apps follow the GTK theme
-- and use Wayland, Electron apps run on Wayland, and scripts know the
-- terminal. Every app spitfire starts inherits these (spitfire 0.9.6+).
spitfire.environment = {
  QT_QPA_PLATFORM = "wayland;xcb",
  QT_QPA_PLATFORMTHEME = "gtk3",
  QT_QPA_PLATFORMTHEME_QT6 = "gtk3",
  ELECTRON_OZONE_PLATFORM_HINT = "auto",
  TERMINAL = "alacritty",
}

spitfire.anim = { enabled = true, duration = 200 }

-- Every workspace starts in the scrolling "paper" layout, as on Niri
-- (spitfire 0.10+). Mod+W cycles through the others.
spitfire.layout.default = "paper"

-- Applications
spitfire.bind("Mod4", "t", function() spitfire.spawn("alacritty") end, "Open a terminal")
spitfire.bind("Mod4", "Return", function() spitfire.spawn("alacritty") end)
spitfire.bind("Mod4", "o", function() spitfire.spawn("d77run") end, "Run dialog")
spitfire.bind("Ctrl+Alt", "Delete", function() spitfire.spawn("alacritty -e htop") end)

-- pmMac panels (the Mod+Ctrl variants come from spitfire-pmmac.lua)
spitfire.bind("Mod4", "space", function() spitfire.spawn("qsd77 launcher -c pmmac") end, "Search")
spitfire.bind("Mod4", "a", function() spitfire.spawn("qsd77 dashboard -c pmmac") end, "Control Center")
spitfire.bind("Mod4", "y", function() spitfire.spawn("qsd77 wallpaper -c pmmac") end, "Wallpapers")
spitfire.bind("Mod4", "x", function() spitfire.spawn("qsd77 session -c pmmac") end, "Session menu")

-- Overview
spitfire.bind("Mod4", "d", function() spitfire.workspace.toggle_overview() end, "Overview")
spitfire.bind("Mod4", "Tab", function() spitfire.workspace.toggle_overview() end)

-- Session
spitfire.bind("Mod4+Shift", "e", function() spitfire.quit() end, "Quit spitfire")
spitfire.bind("Mod4+Shift", "r", function() spitfire.reload() end, "Reload the configuration")
spitfire.bind("Mod4+Shift", "slash", function() spitfire.hotkeys() end, "Show these hotkeys")
spitfire.bind("", "XF86AudioMicMute", function() spitfire.spawn("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle") end)

-- Windows
spitfire.bind("Mod4", "q", function() spitfire.window.close() end, "Close the window")
spitfire.bind("Mod4+Shift", "f", function() spitfire.window.toggle_fullscreen() end, "Fullscreen")
spitfire.bind("Mod4", "Right", function() spitfire.window.focus_next() end, "Focus the next window")
spitfire.bind("Mod4", "Left", function() spitfire.window.focus_prev() end, "Focus the previous window")
spitfire.bind("Mod4", "j", function() spitfire.window.focus_next() end)
spitfire.bind("Mod4", "k", function() spitfire.window.focus_prev() end)
spitfire.bind("Mod4+Shift", "Right", function() spitfire.window.swap_next() end, "Move the window forward")
spitfire.bind("Mod4+Shift", "Left", function() spitfire.window.swap_prev() end, "Move the window back")
spitfire.bind("Mod4+Shift", "l", function() spitfire.window.swap_next() end)
spitfire.bind("Mod4+Shift", "h", function() spitfire.window.swap_prev() end)
spitfire.bind("Alt", "Tab", function() spitfire.window.focus_next() end)
spitfire.bind("Alt+Shift", "Tab", function() spitfire.window.focus_prev() end)

-- Layouts: tile (master and stack), monocle, fibonacci, floating.
spitfire.bind("Mod4", "f", function() spitfire.layout.set("monocle") end, "Monocle layout")
spitfire.bind("Mod4", "w", function() spitfire.layout.cycle() end, "Next layout")
spitfire.bind("Mod4+Shift", "t", function() spitfire.layout.set("floating") end, "Floating layout")
spitfire.bind("Mod4+Ctrl", "p", function() spitfire.layout.set("scroller") end, "Scrolling (paper) layout")
spitfire.bind("Mod4", "r", function() spitfire.window.cycle_width() end, "Column width (paper layout)")
spitfire.bind("Mod4", "l", function() spitfire.mfact.inc(0.05) end, "Wider main area")
spitfire.bind("Mod4", "h", function() spitfire.mfact.inc(-0.05) end, "Narrower main area")
spitfire.bind("Mod4", "Equal", function() spitfire.mfact.inc(0.05) end)
spitfire.bind("Mod4", "Minus", function() spitfire.mfact.inc(-0.05) end)
spitfire.bind("Mod4", "i", function() spitfire.nmaster.inc(1) end)
spitfire.bind("Mod4+Shift", "i", function() spitfire.nmaster.inc(-1) end)

-- Workspaces: Mod+number to switch, Mod+Shift+number to move the window
-- (Mod+Shift+3/4/5 take screenshots instead, as on a Mac).
for i = 1, 9 do
  spitfire.bind("Mod4", tostring(i), function() spitfire.workspace.focus(i) end)
  spitfire.bind("Mod4+Shift", tostring(i), function() spitfire.workspace.move_window(i) end)
end
spitfire.bind("Mod4", "Page_Down", function() spitfire.workspace.next() end)
spitfire.bind("Mod4", "Page_Up", function() spitfire.workspace.prev() end)
spitfire.bind("Mod4", "u", function() spitfire.workspace.next() end)
spitfire.bind("Mod4", "p", function() spitfire.workspace.prev() end)
spitfire.wheel("Mod4", "down", function() spitfire.workspace.next() end)
spitfire.wheel("Mod4", "up", function() spitfire.workspace.prev() end)
spitfire.gesture(3, "left", function() spitfire.workspace.next() end)
spitfire.gesture(3, "right", function() spitfire.workspace.prev() end)
spitfire.gesture(4, "up", function() spitfire.workspace.toggle_overview() end)

-- Screenshots through pmMac (thumbnail and clipboard included)
spitfire.bind("", "Print", function() spitfire.spawn("qsd77 ipc call screenshot selection -c pmmac") end)
spitfire.bind("Ctrl", "Print", function() spitfire.spawn("qsd77 ipc call screenshot screen -c pmmac") end)
spitfire.bind("Alt", "Print", function() spitfire.spawn("qsd77 ipc call screenshot window -c pmmac") end)

-- Floating windows
for _, app_id in ipairs({ "qt-sudo", "d77run", "nmtui-float", "org.gnome.Calculator",
    "gnome-calculator", "galculator", "blueman-manager", "xdg-desktop-portal", "zoom" }) do
  spitfire.rule({ app_id = app_id, floating = true, centered = true })
end

-- Session services. pmMac itself is started by spitfire-pmmac.lua.
spitfire.autostart({
  "pipewire",
  "udiskie -at",
  "/usr/libexec/polkit-mate-authentication-agent-1",
  "xdg-user-dirs-update",
  "xdg-user-dirs-gtk-update",
  "~/./.auto.sh",
  -- Lock with pmMac's lock screen after 10 minutes idle and before suspend.
  "swayidle -w timeout 600 'pmmac lock' before-sleep 'pmmac lock'",
})

-- pmMac: starts the shell and adds its shortcuts (search, control center,
-- wallpaper, session menu, lock screen, screenshots, volume and
-- brightness keys), then gives windows pmMac's look.
dofile("/usr/share/quickshell/pmmac/spitfire-pmmac.lua")
dofile("/usr/share/quickshell/pmmac/colours-pmMac.lua")
