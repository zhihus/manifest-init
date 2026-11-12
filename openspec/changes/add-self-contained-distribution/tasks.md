# Tasks: add-self-contained-distribution

## 1. Distribution

- [x] FR 1.1 Add commit rules and VERSION to dist

  Create `dist/commit-rules.md` — verbatim copy of the universal
  commit message rules from the Manifest project
  (`C:/WorkProjects/Manifest/workflow/commit-rules.en.md`, without
  Manifest-specific details). Create `dist/VERSION` containing the
  current Manifest framework version (`1.0.0`).
  Stop criterion: both files exist; `dist/` contains no
  `verify.sh`/`hooks/` files copied from the Manifest's own
  `scripts/` dev infrastructure.
  Maps to scenarios: contents check, commit rules in the project root.

- [x] FR 1.2 Make init.sh self-contained

  Edit `scripts/init.sh`: remove `MANIFEST_ROOT` and all references
  to the Manifest repository; copy from the script's own directory
  (`dist/verify.sh` → `.manifest/`, `dist/hooks/.` →
  `.manifest/hooks/`, `dist/commit-rules.md` → project root). Keep
  the existing behavior otherwise: argument validation, naming rules,
  refusal on an existing directory, hooks activation via
  `core.hooksPath`.
  Stop criterion: with the Manifest repository renamed away, a trial
  init into an empty temp folder still completes and copies all three
  files.
  Maps to scenarios: init without the Manifest repository, fresh init.

## 2. Skill

- [x] FR 2.1 Add the registry step to SKILL.md

  Edit `SKILL.md`: add Step 5 — registry write. After the script
  reports OK, the agent (never the script) appends an entry to
  `<Manifest>/workflow/connected-projects.md` (name, path, connect
  date ISO, framework version from `dist/VERSION`, `status: active`).
  If the Manifest path is not reachable, report the missing write to
  the user and finish successfully.
  Stop criterion: SKILL.md contains Step 5 with the fallback rule.
  Maps to scenarios: successful connection, Manifest not found.
