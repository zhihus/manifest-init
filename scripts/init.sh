#!/usr/bin/env bash
# Manifest framework — project initializer.
# Single entry point: the skill (manifest-init) launches this script and
# reports the result. All logic lives here; the skill never changes, this
# script grows.
#
# Self-contained: all installed files travel inside this skill's dist/
# directory — no external framework repository is needed.
#
# Usage: init.sh [project-dir]
#   [project-dir]  the project folder to initialize (default: current directory).
#                  The script never creates a new project folder — .manifest/
#                  and the shipped files are placed inside the given folder.
set -euo pipefail

# --- Distribution root: this skill's own dist/ directory ---
SKILL_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DIST_DIR="$SKILL_DIR/dist"

PROJECT_DIR="${1:-.}"

if [[ ! -d "$PROJECT_DIR" ]]; then
  echo "ERROR: directory does not exist: $PROJECT_DIR" >&2
  exit 1
fi
PROJECT_DIR="$(cd "$PROJECT_DIR" && pwd)"

# --- 1. .manifest/ structure inside the project ---
mkdir -p "$PROJECT_DIR/.manifest/hooks"
echo "created: $PROJECT_DIR/.manifest/hooks"

# --- 2. Copy files from the local distribution when they exist ---
# Add a new line here to ship a new file; the skill does not change.
copy_if_exists() {
  local src="$1" dest="$2"
  if [[ -e "$src" ]]; then
    cp -r "$src" "$dest"
    echo "copied: $src -> $dest"
  fi
}

copy_if_exists "$DIST_DIR/verify.sh" "$PROJECT_DIR/.manifest/"
copy_if_exists "$DIST_DIR/hooks/." "$PROJECT_DIR/.manifest/hooks/"
# commit-rules.md lives in the project root and may carry the user's own
# edits: never overwrite silently — warn and keep the existing file.
if [[ -e "$DIST_DIR/commit-rules.md" ]]; then
  if [[ -e "$PROJECT_DIR/commit-rules.md" ]] && ! cmp -s "$DIST_DIR/commit-rules.md" "$PROJECT_DIR/commit-rules.md"; then
    echo "warning: $PROJECT_DIR/commit-rules.md already exists and differs from the distribution version — keeping the existing file untouched"
  else
    cp "$DIST_DIR/commit-rules.md" "$PROJECT_DIR/commit-rules.md"
    echo "copied: $DIST_DIR/commit-rules.md -> $PROJECT_DIR/"
  fi
fi
# Hooks must be executable regardless of the host platform's permission bits.
chmod +x "$PROJECT_DIR/.manifest/hooks/"* "$PROJECT_DIR/.manifest/verify.sh" 2>/dev/null || true

# --- 3. Activate hooks ---
if git -C "$PROJECT_DIR" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  git -C "$PROJECT_DIR" config core.hooksPath .manifest/hooks
  echo "hooks activated: core.hooksPath = .manifest/hooks"
else
  echo "note: $PROJECT_DIR is not a git repository; hooks not activated (run: git init, then git config core.hooksPath .manifest/hooks)"
fi

echo "OK: Manifest initialized in $PROJECT_DIR"
