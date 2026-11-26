---
name: manifest-init
description: Initializes the current project for the Manifest framework by launching the framework's init script. Use this skill whenever the user runs /manifest-init, asks to "initialize the project with Manifest", or says a new/existing project should be set up for the Manifest framework — even if they just say "init manifest" or "set up manifest here".
---

# Manifest Init

Thin installer: launch one init script and report the result. The skill contains no logic of its own — all the work (creating folders, copying files, activating hooks) is done by the script. The skill never changes; the script grows.

The conversation is already running inside the project folder. The script **never creates a new project folder and never invents a project name** — it places everything inside the project folder it is given: a `.manifest/` root with `hooks/` inside it, plus `commit-rules.md` in the project root.

## Step 1 — Confirm the target folder

The target is the current working directory (the project folder) unless the user names another one. Even when it is obvious, state the folder you are going to use and let the user confirm or correct it, e.g. «Инициализирую Manifest в текущей папке `<path>` — верно?» Prefer the harness's interactive question tool when available (e.g. `AskUserQuestion`), offering the current directory and a free-text option for another path.

If no interactive tool is available, just ask as a plain chat message and stop — do not run the script yet. Wait for the user's reply.

## Step 2 — Run the init script

The single entry point is the script in the Manifest project (source of truth):

```
bash "<this-skill>/scripts/init.sh" [project-dir]
```

- `<this-skill>` — the directory containing this SKILL.md. The script is self-contained: it reads all installed files from its own `dist/` directory — no external framework repository is needed.
- `[project-dir]` — the folder confirmed in Step 1 (pass `.` or an absolute path; the default is the current directory).

The script does not ask for or validate a project name — no naming rules apply. What it does, in one chain:

1. Creates `.manifest/` and `.manifest/hooks/` in the project root.
2. Copies files from its own `dist/` into the project (verification script and hooks into `.manifest/`, `commit-rules.md` into the project root) — when they exist. An existing `commit-rules.md` that differs from the distribution copy is kept untouched with a warning.
3. Activates hooks: `git config core.hooksPath .manifest/hooks`.

Do not reimplement any of these steps manually. If the script fails, report its error output to the user as-is; do not try to do its work by hand.

## Step 3 — Report

For now: if the script finishes successfully, tell the user briefly that everything was created successfully — everything is OK, no problems. Do not add extra checks, summaries, or report structures: a detailed report is planned but deliberately not implemented yet (it will be designed once the script's checks are significantly developed).

## Step 4 — Registry write (agent, not script)

After the script reports OK, record the connection in the Manifest
registry — this step is done by you (the agent), never by the script:

1. Derive the project name from the project folder's basename
   (English, lowercase, kebab-case; if it doesn't fit, use the folder
   name as-is).
2. Read the framework version from `<this-skill>/dist/VERSION`.
3. Append one entry to `<Manifest>/workflow/connected-projects.md`
   (`<Manifest>` — the path to the local Manifest framework
   repository): project name, path, connect
   date (ISO `YYYY-MM-DD`), framework version, `status: active` —
   following the entry format documented in that file.
4. If the Manifest folder is not reachable, tell the user that the
   registry write was skipped for this reason and finish successfully
   anyway — the connection itself is complete.


## Repository development

This skill is maintained as an independent project. Contributor and agent rules for local development and distilled publication are in [AGENTS.md](AGENTS.md) and [the project publication policy](docs/project-boundaries-and-publication.md). These links describe repository maintenance; they do not add runtime steps to project initialization.
