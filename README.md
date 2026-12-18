# vscode-devcontainers

[![ci](https://github.com/nolte/vscode-devcontainers/actions/workflows/ci.yml/badge.svg?branch=develop)](https://github.com/nolte/vscode-devcontainers/actions/workflows/ci.yml)
[![images](https://github.com/nolte/vscode-devcontainers/actions/workflows/images.yml/badge.svg?branch=develop)](https://github.com/nolte/vscode-devcontainers/actions/workflows/images.yml)

<!-- docs-include-start: tagline -->
Prebuilt [Dev Container](https://containers.dev) images and templates for reproducible DevOps and Python development environments in [Visual Studio Code](https://code.visualstudio.com/docs/devcontainers/containers) and any other Dev Container client.
<!-- docs-include-end: tagline -->

## Purpose

<!-- docs-include-start: purpose -->
A project should open in the same, ready-to-use toolchain on every machine, also years later. This repository maintains that toolchain once, as prebuilt images on the official `mcr.microsoft.com/devcontainers` base (Debian trixie), so a project only references an image instead of maintaining its own container setup.

It's meant for developers of the nolte portfolio and anyone who wants the same DevOps or Python environment.
<!-- docs-include-end: purpose -->

## Usage

<!-- docs-include-start: images -->
| Image                                       | Base                                                 | Content |
|---------------------------------------------|------------------------------------------------------|---------|
| `ghcr.io/nolte/vscode-devcontainers/devops` | `mcr.microsoft.com/devcontainers/base:trixie`        | docker CLI (host socket); skaffold (release binary); via [asdf](https://asdf-vm.com) from [`.tool-versions`](https://github.com/nolte/vscode-devcontainers/blob/develop/images/devops/.devcontainer/.tool-versions): gh, kubectl, helm, kustomize, kubectx/kubens, argocd, terraform, tflint, terraform-docs, shellcheck, yq, jq, vault, chezmoi, task, vale; MkDocs in `~/.venvs/docs`; global taskfiles (`task -g`) from [nolte/taskfiles](https://github.com/nolte/taskfiles), remote taskfile includes enabled; ansible and pre-commit via pipx; Node.js LTS and [Claude Code](https://docs.anthropic.com/en/docs/claude-code) |
| `ghcr.io/nolte/vscode-devcontainers/python` | `mcr.microsoft.com/devcontainers/python:3.15-trixie` | Python 3.15, gh, pre-commit, tox, Node.js LTS; via asdf: task, vale; MkDocs in `~/.venvs/docs`; global taskfiles (`task -g`) from [nolte/taskfiles](https://github.com/nolte/taskfiles), remote taskfile includes enabled; [Claude Code](https://docs.anthropic.com/en/docs/claude-code) |

The VS Code extensions and settings are stored in the image metadata, so a project only needs to reference the image. Images are rebuilt weekly and on every change to `develop`. Each image has its own reference page in the [documentation](https://nolte.github.io/vscode-devcontainers/references/images/).
<!-- docs-include-end: images -->

### Use in a project

<!-- docs-include-start: use-in-project -->
Apply a template with the [Dev Container CLI](https://github.com/devcontainers/cli):

```bash
npm install -g @devcontainers/cli
devcontainer templates apply \
  --workspace-folder . \
  --template-id ghcr.io/nolte/vscode-devcontainers/templates/devops
```

Or add `.devcontainer/devcontainer.json` by hand:

```json
{
  "name": "my-project",
  "image": "ghcr.io/nolte/vscode-devcontainers/devops:latest"
}
```

The devops tooling is managed with asdf, as in [nolte/workstation](https://github.com/nolte/workstation). Inside the container, `asdf install` picks up a project's own `.tool-versions` the same way. Personal shell configuration (prompt, aliases, `chezmoi`) belongs in a [dotfiles repository](https://code.visualstudio.com/docs/devcontainers/containers#_personalizing-with-dotfile-repositories), not in the images.
<!-- docs-include-end: use-in-project -->

### Local development

<!-- docs-include-start: local-development -->
Open this repository in its own dev container, or install [Task](https://taskfile.dev) and the Dev Container CLI locally:

```bash
task setup             # project-local .venv for the docs, pre-commit hooks
task check             # lint, template tests and strict docs build
task build:devops      # build an image locally (also build:python)
```

To add or bump a devops tool, edit `images/devops/.devcontainer/.tool-versions`. Renovate keeps base images, features, `.tool-versions`, and actions up to date.
<!-- docs-include-end: local-development -->

## Structure

```text
images/<name>/.devcontainer/   # one prebuilt image per folder (devcontainer.json, Dockerfile with OCI labels)
templates/src/<id>/            # Dev Container templates referencing the images
tests/                         # template validation run by `task test`
docs/<lang>/                   # MkDocs site (en, de)
.github/workflows/             # image build/push, template publish, CI and release automation
```

## Related repositories

- [nolte/gh-plumbing](https://github.com/nolte/gh-plumbing): shared repository settings, Renovate preset, and reusable release workflows
- [nolte/workstation](https://github.com/nolte/workstation): workstation setup whose asdf tooling the devops image mirrors

## Status

Maintained. Revived in 2026 on the Dev Container spec; the earlier Alpine image chain and the cookiecutter template were removed.

## License

[MIT](LICENSE), copyright nolte.
