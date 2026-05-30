#!/usr/bin/env bash
# Installe les skills khanas globalement dans ~/.claude/skills
set -euo pipefail

SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/skills"
DEST="${HOME}/.claude/skills"

mkdir -p "$DEST"
cp -r "$SRC"/* "$DEST"/

echo "Skills installés dans : $DEST"
ls -1 "$DEST"
