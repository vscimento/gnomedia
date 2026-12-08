#!/usr/bin/env bash
# Removes gnomedia and turns the keybindings off.
set -euo pipefail
pkill -f "python3 .*/gnomedia$" || true
python3 - <<'PY'
from gi.repository import Gio
s = Gio.Settings.new("org.gnome.settings-daemon.plugins.media-keys")
old = ("/gnomedia-next/", "/gnomedia-prev/", "/music-next/", "/music-prev/")
s.set_strv("custom-keybindings", [p for p in s.get_strv("custom-keybindings") if not any(o in p for o in old)])
Gio.Settings.sync()
PY
rm -f "$HOME/.local/bin/gnomedia" "$HOME/.local/share/applications/gnomedia.desktop" "$HOME/.local/share/applications/io.github.vscimento.gnomedia.desktop"
echo "Uninstalled."
