---
name: manifest-init
description: Initializes a project for the Manifest framework by launching the framework's init script. Use this skill whenever the user runs /manifest-init, asks to "initialize the project with Manifest", or says a new/existing project should be set up for the Manifest framework — even if they just say "init manifest" or "set up manifest here".
---

# Manifest Init

Thin installer: launch one init script and report the result. The skill contains no logic of its own — all the work (creating folders, copying files, activating hooks) is done by the script. The skill never changes; the script grows.

## Step 1 — Ask where to create the project folder

Before anything else, find out in which folder the user wants the new project folder created — never guess silently. The user's answer becomes `<parent-dir>` in Step 3.

Ask the question in chat, in the user's language, e.g. «В какой папке создать папку проекта?». Prefer the harness's interactive question tool when available (e.g. `AskUserQuestion`), offering as options:
- the current working directory;
- a path the user already mentioned in the conversation, if any;
- let them type another path (the "Other" free-text option).

If no interactive tool is available, just ask the question as a plain chat message and stop — do not run the script yet. Wait for the user's reply and use the folder they name. A relative path in the answer is resolved against the directory where the conversation is running.

Even when the context makes the folder obvious (e.g. "initialize here"), state the folder you are going to use and let the user confirm or correct it.

## Step 2 — Determine the project name

If the user already gave a project name or folder, use it (validated by the script). Otherwise derive a name and confirm with the user before running.

Naming rules (the script enforces them, but pick a name that passes):
- English only, lowercase, kebab-case, hyphen-separated
- No spaces, no language suffixes (no `.ru`, `-en`, etc.)
- Example: `user-profile-service`, `telemetry-eval-stand`

## Step 3 — Run the init script

The single entry point is the script in the Manifest project (source of truth):

```
bash "<this-skill>/scripts/init.sh" <project-name> [parent-dir]
```

- `<this-skill>` — the directory containing this SKILL.md (`C:/WorkProjects/skills/manifest-init`). The script is self-contained: it reads all installed files from its own `dist/` directory — no external framework repository is needed.
- `<parent-dir>` — the folder from Step 1 (the user's answer). If they chose the current directory, pass `.`.

What the script does, in one chain:
1. Creates the project folder (naming rules above).
2. Creates `.manifest/` and `.manifest/hooks/` in the project root.
3. Copies files from its own `dist/` into the project (verification script, hooks, `commit-rules.md` into the project root) — when they exist.
4. Activates hooks: `git config core.hooksPath .manifest/hooks`.

Do not reimplement any of these steps manually. If the script fails, report its error output to the user as-is; do not try to do its work by hand.

## Step 4 — Report

For now: if the script finishes successfully, tell the user briefly that everything was created successfully — everything is OK, no problems. Do not add extra checks, summaries, or report structures: a detailed report is planned but deliberately not implemented yet (it will be designed once the script's checks are significantly developed).

## Step 5 — Registry write (agent, not script)

After the script reports OK, record the connection in the Manifest
registry — this step is done by you (the agent), never by the script:

1. Read the framework version from `<this-skill>/dist/VERSION`.
2. Append one entry to `<Manifest>/workflow/connected-projects.md`
   (default `C:/WorkProjects/Manifest`): project name (kebab-case),
   path, connect date (ISO `YYYY-MM-DD`), framework version,
   `status: active` — following the entry format documented in that
   file.
3. If the Manifest folder is not reachable, tell the user that the
   registry write was skipped for this reason and finish successfully
   anyway — the connection itself is complete.
