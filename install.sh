#!/usr/bin/env bash
set -euo pipefail

DEST="${1:-$HOME/.hermes/skills}"
HERE="$(cd "$(dirname "$0")" && pwd)"

mkdir -p "$DEST"
for d in "$HERE"/skills/*/; do
  name="$(basename "$d")"
  rm -rf "$DEST/$name"
  cp -r "$d" "$DEST/$name"
  echo "installed $name -> $DEST/$name"
done

echo
echo "Restart the agent or start a new session."
