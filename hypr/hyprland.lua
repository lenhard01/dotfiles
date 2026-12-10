-- ~/.config/hypr/hyprland.lua
-- Migrated from hyprlang → Lua (Hyprland 0.55)
-- https://wiki.hypr.land/Configuring/Start/

--------------------
--- MONITORS
--------------------
-- hl.monitor({ output = "eDP-1",   disabled = true })
-- hl.monitor({ output = "HDMI-A-2", mode = "1920x1080@120", position = "auto", scale = 1 })
-- hl.monitor({ output = "eDP-1",   mode = "1366x768@60",   position = "auto", scale = 1 })

hl.monitor({
  output = "eDP-1",
  mode = "1366x768@60",
  position = "auto",
  scale = "auto"
})

-- hl.monitor({
--   output = "eDP-1",
--   mode = "1366x768@60",
--   position = "auto",
--   scale = "auto",
--   transform = 3,
-- })

--- -----------------
--- PROGRAMS
--- -----------------
local terminal = "ghostty"
local fileManager = "ghostty -e spf"
local menu = "rofi -show drun"
local browser = "zen-browser"

--------------------
--- AUTOSTART
--------------------

hl.on("hyprland.start", function ()
  hl.exec_cmd("hyprpaper")
  hl.exec_cmd("$HOME/.config/hypr/scripts/sync-lock-wallpaper.sh")
  hl.exec_cmd("hypridle")
  hl.exec_cmd("mako")
  hl.exec_cmd('batsignal -w 30 -c 15')
  hl.exec_cmd("dbus-update-activation-environment --systemd --all")
  hl.exec_cmd("bluetoothctl power off")
  hl.exec_cmd("systemctl --user start xdg-desktop-portal-hyprland")
  hl.exec_cmd("waybar")
  hl.dispatch(hl.dsp.exec_cmd(terminal, { workspace = "1 silent" }))
  hl.dispatch(hl.dsp.exec_cmd(browser, { workspace = "2 silent" }))
end)

--------------------
--- ENV VARS
--------------------
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("GTK_THEME", "Adwaita:dark")
hl.env("GLFW_IM_MODULE", "ibus")

--------------------
--- LOOK AND FEEL
--------------------
hl.config({
  general = {
    gaps_in = 5,
    gaps_out = 10,
    border_size = 0,
    col = {
      active_border = "rgb(D0B999)",
      inactive_border = "rgb(1E1C1F)"
    },
    resize_on_border = false,
    allow_tearing = true,
    layout = "dwindle"
  },
  decoration = {
    rounding = 8,
    rounding_power = 2,
    active_opacity = 1.0,
    inactive_opacity = 1.0,
    shadow = {
      enabled = false,
      range = 4,
      render_power = 3,
      color = 0xee1a1a1a
    },
    blur = {
      enabled = true,
      size = 3,
      new_optimizations = true,
      passes = 2,
      vibrancy = 0.1696
    }
  },
  animations = {
    enabled = true
  }
})

-- Curves (kept for when you re-enable animations)
hl.curve("easeOutQuint", { type = "bezier", points = { { 0.23, 1 }, { 0.32, 1 } } })
hl.curve("easeInOutCubic", { type = "bezier", points = { { 0.65, 0.05 }, { 0.36, 1 } } })
hl.curve("linear", { type = "bezier", points = { { 0, 0 }, { 1, 1 } } })
hl.curve("almostLinear", { type = "bezier", points = { { 0.5, 0.5 }, { 0.75, 1 } } })
hl.curve("quick", { type = "bezier", points = { { 0.15, 0 }, { 0.1, 1 } } })

hl.animation({ leaf = "global", enabled = true, speed = 4, bezier = "default" })
hl.animation({ leaf = "border", enabled = true, speed = 4, bezier = "default" })
hl.animation({ leaf = "windows", enabled = true, speed = 4, bezier = "default" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 4, bezier = "default" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 4, bezier = "default" })
hl.animation({ leaf = "fadeIn", enabled = true, speed = 4, bezier = "default" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 4, bezier = "default" })
hl.animation({ leaf = "fade", enabled = true, speed = 4, bezier = "default" })
hl.animation({ leaf = "layers", enabled = true, speed = 4, bezier = "default" })
hl.animation({ leaf = "layersIn", enabled = true, speed = 4, bezier = "default" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 4, bezier = "default" })
hl.animation({ leaf = "fadeLayersIn", enabled = true, speed = 4, bezier = "default" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 4, bezier = "default" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 4, bezier = "default" })
hl.animation({ leaf = "workspacesIn", enabled = true, speed = 4, bezier = "default" })
hl.animation({ leaf = "workspacesOut", enabled = true, speed = 4, bezier = "default" })
hl.animation({ leaf = "zoomFactor", enabled = true, speed = 4, bezier = "default" })

hl.config({
  dwindle = {
    -- pseudotile removed in 0.55 (was a no-op)
    preserve_split = true
  }
})

hl.config({
  master = {
    new_status = "master"
  }
})

hl.config({
  misc = {
    force_default_wallpaper = 0,
    disable_hyprland_logo = true,
    vrr = 1
    -- vfr moved to debug: in 0.55
  },
  debug = {
    vfr = true
  }
})

--------------------
--- INPUT
--------------------
hl.config({
  input = {
    kb_layout = "us",
    kb_variant = "",
    kb_model = "",
    kb_options = "caps:escape",
    kb_rules = "",
    follow_mouse = 1,
    sensitivity = 0,
    touchpad = {
      natural_scroll = false
    }
  }
})

hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })

hl.device({ name = "epic-mouse-v1", sensitivity = -0.5 })

--------------------
--- KEYBINDINGS
--------------------
local mainMod = "SUPER"

-- Apps / session
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(
  mainMod .. " + M",
  hl.dsp.exec_cmd(
    "command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"
  )
)
hl.bind(mainMod .. "+ CTRL + RETURN", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + Space", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(browser))
hl.bind(
  mainMod .. " + R", hl.dsp.exec_cmd(os.getenv("HOME") .. "/.config/hypr/scripts/reload-waybar.sh")
)
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = 0 }))

-- Screenshot / color picker
hl.bind(
  "CTRL + SHIFT + C",
  hl.dsp.exec_cmd(os.getenv("HOME") .. "/.local/bin/hyprshot --freeze -m region --clipboard-only")
)
hl.bind(mainMod .. " + H", hl.dsp.exec_cmd("hyprpicker --autocopy --format=hex"))

-- Move focus
hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))

-- Switch workspaces / move windows to workspaces
for i = 1, 9 do
  hl.bind(mainMod .. " + " .. i, hl.dsp.focus({ workspace = i }))
  hl.bind(mainMod .. "+ SHIFT + " .. i, hl.dsp.window.move({ workspace = i }))
end
hl.bind(mainMod .. " + 0", hl.dsp.focus({ workspace = 10 }))
hl.bind(mainMod .. " + SHIFT + 0", hl.dsp.window.move({ workspace = 10 }))

-- Scroll through workspaces
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mouse
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Move windows (keyboard)
hl.bind(mainMod .. " + SHIFT + W", hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + A", hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ direction = "down" }))
hl.bind(mainMod .. " + SHIFT + D", hl.dsp.window.move({ direction = "right" }))
hl.bind(mainMod .. " + SHIFT + up", hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + left", hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + down", hl.dsp.window.move({ direction = "down" }))
hl.bind(mainMod .. " + SHIFT + right", hl.dsp.window.move({ direction = "right" }))

-- Resize windows (keyboard)
hl.bind(mainMod .. " + W", hl.dsp.window.resize({ x = "0", y = "-100", relative = true }))
hl.bind(mainMod .. " + A", hl.dsp.window.resize({ x = "-100", y = "0", relative = true }))
hl.bind(mainMod .. " + S", hl.dsp.window.resize({ x = "0", y = "100", relative = true }))
hl.bind(mainMod .. " + D", hl.dsp.window.resize({ x = "100", y = "0", relative = true }))

-- Media keys (locked + repeating)
local le = { locked = true, repeating = true }
hl.bind(
  "XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), le
)
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), le)
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), le)
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), le)
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), le)
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), le)

-- Media control (locked only)
local l = { locked = true }
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), l)
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), l)
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), l)
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), l)

--------------------
--- WINDOW RULES
--------------------
hl.window_rule({
  name = "suppress-maximize-events",
  match = { class = ".*" },
  suppress_event = "maximize"
})

hl.window_rule({
  name = "fix-xwayland-drags",
  match = {
    class = "^$",
    title = "^$",
    xwayland = true,
    float = true,
    fullscreen = false,
    pin = false
  },
  no_focus = true
})

hl.window_rule({
  name = "move-hyprland-run",
  match = { class = "hyprland-run" },
  float = true,
  move = "20 monitor_h-120"
})

hl.window_rule({
  name = "TETR.IO optimizations",
  match = { class = "^tetrio-desktop$" },
  idle_inhibit = "focus",
  fullscreen = true,
  immediate = true,
  no_blur = true,
  no_shadow = true,
  no_anim = true
})

hl.window_rule({
  name = "Ghostty optimizations",
  match = { class = "^com.mitchellh.ghostty$" },
  fullscreen = false,
  immediate = true,
  no_blur = false,
  no_shadow = true,
  no_anim = false,
  keep_aspect_ratio = true
})

hl.window_rule({
  name = "Zen Browser optimizations",
  match = { class = "^zen$" },
  immediate = true,
  no_blur = false,
  no_shadow = true,
  no_anim = false
})

hl.window_rule({
  name = "Pomatez",
  match = { class = "^pomatez$" },
  float = true,
  center = true,
  pin = false,
  size = { 420, 600 }
})
