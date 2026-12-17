# Splash screen for Hyprland

A KDE-style splash screen: a small QML window that sits above everything, plays an
animation when Hyprland starts, fades out and quits. No plugin, no daemon.

## Requirements

Tested on Arch Linux with Hyprland 0.57.

```sh
sudo pacman -S qt6-declarative layer-shell-qt qt6-imageformats
```

- `qt6-declarative`: the `qml` runner
- `layer-shell-qt`: lets the window sit on the overlay layer
- `qt6-imageformats`: WebP support

## Install

```sh
git clone <this repo> hyprland-splash
cp -r hyprland-splash/splash ~/.config/hypr/
```

Then add your own animation as `~/.config/hypr/splash/splash.webp`
(1920x1080 works well). None is included.

## Test it without logging out

```sh
/usr/lib/qt6/bin/qml ~/.config/hypr/splash/splash.qml
```

## Start it with Hyprland

Put it first in your autostart, so it covers the desktop while everything else loads.

`hyprland.lua`:

```lua
hl.on("hyprland.start", function ()
  hl.exec_cmd("/usr/lib/qt6/bin/qml " .. os.getenv("HOME") .. "/.config/hypr/splash/splash.qml")
  -- the rest of your autostart
end)
```

`hyprland.conf`:

```ini
exec-once = /usr/lib/qt6/bin/qml ~/.config/hypr/splash/splash.qml
```

## How it works

In `splash.qml`:

- `LayerShell.Window.layer: LayerOverlay` draws above bars and windows.
- Anchoring all four edges makes it full screen. `exclusionZone: -1` makes it
  cover bars too, instead of sitting beside them.
- `AnimatedImage` plays the animation.
- `SequentialAnimation` waits, fades out, then calls `Qt.quit()`.

## Customize

| What | Where in `splash.qml` |
|------|-----------------------|
| How long it stays | `PauseAnimation { duration: 4000 }` (ms) |
| Fade-out speed | `NumberAnimation { ... duration: 600 }` (ms) |
| Background color | `color: "#313131"` |
| Animation file (GIF works too) | `source: "splash.webp"` |
| Cropping or letterboxing | `fillMode` |
| Smooth scaling | `smooth: false` (keeps pixel art sharp) |

## Notes

- It shows on one monitor only.
- Hyprland's `disable_splash_rendering` option is unrelated: it controls the
  text drawn on Hyprland's default wallpaper.
