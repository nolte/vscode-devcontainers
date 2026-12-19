---
title: devops-Image
audience: [user]
content_mode: reference
track: user-docs
last_updated: 2026-12-18
---

# devops-Image

Der devops-Container ist die Arbeitsumgebung für Infrastruktur- und Plattform-Repositories: Kubernetes-Manifeste und Helm-Charts, Terraform-Module, Ansible-Rollen, GitOps-Setups mit Argo CD sowie die MkDocs-Sites und Taskfiles, die dazugehören. Er passt, wenn ein Projekt etwas ausrollt oder betreibt; für Anwendungscode in Python ist das [python-Image](python.md) gedacht.

## Überblick

| Eigenschaft | Wert |
|-------------|------|
| Image | `ghcr.io/nolte/vscode-devcontainers/devops:latest` |
| Template | `ghcr.io/nolte/vscode-devcontainers/templates/devops` |
| Basis | `mcr.microsoft.com/devcontainers/base:trixie` (Debian trixie) |
| Plattform | `linux/amd64` |
| Benutzer | `vscode` |
| Neu gebaut | wöchentlich und bei jeder Änderung auf `develop` |

## Werkzeuge

Die meisten Kommandozeilen-Werkzeuge installiert [asdf](https://asdf-vm.com) in den Versionen aus der `.tool-versions` des Images. Renovate hält diese Versionen aktuell, die Liste entspricht daher immer dem aktuellen Image:

```text
{% include "../../../images/devops/.devcontainer/.tool-versions" %}
```

Auf anderem Weg installiert:

| Werkzeug | Quelle | Hinweis |
|----------|--------|---------|
| docker CLI | Feature `docker-outside-of-docker` | Spricht über den eingebundenen Socket mit dem Docker-Daemon des Hosts; gestartete Container laufen neben dem Dev Container, nicht darin. |
| skaffold | Release-Binary | Mit Prüfsumme verifiziert, weil das asdf-Plugin nicht mehr verfügbar ist. |
| Python 3 | Debian-Paket (`os-provided`) | Interpreter für ansible, pre-commit und die Docs-Umgebung. |
| ansible, pre-commit | Dev Container Features (pipx) | |
| Node.js LTS | Dev Container Feature | Laufzeit für Claude Code und npm-basierte Werkzeuge. |
| [Claude Code](https://docs.anthropic.com/en/docs/claude-code) | Dev Container Feature | `claude` liegt im `PATH`. |

Ein Projekt kann eigene Werkzeugversionen festlegen: Eine `.tool-versions` im Workspace hat Vorrang, und `asdf install` installiert, was fehlt.

## Docs- und Task-Umgebung

- **MkDocs** liegt in einer eigenen virtuellen Umgebung unter `~/.venvs/docs` und kommt so den Python-Abhängigkeiten eines Projekts nicht in die Quere. Die Portfolio-Taskfiles aktivieren sie. Sie enthält MkDocs mit Material, `include-markdown` und `static-i18n`, festgelegt in [`requirements-mkdocs.txt`](https://github.com/nolte/vscode-devcontainers/blob/develop/images/shared/requirements-mkdocs.txt).

- **Globale Taskfiles**: `task -g` führt die Module `mkdocs` und `pre-commit` aus [nolte/taskfiles](https://github.com/nolte/taskfiles) aus, die beim Build nach `~/.local/share/taskfile-collection` geklont werden.
- **Remote-Taskfile-Includes** sind eingeschaltet (`TASK_X_REMOTE_TASKFILES=1`), und `raw.githubusercontent.com` gilt als vertrauenswürdig. Ein Projekt-Taskfile kann nolte/taskfiles daher per URL einbinden, ohne interaktive Rückfrage.

## VS Code-Erweiterungen

| Erweiterung | Zweck |
|-------------|-------|
| `eamodio.gitlens` | Git-Historie und Blame |
| `editorconfig.editorconfig` | Wendet `.editorconfig` an |
| `github.vscode-github-actions` | GitHub-Actions-Workflows |
| `hashicorp.terraform` | Terraform |
| `ms-kubernetes-tools.vscode-kubernetes-tools` | Kubernetes-Cluster und -Manifeste |
| `oderwat.indent-rainbow` | Einrückungshilfen für YAML |
| `redhat.ansible` | Ansible |
| `redhat.vscode-yaml` | YAML mit Schema-Validierung |

Die Erweiterungen stehen in den Image-Metadaten: VS Code installiert sie beim Start des Containers, und die `devcontainer.json` eines Projekts kann weitere ergänzen.

## Verwendung

```json
{
  "name": "my-project",
  "image": "ghcr.io/nolte/vscode-devcontainers/devops:latest"
}
```

Auf dem Host muss ein Docker-Daemon laufen; die docker CLI im Container nutzt ihn. Wie man stattdessen das Template anwendet, steht unter [Erste Schritte](../getting-started/index.md).

## Quellen

- [`images/devops/.devcontainer/`](https://github.com/nolte/vscode-devcontainers/tree/develop/images/devops/.devcontainer): `devcontainer.json`, `Dockerfile`, `.tool-versions`
- [`images/shared/`](https://github.com/nolte/vscode-devcontainers/tree/develop/images/shared): Docs-Umgebung und globale Taskfiles
