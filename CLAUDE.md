# CLAUDE.md

Conventions for working on `nolte/vscode-devcontainers` with Claude Code.

## What this repository is

Prebuilt Dev Container images and Dev Container templates, published to GHCR:

- `images/<name>/.devcontainer/devcontainer.json` defines one image. The `devops` image adds a `Dockerfile` that installs its CLI tooling with asdf from `images/devops/.devcontainer/.tool-versions`; everything else comes from Dev Container Features.
- `templates/src/<id>/` holds a template (`devcontainer-template.json` plus `.devcontainer/devcontainer.json`) that only references the matching image. The `id` must equal the folder name.
- `docs/<lang>/` is the MkDocs site (`en` canonical, `de`); pages include their content from `README.md` via `include-markdown` markers, so edit the README section, not the page.

## Commands

- `task setup`: project-local `.venv` for the docs (installed from the hashed `requirements-dev.lock.txt`) and the pre-commit hooks
- `task check`: aggregate gate (`lint`, `test`, `docs`); run it before every PR
- `task build:<image>`: build an image locally with the Dev Container CLI

## Rules

- Branching: feature branches (`feat/`, `fix/`, `chore/`, `docs/`) target `develop`; `main` is written only by the release automation.
- Repository settings live in `.github/settings.yml` (Probot Settings); never change them in the GitHub UI.
- Don't use devcontainers-extra features that resolve releases via the GitHub API (nanolayer `gh-release`): they hit the unauthenticated rate limit on CI runners. Add the tool to `.tool-versions` instead.
- Under Debian trixie, `docker-outside-of-docker` needs `"moby": false`.
- `devcontainers/ci` reads `eventFilterForPush` as a multiline input: one event per line.
- After changing an image, run `task build:<image>` and the smoke command from `.github/workflows/images.yml` against it.
- Regenerate the docs lock after editing `requirements-dev.txt`: `uv pip compile requirements-dev.txt --output-file=requirements-dev.lock.txt --generate-hashes --universal --python-version 3.12`.
