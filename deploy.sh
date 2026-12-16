#!/usr/bin/env bash
# Baut die Seite mit Hugo und kopiert sie nach ../rfelker.github.io.
# Committen und Pushen bleibt ein eigener Schritt.
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")"
target="../rfelker.github.io"

if [ ! -e "$target/.git" ]; then
  echo "Abbruch: $target fehlt oder ist kein Git-Repository." >&2
  exit 1
fi

# Schlägt der Build fehl, bricht das Skript hier ab und das Ziel bleibt unverändert.
hugo --source homepage

rm -rf "$target"/*
cp -r homepage/public/* "$target"/
cp config/CNAME "$target"/

echo "Fertig. Änderungen prüfen mit: git -C $target diff"
