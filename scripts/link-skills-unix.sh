#!/usr/bin/env bash
set -euo pipefail

repo="$(cd "$(dirname "$0")/.." && pwd)"

for destination in "$HOME/.claude/skills" "$HOME/.agents/skills"; do
  mkdir -p "$destination"
  find "$repo/skills" -name SKILL.md | while IFS= read -r file; do
    source="$(dirname "$file")"
    link="$destination/$(basename "$source")"
    if [ -e "$link" ] || [ -L "$link" ]; then
      echo "Already exists, skipped: $link"
    else
      ln -s "$source" "$link"
      echo "Linked: $link"
    fi
  done
done