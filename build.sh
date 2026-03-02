#!/bin/bash
# Bumps version + build timestamp in index.html, then commits & pushes
# Usage: ./build.sh [version]

VERSION="${1:-}"
TIMESTAMP=$(date -u +"%Y-%m-%d %H:%M UTC")

if [ -z "$VERSION" ]; then
  # Auto-increment patch from last tag or commit count
  COUNT=$(git rev-list --count HEAD 2>/dev/null || echo "1")
  VERSION="v1.$COUNT"
fi

# Update version line in index.html
sed -i "s|<span style=\"color:#2a6a8a;font-weight:700\">v[^<]*</span>[^<]*Built [^<]*UTC|<span style=\"color:#2a6a8a;font-weight:700\">${VERSION}</span>\n    \&nbsp;\&middot;\&nbsp; Built ${TIMESTAMP}|g" docs/index.html

echo "Stamped: ${VERSION} — ${TIMESTAMP}"
