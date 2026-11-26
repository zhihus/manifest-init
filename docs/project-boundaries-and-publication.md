# Project Boundaries and Publication Rules

## Project independence

This repository is the standalone `manifest-init` installer skill. Its
implementation, packaging, documentation, and quality criteria are developed
autonomously. Its purpose is to initialize a consumer project for Manifest;
that relationship does not make this repository part of the Manifest
framework repository, nor does it transfer ownership of this project's
implementation to Manifest.

Other projects may use this installer when appropriate. Reuse is optional.
Do not modify this project merely to satisfy another project's internal needs.
Keep the installer-to-framework interaction behind the documented script and
distribution contract.

## Local development

Local development may use multiple branches and may include experiments,
temporary files, reports, helper scripts, local configuration, test data, and
other supporting material. These files are not automatically part of the
installer product.

Do not create private GitHub repositories or private mirrors for local work.
Keep local-only materials on the developer's computer.

## Single publication branch

The sole public integration branch for this repository is `develop`. Work may
proceed in multiple local branches. Select and integrate approved changes into
`develop`, then push only `develop`. Do not publish local working branches or
create parallel public development lines without explicit user authorization.

## Distilled public contents

GitHub must contain only the `manifest-init` installer product: the skill
entry point, installer scripts, distribution files actually required by the
installer, relevant tests, documentation, licenses, and required release
metadata.

Exclude personal data, customer information, local paths, usernames,
developer-specific configuration, secrets, tokens, passwords, private keys,
temporary files, scratch directories, intermediate outputs, personal reports,
local databases, backups, and unrelated materials from other projects.

Use synthetic examples. Do not weaken checks or remove protective tests to
pass publication review.

## Publication gate

Before pushing to `develop`:

1. Review the complete diff and all added, changed, deleted, and untracked files.
2. Confirm every file belongs to the public installer product.
3. Check for personal data, customer material, local paths, secrets, and
   unrelated files.
4. Run applicable tests and project checks.
5. Verify that `dist/` contains only the files intentionally shipped by the
   installer; never copy the Manifest framework's development infrastructure
   into this repository's distribution.
6. Push only the reviewed, distilled result to `develop`.

Do not mirror the local working directory to GitHub. Publication is a deliberate
selection of reviewed product changes. If a file's public status is uncertain,
keep it local and ask the user.

These rules apply to all agents and contributors.
