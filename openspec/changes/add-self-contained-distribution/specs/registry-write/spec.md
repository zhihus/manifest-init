# Spec Delta

## Purpose

The registry-write capability records each successful connection in
the Manifest registry of connected projects, so the framework knows
what is connected, where, and on which version.

## ADDED Requirements

### Requirement: agent step, not script

The registry entry MUST be written by the agent running the skill
after the script reports success — never by `init.sh` itself.

#### Scenario: successful connection

- **WHEN** `init.sh` finishes with OK
- **THEN** the agent appends an entry to
  `<Manifest>/workflow/connected-projects.md`: name (kebab-case),
  path, connect date (ISO), framework version (from `dist/VERSION`),
  `status: active`

### Requirement: graceful fallback

If the Manifest project folder is not reachable, the agent MUST report
the missing registry write to the user and consider the connection
successful anyway.

#### Scenario: Manifest not found

- **WHEN** the Manifest path does not exist during the registry step
- **THEN** the agent reports it and finishes without failing the init
