#!/usr/bin/env bash
# Validates that all internal Markdown links point to files that exist.
# Usage: bash scripts/check-links.sh

set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
errors=0

check_link() {
  local file="$1"
  local link="$2"
  local dir
  dir="$(dirname "$file")"

  # Skip external URLs and anchors
  if [[ "$link" =~ ^https?:// ]] || [[ "$link" =~ ^# ]]; then
    return
  fi

  # Strip anchor from link (e.g., file.md#section -> file.md)
  local path="${link%%#*}"

  if [[ -z "$path" ]]; then
    return
  fi

  local target="$dir/$path"
  if [[ ! -f "$target" ]]; then
    echo "BROKEN: $file -> $link (target not found: $target)"
    ((errors++)) || true
  fi
}

echo "Checking internal links..."
echo ""

while IFS= read -r file; do
  # Extract markdown links: [text](path)
  while IFS= read -r link; do
    check_link "$file" "$link"
  done < <(grep -oP '\[.*?\]\(\K[^)]+' "$file" 2>/dev/null || true)
done < <(find "$ROOT" -name '*.md' -not -path '*/.git/*')

echo ""
if [[ $errors -eq 0 ]]; then
  echo "All links OK."
else
  echo "Found $errors broken link(s)."
  exit 1
fi
