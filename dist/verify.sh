#!/usr/bin/env bash
# Manifest framework — project verification script (distribution copy).
# Installed into <project>/.manifest/verify.sh by the manifest-init skill.
# Connected-project checks live here; grow this file as the project's
# checks grow. Exit codes: 0 OK, 1 FAIL.
set -euo pipefail

ROOT="$(git rev-parse --show-toplevel)"
MANIFEST="$ROOT/.manifest"
declare -a FAILS=()

fail() { FAILS+=("verify.sh: FAIL: $1"); }

# --- 1. existence: the installed framework files are in place ---
[[ -f "$ROOT/commit-rules.md" ]] || fail "commit-rules.md missing in project root"
[[ -f "$MANIFEST/hooks/pre-commit" ]] || fail "hook missing: .manifest/hooks/pre-commit"
[[ -f "$MANIFEST/hooks/commit-msg" ]] || fail "hook missing: .manifest/hooks/commit-msg"
[[ "$(git -C "$ROOT" config core.hooksPath)" == ".manifest/hooks" ]] \
  || fail "core.hooksPath is not .manifest/hooks"

# --- 2. shell syntax: every installed script and hook ---
sh_files=("$MANIFEST/verify.sh" "$MANIFEST/hooks/pre-commit" "$MANIFEST/hooks/commit-msg")
for f in "${sh_files[@]}"; do
  [[ -f $f ]] || continue
  if ! bash -n "$f" 2>/dev/null; then
    fail "shell syntax invalid: ${f#"$ROOT"/}"
  fi
done

# --- result ---
if ((${#FAILS[@]})); then
  printf '%s\n' "${FAILS[@]}"
  echo "verify.sh: FAIL (${#FAILS[@]} problem(s))"
  exit 1
fi
echo "verify.sh: OK"
