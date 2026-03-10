#!/usr/bin/env bash
# Install Recharge Cursor rules into a project's .cursor/rules/
# Usage:
#   From this repo: ./install-rules.sh [path/to/your/project]
#   From your project: /path/to/Recharge-Cursor-Rules/install-rules.sh
set -e

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_DIR="${1:-.}"

if [[ ! -d "$TARGET_DIR" ]]; then
  echo "Error: Target directory does not exist: $TARGET_DIR"
  exit 1
fi

RULES_DIR="$(cd "$TARGET_DIR" && pwd)/.cursor/rules"
mkdir -p "$RULES_DIR"

count=0
for f in "$REPO_DIR"/*.mdc; do
  [[ -f "$f" ]] || continue
  cp "$f" "$RULES_DIR/"
  echo "  $(basename "$f")"
  ((count++)) || true
done

echo "Installed $count rule(s) into $RULES_DIR"
