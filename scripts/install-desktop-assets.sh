#!/bin/sh
# Install desktop launchers and matching icons into a prefix or package root.
set -eu
root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
destination="${DESTDIR:-}${PREFIX:-/usr/local}"
install -Dm644 "$root/data/icons/se.danielnylander.snap-l10n.svg" "$destination/share/icons/hicolor/scalable/apps/se.danielnylander.snap-l10n.svg"
install -Dm644 "$root/data/icons/snap-l10n.svg" "$destination/share/icons/hicolor/scalable/apps/snap-l10n.svg"
install -Dm644 "$root/data/se.danielnylander.snap-l10n.desktop" "$destination/share/applications/se.danielnylander.snap-l10n.desktop"
