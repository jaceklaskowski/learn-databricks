---
name: demos-and-prs
description: Conventions for this repo's Databricks bundle demos and pull requests. Use when creating or changing anything under demo/, or when creating a branch or pull request.
---

# Demos and pull requests

## Databricks bundles (`demo/`)

- Follow the layout `databricks.yml`, `resources/`, `src/`, `README.md`.
- List every file under `include`. Do not use `*`.
- Define a `dev` target and a `prod` target. Use a placeholder host for a `prod` environment that does not exist.
- In docs, write `-p <profile>`, never a personal CLI profile name.
- Add the demo to `demo/README.md`.

## Pull requests

- Work on a feature branch off `main` and open the pull request as a draft.
- Assign the pull request to its author (`--assignee @me`).
- In the description, say what was tested and what was not.
