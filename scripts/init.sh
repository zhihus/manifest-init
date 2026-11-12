#!/usr/bin/env bash
# Manifest framework — project initializer.
# Single entry point: the skill (manifest-init) launches this script and
# reports the result. All logic lives here; the skill never changes, this
# script grows.
#
# Self-contained: all installed files travel inside this skill's dist/
# directory — no external framework repository is needed.
#
# Usage: init.sh <project-name> [parent-dir]
#   <project-name>  directory name for the new project (validated below)
#   [parent-dir]    where to create it (default: current directory)
set -euo pipefail

# --- Distribution root: this skill's own dist/ directory ---
SKILL_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DIST_DIR="$SKILL_DIR/dist"

if [[ $# -lt 1 ]]; then
  echo "Usage: init.sh <project-name> [parent-dir]" >&2
  exit 2
fi

PROJECT_NAME="$1"
PARENT_DIR="${2:-.}"

# --- 1. Naming rules: English, lowercase, kebab-case, no language suffix ---
if [[ ! "$PROJECT_NAME" =~ ^[a-z0-9]+(-[a-z0-9]+)*$ ]]; then
  echo "ERROR: project name '$PROJECT_NAME' violates naming rules (English, lowercase, kebab-case, hyphen-separated, no spaces, no language suffix)" >&2
  exit 1
fi

PROJECT_DIR="$PARENT_DIR/$PROJECT_NAME"
if [[ -e "$PROJECT_DIR" ]]; then
  echo "ERROR: directory already exists: $PROJECT_DIR" >&2
  exit 1
fi

# --- 2. Project folder and .manifest/ structure ---
mkdir -p "$PROJECT_DIR/.manifest/hooks"
echo "created: $PROJECT_DIR/.manifest/hooks"

# --- 3. Copy files from the local distribution when they exist ---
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
copy_if_exists "$DIST_DIR/commit-rules.md" "$PROJECT_DIR/"

# --- 4. Activate hooks ---
if git -C "$PROJECT_DIR" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  git -C "$PROJECT_DIR" config core.hooksPath .manifest/hooks
  echo "hooks activated: core.hooksPath = .manifest/hooks"
else
  echo "note: $PROJECT_DIR is not a git repository; hooks not activated (run: git init, then git config core.hooksPath .manifest/hooks)"
fi

echo "OK: Manifest initialized in $PROJECT_DIR"
