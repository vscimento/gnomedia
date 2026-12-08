# gnomedia

**gnomedia** is a small GNOME top-bar app that turns **Page Up** into *next track* and **Page Down** into *previous track*, only while you want it to. It's like an AutoHotkey remap, but for GNOME on Linux, and it works on Wayland.

- Open **gnomedia** from the app menu, and a music icon appears in the top bar.
- Click the icon to **pause** or **resume** the keys, or to **quit**.
- While it's paused or closed, PgUp/PgDown work normally.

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

## Changing the keys

The keys are set in one block near the top of the `gnomedia` file:

```python
KEYS = {
    BASE + "gnomedia-next/": ("gnomedia: next",     "playerctl next",     "Page_Up"),
    BASE + "gnomedia-prev/": ("gnomedia: previous", "playerctl previous", "Page_Down"),
}
```

Each line has three parts: a name (it shows up in GNOME Settings), the command that runs, and the key.

**1. Pick the new keys.** Replace `Page_Up` / `Page_Down` with any GNOME key name. Some examples:

| You want             | Write                   |
| -------------------- | ----------------------- |
| F9                   | `F9`                    |
| Ctrl + →             | `<Control>Right`        |
| Ctrl + ←             | `<Control>Left`         |
| Super + N            | `<Super>n`              |
| Ctrl + Alt + Page Up | `<Control><Alt>Page_Up` |
| Media "next" key     | `XF86AudioNext`         |

Modifiers are `<Control>`, `<Alt>`, `<Shift>` and `<Super>`, and you can combine them. Avoid a plain letter or number with no modifier, because that key would stop typing anywhere while gnomedia is active.

Not sure what a key is called? In **Settings → Keyboard → View and Customize Shortcuts → Custom Shortcuts**, add a temporary shortcut and press the key, then run:

```bash
gsettings get org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0/ binding
```

Change `custom0` to the number of the shortcut you added. Delete the temporary shortcut when you're done.

**2. (Optional) Change what the keys do.** Any `playerctl` command works, for example:

| Action          | Command                        |
| --------------- | ------------------------------ |
| Play / pause    | `playerctl play-pause`         |
| Volume up 5%    | `playerctl volume 0.05+`       |
| Seek forward 10s| `playerctl position 10+`       |
| Only Spotify    | `playerctl -p spotify next`    |

To add a third key, copy a line and give it a new path, for example `BASE + "gnomedia-play/"`.

**3. Reinstall and restart.** Quit gnomedia from its icon, then run:

```bash
./install.sh
```

Then open **gnomedia** again from the app menu.

Example: Ctrl + → for next and Ctrl + ← for previous:

```python
KEYS = {
    BASE + "gnomedia-next/": ("gnomedia: next",     "playerctl next",     "<Control>Right"),
    BASE + "gnomedia-prev/": ("gnomedia: previous", "playerctl previous", "<Control>Left"),
}
```

## Uninstall

```bash
./uninstall.sh
```

## How it works

While it's active, the app adds GNOME custom keyboard shortcuts for the keys in `KEYS`. It removes them when you pause or quit, and also the next time it starts if a previous session didn't clean up.
