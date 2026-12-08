#!/usr/bin/env bash
# Installs gnomedia for the current user (no root needed, except for dependencies).
set -euo pipefail
cd "$(dirname "$0")"
BINDIR="$HOME/.local/bin"
APPDIR="$HOME/.local/share/applications"

if ! command -v playerctl >/dev/null; then
  echo "Missing dependency: playerctl"
  echo "  sudo apt install playerctl gir1.2-ayatanaappindicator3-0.1 gnome-shell-extension-appindicator"
fi

# Remove files from older versions
pkill -f "python3 .*music-keys-tray" || true
rm -f "$BINDIR/music-keys-tray" "$BINDIR/music-keys-toggle" \
      "$APPDIR/music-keys.desktop" "$APPDIR/music-keys-toggle.desktop" \
      "$APPDIR/gnomedia.desktop"

mkdir -p "$BINDIR" "$APPDIR"
install -m 755 gnomedia "$BINDIR/gnomedia"
sed "s|@BINDIR@|$BINDIR|" io.github.vscimento.gnomedia.desktop > "$APPDIR/io.github.vscimento.gnomedia.desktop"
echo "gnomedia installed."
