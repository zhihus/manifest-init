# Proposal

## Why

`scripts/init.sh` currently reads files from the local Manifest
repository (`MANIFEST_ROOT`, default `C:/WorkProjects/Manifest`). The
skill is machine-bound: it cannot run without that repository, cannot
be shared, and can desync from the rules it copies.

## What Changes

- The skill becomes a self-contained distribution: `init.sh` copies
  only from its own folder; `MANIFEST_ROOT` is removed.
- `dist/commit-rules.md` — universal commit message rules (from the
  Manifest `workflow/commit-rules.en.md`), copied into the project
  root of every connected project.
- `dist/VERSION` — framework version stamped at distribution build.
- New skill step (agent, not script): after successful connection,
  append an entry to the Manifest registry
  (`workflow/connected-projects.md`); if the Manifest project is not
  found, report and continue without writing.
- Exclusions (Manifest roadmap §1.6): the distribution must not
  contain the Manifest's own dev infrastructure `scripts/verify.sh`
  and `scripts/hooks/`.

## Capabilities

### New Capabilities

- `self-contained-distribution`: the skill carries all files it
  installs; init works on any machine without the Manifest repository.
- `registry-write`: the agent-level step that records a successful
  connection in the Manifest registry.

### Modified Capabilities

## Impact

- Edited: `scripts/init.sh` (copies from its own folder, removes
  `MANIFEST_ROOT`), `SKILL.md` (registry step, dist contents).
- New: `dist/commit-rules.md`, `dist/VERSION`.
