# Spec Delta

## Purpose

The self-contained-distribution capability makes the manifest-init
skill portable: every file it installs travels inside the skill, and
init runs identically on any machine without the Manifest repository.

## ADDED Requirements

### Requirement: local-only copying

`init.sh` MUST copy installed files only from the skill's own
directory tree (`dist/`). It MUST NOT read from `MANIFEST_ROOT` or any
external framework path.

#### Scenario: init without the Manifest repository

- **WHEN** init runs on a machine with no Manifest repository
- **THEN** the script completes successfully using only its own files

### Requirement: distribution contents

The distribution MUST contain: `dist/verify.sh`, `dist/hooks/*`
(`pre-commit`, `commit-msg`), `dist/commit-rules.md` (universal
commit message rules), `dist/VERSION` (framework version stamped at
build). The connected-project `verify.sh` and hooks are new
framework files for connected projects; the distribution MUST NOT
contain the Manifest project's own dev infrastructure
(`scripts/verify.sh`, `scripts/hooks/*` of the Manifest repository,
roadmap §1.6).

#### Scenario: contents check

- **WHEN** the distribution is inspected
- **THEN** commit rules, VERSION, verify.sh and the hooks are
  present, and no file equals the Manifest's own
  `scripts/verify.sh` or `scripts/hooks/*`

### Requirement: init targets an existing directory

`init.sh [project-dir]` MUST initialize the given existing directory
(default: the current directory). It MUST NOT create a new project
folder and MUST NOT ask for or validate a project name.

#### Scenario: fresh init

- **WHEN** init runs against an existing project directory
- **THEN** `.manifest/` with hooks is created there and
  `commit-rules.md` exists in the project root

### Requirement: commit rules in the project root

On init, `dist/commit-rules.md` MUST be copied to
`<project-root>/commit-rules.md` unless a differing copy already
exists there.

#### Scenario: repeat init with a user-edited copy

- **WHEN** init runs in a project where `commit-rules.md` differs
  from the distribution copy
- **THEN** the existing file is kept untouched and a warning is
  printed; no silent overwrite
