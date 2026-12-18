---
title: python-Image
audience: [user]
content_mode: reference
track: user-docs
last_updated: 2026-12-18
---

# python-Image

Der python-Container ist die Arbeitsumgebung für Repositories mit Python-Anwendungen und -Bibliotheken: ein aktuelles CPython mit den üblichen Test- und Lint-Werkzeugen sowie dieselbe Docs- und Task-Umgebung wie im [devops-Image](devops.md). Er passt, wenn das Hauptprodukt eines Projekts Python-Code ist; für Infrastrukturarbeit ist das devops-Image gedacht.

## Überblick

| Eigenschaft | Wert |
|-------------|------|
| Image | `ghcr.io/nolte/vscode-devcontainers/python:latest` |
| Template | `ghcr.io/nolte/vscode-devcontainers/templates/python` |
| Basis | `mcr.microsoft.com/devcontainers/python:3.15-trixie` (Debian trixie) |
| Plattform | `linux/amd64` |
| Benutzer | `vscode` |
| Neu gebaut | wöchentlich und bei jeder Änderung auf `develop` |

## Werkzeuge

| Werkzeug | Quelle | Hinweis |
|----------|--------|---------|
| Python 3.15 | Basis-Image | Der Interpreter folgt dem Tag des Basis-Images, den Renovate aktualisiert. |
| gh | Dev Container Feature | GitHub CLI |
| pre-commit, tox | Dev Container Features (pipx) | Liegen außerhalb der Projektumgebung. |
| Node.js LTS | Dev Container Feature | Laufzeit für Claude Code und npm-basierte Werkzeuge. |
| [Claude Code](https://docs.anthropic.com/en/docs/claude-code) | Dev Container Feature | `claude` liegt im `PATH`. |

[asdf](https://asdf-vm.com) installiert die übrigen Werkzeuge in den Versionen aus der `.tool-versions` des Images:

```text
{% include "../../../images/python/.devcontainer/.tool-versions" %}
```

Ein Projekt kann weitere Werkzeuge in seiner eigenen `.tool-versions` festlegen und mit `asdf install` installieren. Projektabhängigkeiten gehören in die virtuelle Umgebung des Projekts, nicht ins Image.

## Docs- und Task-Umgebung

- **MkDocs** liegt in einer eigenen virtuellen Umgebung unter `~/.venvs/docs` und kommt so den Abhängigkeiten des Projekts nicht in die Quere. Die Portfolio-Taskfiles aktivieren sie. Sie enthält MkDocs mit Material, `include-markdown` und `static-i18n`, festgelegt in [`requirements-mkdocs.txt`](https://github.com/nolte/vscode-devcontainers/blob/develop/images/shared/requirements-mkdocs.txt).

- **Globale Taskfiles**: `task -g` führt die Module `mkdocs` und `pre-commit` aus [nolte/taskfiles](https://github.com/nolte/taskfiles) aus, die beim Build nach `~/.local/share/taskfile-collection` geklont werden.
- **Remote-Taskfile-Includes** sind eingeschaltet (`TASK_X_REMOTE_TASKFILES=1`), und `raw.githubusercontent.com` gilt als vertrauenswürdig. Ein Projekt-Taskfile kann nolte/taskfiles daher per URL einbinden, ohne interaktive Rückfrage.

## VS Code-Erweiterungen

| Erweiterung | Zweck |
|-------------|-------|
| `ms-python.python` | Python-Sprachunterstützung, Debugging, Test-Explorer |
| `charliermarsh.ruff` | Linting und Formatierung mit Ruff |
| `eamodio.gitlens` | Git-Historie und Blame |
| `editorconfig.editorconfig` | Wendet `.editorconfig` an |
| `github.vscode-github-actions` | GitHub-Actions-Workflows |
| `hashicorp.terraform` | Terraform |
| `ms-kubernetes-tools.vscode-kubernetes-tools` | Kubernetes-Manifeste |
| `oderwat.indent-rainbow` | Einrückungshilfen |
| `redhat.ansible` | Ansible |
| `redhat.vscode-yaml` | YAML mit Schema-Validierung |

Die Erweiterungen stehen in den Image-Metadaten: VS Code installiert sie beim Start des Containers, und die `devcontainer.json` eines Projekts kann weitere ergänzen.

## Verwendung

```json
{
  "name": "my-project",
  "image": "ghcr.io/nolte/vscode-devcontainers/python:latest"
}
```

Wie man stattdessen das Template anwendet, steht unter [Erste Schritte](../getting-started/index.md).

## Quellen

- [`images/python/.devcontainer/`](https://github.com/nolte/vscode-devcontainers/tree/develop/images/python/.devcontainer): `devcontainer.json`, `Dockerfile`, `.tool-versions`
- [`images/shared/`](https://github.com/nolte/vscode-devcontainers/tree/develop/images/shared): Docs-Umgebung und globale Taskfiles
