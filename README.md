# VS Code Dev Containers

Prebuilt [Dev Container](https://containers.dev) images and templates for a reproducible development environment, built on the official `mcr.microsoft.com/devcontainers` images (Debian trixie) and [Dev Container Features](https://containers.dev/features).

## Images

| Image                                       | Base                                   | Content                                                                                                                         |
|---------------------------------------------|----------------------------------------|---------------------------------------------------------------------------------------------------------------------------------|
| `ghcr.io/nolte/vscode-devcontainers/devops` | `mcr.microsoft.com/devcontainers/base:trixie`         | docker CLI (host socket); via [asdf](https://asdf-vm.com) from [`.tool-versions`](images/devops/.devcontainer/.tool-versions): gh, kubectl, helm, kustomize, k9s, kind, kubectx/kubens, argocd, terraform, tflint, terraform-docs, shellcheck, yq, act; ansible and pre-commit via pipx |
| `ghcr.io/nolte/vscode-devcontainers/python` | `mcr.microsoft.com/devcontainers/python:3.14-trixie` | Python 3.14, gh, pre-commit, tox                                                                                                |

Each image is defined by a single `devcontainer.json` under [`images/`](images/). The [`images` workflow](.github/workflows/images.yml) builds it with [`devcontainers/ci`](https://github.com/devcontainers/ci), runs a smoke test, and pushes `:latest` on `master`, on a weekly schedule, and on manual dispatch. Pull requests build and test without pushing.

The VS Code extensions and settings are stored in the image metadata, so a project only needs to reference the image.

## Use in a project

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

Personal shell configuration (prompt, aliases, `chezmoi`) belongs in a [dotfiles repository](https://code.visualstudio.com/docs/devcontainers/containers#_personalizing-with-dotfile-repositories), not in the images.

## Development

Open this repository in its own dev container, or install the Dev Container CLI locally, then build an image:

```bash
devcontainer build --workspace-folder images/devops --image-name local/devops
```

The devops tooling is managed with asdf, as in [nolte/workstation](https://github.com/nolte/workstation): edit `.tool-versions` to add or bump a tool. Inside the container, `asdf install` works the same way for project-specific `.tool-versions`.

Renovate keeps base images, features, `.tool-versions`, and actions up to date.
