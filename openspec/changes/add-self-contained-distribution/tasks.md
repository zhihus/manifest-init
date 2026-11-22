# Tasks: add-self-contained-distribution

## 1. Distribution

- [x] FR 1.1 Add commit rules and VERSION to dist

  Create `dist/commit-rules.md` — verbatim copy of the universal
  commit message rules from the Manifest project
  (`workflow/commit-rules.en.md` in the Manifest repository). Create
  `dist/VERSION` containing the current Manifest framework version.
  Keep `dist/commit-rules.md` in sync with the Manifest source when
  the source version bumps.
  Stop criterion: both files exist; `dist/` contains no
  `verify.sh`/`hooks/` files copied from the Manifest's own
  `scripts/` dev infrastructure.
  Maps to scenarios: contents check, commit rules in the project root.

- [x] FR 1.2 Make init.sh self-contained

  Edit `scripts/init.sh`: remove `MANIFEST_ROOT` and all references
  to the Manifest repository; copy from the script's own directory
  (`dist/verify.sh` → `.manifest/`, `dist/hooks/.` →
  `.manifest/hooks/`, `dist/commit-rules.md` → project root). The
  script initializes an existing directory
  (`init.sh [project-dir]`, default: current directory); it never
  creates a project folder and never validates a project name.
  Repeat runs are safe: an existing `commit-rules.md` that differs
  from the distribution copy is kept untouched with a warning.
  Hooks are activated via `core.hooksPath` when the target is a git
  repository.
  Stop criterion: with the Manifest repository renamed away, a trial
  init into an existing temp folder still completes and installs all
  files; a user-edited `commit-rules.md` survives a rerun.
  Maps to scenarios: init without the Manifest repository, fresh init.

- [x] FR 1.3 Ship the connected-project verification setup

  Add `dist/verify.sh` (project checks: installed files present,
  `core.hooksPath` set, shell syntax of installed scripts), and
  `dist/hooks/pre-commit` (runs `.manifest/verify.sh`),
  `dist/hooks/commit-msg` (validates the commit subject against
  commit-rules.md §1). These are new connected-project files, not
  copies of the Manifest's own dev infrastructure.
  Stop criterion: after init into a git project, hooks actually run —
  a rule-violating commit message is rejected, a conforming one
  passes; `verify.sh` reports OK on a freshly initialized project.
  Maps to scenarios: contents check, fresh init.

## 2. Skill

- [x] FR 2.1 Add the registry step to SKILL.md

  Edit `SKILL.md`: add the registry-write step. After the script
  reports OK, the agent (never the script) appends an entry to
  `<Manifest>/workflow/connected-projects.md` (name, path, connect
  date ISO, framework version from `dist/VERSION`, `status: active`).
  If the Manifest path is not reachable, report the missing write to
  the user and finish successfully.
  Stop criterion: SKILL.md contains the registry step with the
  fallback rule.
  Maps to scenarios: successful connection, Manifest not found.
