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

The distribution MUST contain: `dist/verify.sh`, `dist/hooks/*`,
`dist/commit-rules.md` (universal commit message rules),
`dist/VERSION` (framework version stamped at build). It MUST NOT
contain the Manifest's own dev infrastructure `scripts/verify.sh` and
`scripts/hooks/*` (roadmap §1.6).

#### Scenario: contents check

- **WHEN** the distribution is inspected
- **THEN** commit rules and VERSION are present and no file equals
  the Manifest's `scripts/verify.sh` or `scripts/hooks/*`

### Requirement: commit rules in the project root

On init, `dist/commit-rules.md` MUST be copied to
`<project-root>/commit-rules.md`.

#### Scenario: fresh init

- **WHEN** init creates a new project
- **THEN** `commit-rules.md` exists in the project root
