#!/usr/bin/env bash
# Removes Music Keys and turns the keybindings off.
set -euo pipefail
pkill -f "python3 .*music-keys-tray" || true
python3 - <<'PY'
from gi.repository import Gio
s = Gio.Settings.new("org.gnome.settings-daemon.plugins.media-keys")
s.set_strv("custom-keybindings", [p for p in s.get_strv("custom-keybindings") if "/music-next/" not in p and "/music-prev/" not in p])
Gio.Settings.sync()
PY
rm -f "$HOME/.local/bin/music-keys-tray" "$HOME/.local/share/applications/music-keys.desktop"
echo "Uninstalled."
