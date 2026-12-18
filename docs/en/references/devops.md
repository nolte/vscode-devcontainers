---
title: devops image
audience: [user]
content_mode: reference
track: user-docs
last_updated: 2026-12-18
---

# devops image

The devops container is the working environment for infrastructure and platform repositories: Kubernetes manifests and Helm charts, Terraform modules, Ansible roles, GitOps setups with Argo CD, and the MkDocs sites and taskfiles that come with them. Choose it when a project deploys or operates something; for application code in Python, use the [python image](python.md).

## At a glance

| Property | Value |
|----------|-------|
| Image | `ghcr.io/nolte/vscode-devcontainers/devops:latest` |
| Template | `ghcr.io/nolte/vscode-devcontainers/templates/devops` |
| Base | `mcr.microsoft.com/devcontainers/base:trixie` (Debian trixie) |
| Platform | `linux/amd64` |
| User | `vscode` |
| Rebuilt | weekly and on every change to `develop` |

## Tooling

Most command-line tools are installed with [asdf](https://asdf-vm.com), at the versions pinned in the image's `.tool-versions`. Renovate keeps these pins up to date, so the list below always matches the current image:

```text
{% include "../../../images/devops/.devcontainer/.tool-versions" %}
```

Installed by other means:

| Tool | Source | Note |
|------|--------|------|
| docker CLI | `docker-outside-of-docker` feature | Talks to the host's Docker daemon through the mounted socket; containers you start run next to the dev container, not inside it. |
| skaffold | release binary | Checksum-verified, because its asdf plugin is no longer available. |
| Python 3 | Debian package (`os-provided`) | Interpreter for ansible, pre-commit and the docs environment. |
| ansible, pre-commit | Dev Container features (pipx) | |
| Node.js LTS | Dev Container feature | Runtime for Claude Code and npm-based tools. |
| [Claude Code](https://docs.anthropic.com/en/docs/claude-code) | Dev Container feature | `claude` on the `PATH`. |

A project can pin its own tool versions: a `.tool-versions` in the workspace takes precedence, and `asdf install` installs what's missing.

## Docs and task environment

- **MkDocs** lives in a separate virtual environment at `~/.venvs/docs`, so it doesn't collide with a project's own Python dependencies. The portfolio taskfiles activate it. It holds MkDocs with Material, `include-markdown` and `static-i18n`, pinned in [`requirements-mkdocs.txt`](https://github.com/nolte/vscode-devcontainers/blob/develop/images/shared/requirements-mkdocs.txt).

- **Global taskfiles**: `task -g` runs the `mkdocs` and `pre-commit` modules from [nolte/taskfiles](https://github.com/nolte/taskfiles), cloned to `~/.local/share/taskfile-collection` at build time.
- **Remote taskfile includes** are enabled (`TASK_X_REMOTE_TASKFILES=1`), and `raw.githubusercontent.com` is trusted, so a project Taskfile can include nolte/taskfiles by URL without an interactive prompt.

## VS Code extensions

| Extension | Purpose |
|-----------|---------|
| `eamodio.gitlens` | Git history and blame |
| `editorconfig.editorconfig` | Applies `.editorconfig` |
| `github.vscode-github-actions` | GitHub Actions workflows |
| `hashicorp.terraform` | Terraform |
| `ms-kubernetes-tools.vscode-kubernetes-tools` | Kubernetes clusters and manifests |
| `oderwat.indent-rainbow` | Indentation guides for YAML |
| `redhat.ansible` | Ansible |
| `redhat.vscode-yaml` | YAML with schema validation |

The extensions are stored in the image metadata: VS Code installs them when the container starts, and a project's `devcontainer.json` can add more.

## Use it

```json
{
  "name": "my-project",
  "image": "ghcr.io/nolte/vscode-devcontainers/devops:latest"
}
```

The host needs a running Docker daemon; the docker CLI inside the container uses it. See [Getting Started](../getting-started/index.md) for applying the template instead.

## Sources

- [`images/devops/.devcontainer/`](https://github.com/nolte/vscode-devcontainers/tree/develop/images/devops/.devcontainer): `devcontainer.json`, `Dockerfile`, `.tool-versions`
- [`images/shared/`](https://github.com/nolte/vscode-devcontainers/tree/develop/images/shared): docs environment and global taskfiles
