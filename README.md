# gnomedia

GNOME top-bar app that turns **Page Up** into *next track* and **Page Down** into *previous track*, only while it's active. Works on Wayland and with any MPRIS player (Spotify, browsers, VLC…).

Click the top-bar icon to **pause**/**resume** or **quit**. While paused or closed, the keys work normally.

## Install

```bash
sudo apt install playerctl gir1.2-ayatanaappindicator3-0.1 gnome-shell-extension-appindicator
```

```bash
./install.sh
```

Then open **gnomedia** from the app menu. To remove it, run `./uninstall.sh`.

## Changing the keys

Edit the `KEYS` block at the top of the `gnomedia` file. Each line is a name, a `playerctl` command and a key:

```python
BASE + "gnomedia-next/": ("gnomedia: next", "playerctl next", "<Control>Right"),
```

Key examples: `F9`, `<Control>Right`, `<Super>n`, `<Control><Alt>Page_Up`. To add a key, uncomment the play/pause example line or copy a line with a new path.

Then quit gnomedia from its icon, run `./install.sh` and open it again.
