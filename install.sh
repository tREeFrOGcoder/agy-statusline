#!/bin/sh
set -eu

INSTALL_DIR="${INSTALL_DIR:-$HOME/.local/bin}"
TARGET="$INSTALL_DIR/agy-statusline"
RAW_URL="https://raw.githubusercontent.com/tREeFrOGcoder/agy-statusline/main/agy-statusline"

mkdir -p "$INSTALL_DIR"

SCRIPT_DIR=""
if [ -f "$0" ]; then
  SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
fi

if [ -n "$SCRIPT_DIR" ] && [ -f "$SCRIPT_DIR/agy-statusline" ]; then
  cp "$SCRIPT_DIR/agy-statusline" "$TARGET"
else
  curl -fsSL "$RAW_URL" -o "$TARGET"
fi

chmod 755 "$TARGET"

echo "Installed agy-statusline to: $TARGET"
echo ""
echo "Activate globally in any Antigravity CLI (agy) session:"
echo "  /statusline $TARGET"
