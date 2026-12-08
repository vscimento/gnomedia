#!/usr/bin/env bash
# Installs Music Keys for the current user (no root needed, except for dependencies).
set -euo pipefail
cd "$(dirname "$0")"
BINDIR="$HOME/.local/bin"
APPDIR="$HOME/.local/share/applications"

if ! command -v playerctl >/dev/null; then
  echo "Missing dependency: playerctl"
  echo "  sudo apt install playerctl gir1.2-ayatanaappindicator3-0.1 gnome-shell-extension-appindicator"
fi

rm -f "$APPDIR/music-keys-toggle.desktop"  # old launcher name
mkdir -p "$BINDIR" "$APPDIR"
install -m 755 music-keys-tray "$BINDIR/music-keys-tray"
sed "s|@BINDIR@|$BINDIR|" music-keys.desktop > "$APPDIR/music-keys.desktop"
echo "Installed. Open \"Music Keys (PgUp/PgDown)\" from the app menu."
