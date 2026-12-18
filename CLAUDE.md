# CLAUDE.md

Conventions for working on `nolte/vscode-devcontainers` with Claude Code.

## What this repository is

Prebuilt Dev Container images and Dev Container templates, published to GHCR:

- `images/<name>/.devcontainer/` defines one image: `devcontainer.json` plus a `Dockerfile` that carries the OCI labels. Both Dockerfiles also install CLI tooling with asdf from their `.tool-versions` (devops: the full DevOps set; python: task, vale); everything else comes from Dev Container Features.
- `templates/src/<id>/` holds a template (`devcontainer-template.json` plus `.devcontainer/devcontainer.json`) that only references the matching image. The `id` must equal the folder name.
- `images/shared/` holds files both images copy (the build context is `images/`): `requirements-mkdocs.txt` and its hashed lock for the `~/.venvs/docs` MkDocs environment the portfolio taskfiles activate, and the global `Taskfile.yml` (`task -g`) that includes modules from nolte/taskfiles, which the Dockerfiles `ADD` from git so each build picks up the latest commit, plus `.taskrc.yml`, which trusts `raw.githubusercontent.com` for the remote taskfile includes (`TASK_X_REMOTE_TASKFILES=1`).
- `docs/<lang>/` is the MkDocs site (`en` canonical, `de`); pages include their content from `README.md` via `include-markdown` markers, so edit the README section, not the page.

## Commands

- `task setup`: project-local `.venv` for the docs (installed from the hashed `requirements-dev.lock.txt`) and the pre-commit hooks
- `task check`: aggregate gate (`lint`, `test`, `docs`); run it before every PR
- `task build:<image>`: build an image locally with the Dev Container CLI

## Rules

- Branching: feature branches (`feat/`, `fix/`, `chore/`, `docs/`) target `develop`; `main` is written only by the release automation.
- Repository settings live in `.github/settings.yml` (Probot Settings); never change them in the GitHub UI.
- Don't use devcontainers-extra features that resolve releases via the GitHub API (nanolayer `gh-release`): they hit the unauthenticated rate limit on CI runners. Add the tool to `.tool-versions` instead; if its asdf plugin is unusable (skaffold), install the release binary in the Dockerfile with a `# renovate:` ARG and checksum verification.
- Under Debian trixie, `docker-outside-of-docker` needs `"moby": false`.
- `devcontainers/ci` reads `eventFilterForPush` as a multiline input: one event per line.
- Keep the OCI `LABEL` block last in each Dockerfile: `created` changes on every build and would otherwise invalidate the layer cache. `images.yml` passes `version`, `revision` and `created` via `build.args` and fails a PR whose image lacks a core label.
- After changing an image, run `task build:<image>` and the smoke command from `.github/workflows/images.yml` against it.
- Regenerate the docs lock after editing `requirements-dev.txt`: `uv pip compile requirements-dev.txt --output-file=requirements-dev.lock.txt --generate-hashes --universal --python-version=3.12`. Same for `images/shared/requirements-mkdocs.txt`, run from that folder with `--python-version=3.13` (lowest Python of the two images).
