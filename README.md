# gnomedia

**Music Keys** is a small GNOME top-bar app that turns **Page Up** into *next track* and **Page Down** into *previous track*, only while you want it to. It's like an AutoHotkey remap, but for GNOME on Linux, and it works on Wayland.

- Open **Music Keys (PgUp/PgDown)** from the app menu, and an icon appears in the top bar.
- Use the icon menu to pause (untick **Active**) or **Turn off and quit**.
- While it's off, PgUp/PgDown work normally.

It works with any MPRIS player (Spotify, Firefox/Chrome, VLC, Rhythmbox…) through `playerctl`.

## Requirements

GNOME with the AppIndicator extension enabled. On Debian:

```bash
sudo apt install playerctl gir1.2-ayatanaappindicator3-0.1 gnome-shell-extension-appindicator
```

## Install

```bash
gh repo clone vscimento/gnomedia && cd gnomedia
```

Then:


```bash
./install.sh
```

The script installs to `~/.local/bin` and `~/.local/share/applications`, so it doesn't need root.

## Uninstall

```bash
./uninstall.sh
```

## How it works

While it's active, the app adds two GNOME custom keyboard shortcuts (`Page_Up` → `playerctl next`, `Page_Down` → `playerctl previous`). It removes them when you pause or quit, and also the next time it starts if a previous session didn't clean up.
