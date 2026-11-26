# Agent Instructions

This repository is an independent `manifest-init` installer project. Read
`SKILL.md` for runtime behavior and
`docs/project-boundaries-and-publication.md` for development and publication
rules before changing the installer or preparing a release.

The installer may initialize projects that use Manifest, but it remains a
separate product with its own implementation and release scope. Do not merge
its development into the Manifest framework or change it merely to satisfy
another project's internal needs.

Local development may use multiple branches and local-only supporting files.
Only reviewed, distilled installer-product changes are integrated into and
pushed from the single public branch, `develop`. Do not publish local working
branches, personal/customer data, local paths, secrets, temporary files, or
unrelated project material. Keep `dist/` limited to files intentionally
shipped by the installer. Do not create private GitHub mirrors. If uncertain,
keep material local and ask the user.
