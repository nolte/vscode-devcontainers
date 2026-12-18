---
title: python image
audience: [user]
content_mode: reference
track: user-docs
last_updated: 2026-12-18
---

# python image

The python container is the working environment for Python application and library repositories: a current CPython with the usual test and lint tooling, plus the same docs and task environment as the [devops image](devops.md). Choose it when a project's main artifact is Python code; for infrastructure work, use the devops image.

## At a glance

| Property | Value |
|----------|-------|
| Image | `ghcr.io/nolte/vscode-devcontainers/python:latest` |
| Template | `ghcr.io/nolte/vscode-devcontainers/templates/python` |
| Base | `mcr.microsoft.com/devcontainers/python:3.15-trixie` (Debian trixie) |
| Platform | `linux/amd64` |
| User | `vscode` |
| Rebuilt | weekly and on every change to `develop` |

## Tooling

| Tool | Source | Note |
|------|--------|------|
| Python 3.15 | base image | The interpreter follows the base image tag, which Renovate updates. |
| gh | Dev Container feature | GitHub CLI |
| pre-commit, tox | Dev Container features (pipx) | Kept outside the project's environment. |
| Node.js LTS | Dev Container feature | Runtime for Claude Code and npm-based tools. |
| [Claude Code](https://docs.anthropic.com/en/docs/claude-code) | Dev Container feature | `claude` on the `PATH`. |

[asdf](https://asdf-vm.com) installs the remaining tools at the versions pinned in the image's `.tool-versions`:

```text
{% include "../../../images/python/.devcontainer/.tool-versions" %}
```

A project can pin further tools in its own `.tool-versions` and install them with `asdf install`. Project dependencies belong in the project's own virtual environment, not in the image.

## Docs and task environment

- **MkDocs** lives in a separate virtual environment at `~/.venvs/docs`, so it doesn't collide with the project's dependencies. The portfolio taskfiles activate it. It holds MkDocs with Material, `include-markdown` and `static-i18n`, pinned in [`requirements-mkdocs.txt`](https://github.com/nolte/vscode-devcontainers/blob/develop/images/shared/requirements-mkdocs.txt).

- **Global taskfiles**: `task -g` runs the `mkdocs` and `pre-commit` modules from [nolte/taskfiles](https://github.com/nolte/taskfiles), cloned to `~/.local/share/taskfile-collection` at build time.
- **Remote taskfile includes** are enabled (`TASK_X_REMOTE_TASKFILES=1`), and `raw.githubusercontent.com` is trusted, so a project Taskfile can include nolte/taskfiles by URL without an interactive prompt.

## VS Code extensions

| Extension | Purpose |
|-----------|---------|
| `ms-python.python` | Python language support, debugging, test explorer |
| `charliermarsh.ruff` | Linting and formatting with Ruff |
| `eamodio.gitlens` | Git history and blame |
| `editorconfig.editorconfig` | Applies `.editorconfig` |
| `github.vscode-github-actions` | GitHub Actions workflows |
| `hashicorp.terraform` | Terraform |
| `ms-kubernetes-tools.vscode-kubernetes-tools` | Kubernetes manifests |
| `oderwat.indent-rainbow` | Indentation guides |
| `redhat.ansible` | Ansible |
| `redhat.vscode-yaml` | YAML with schema validation |

The extensions are stored in the image metadata: VS Code installs them when the container starts, and a project's `devcontainer.json` can add more.

## Use it

```json
{
  "name": "my-project",
  "image": "ghcr.io/nolte/vscode-devcontainers/python:latest"
}
```

See [Getting Started](../getting-started/index.md) for applying the template instead.

## Sources

- [`images/python/.devcontainer/`](https://github.com/nolte/vscode-devcontainers/tree/develop/images/python/.devcontainer): `devcontainer.json`, `Dockerfile`, `.tool-versions`
- [`images/shared/`](https://github.com/nolte/vscode-devcontainers/tree/develop/images/shared): docs environment and global taskfiles
