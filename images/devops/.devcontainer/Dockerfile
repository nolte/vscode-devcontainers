ARG BASE_IMAGE=mcr.microsoft.com/devcontainers/base:trixie
FROM ${BASE_IMAGE}

# CLI tooling is managed with asdf from .tool-versions, the same way as in
# https://github.com/nolte/workstation. Renovate updates .tool-versions.

# renovate: datasource=github-releases depName=asdf-vm/asdf
ARG ASDF_VERSION=v0.20.3
ARG USERNAME=vscode

ENV ASDF_DATA_DIR=/home/${USERNAME}/.asdf
ENV PATH=${ASDF_DATA_DIR}/shims:${PATH}

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

# python3-venv for the docs venv; the base image ships no Python.
RUN apt-get update \
  && apt-get install -y --no-install-recommends python3-venv \
  && rm -rf /var/lib/apt/lists/*

RUN curl -fsSL "https://github.com/asdf-vm/asdf/releases/download/${ASDF_VERSION}/asdf-${ASDF_VERSION}-linux-amd64.tar.gz" \
    | tar -xz -C /usr/local/bin asdf

# skaffold: its asdf plugin in the asdf index is gone (404), so install the
# release binary and verify it against the published checksum.
# renovate: datasource=github-releases depName=GoogleContainerTools/skaffold
ARG SKAFFOLD_VERSION=v2.26.0
RUN base="https://storage.googleapis.com/skaffold/releases/${SKAFFOLD_VERSION}" \
  && curl -fsSLo /tmp/skaffold-linux-amd64 "${base}/skaffold-linux-amd64" \
  && curl -fsSLo /tmp/skaffold-linux-amd64.sha256 "${base}/skaffold-linux-amd64.sha256" \
  && (cd /tmp && sha256sum -c skaffold-linux-amd64.sha256) \
  && install -m 0755 /tmp/skaffold-linux-amd64 /usr/local/bin/skaffold \
  && rm /tmp/skaffold-linux-amd64 /tmp/skaffold-linux-amd64.sha256

USER ${USERNAME}
COPY --chown=${USERNAME}:${USERNAME} devops/.devcontainer/.tool-versions /home/${USERNAME}/.tool-versions
WORKDIR /home/${USERNAME}
RUN cut -d' ' -f1 .tool-versions | xargs -n1 asdf plugin add \
  && asdf install \
  && rm -rf "${ASDF_DATA_DIR}/downloads"

# MkDocs environment at ~/.venvs/docs for the portfolio docs tasks
# (nolte/taskfiles); pins in images/shared/requirements-mkdocs.txt.
COPY --chown=${USERNAME}:${USERNAME} shared/requirements-mkdocs.lock.txt /tmp/requirements-mkdocs.lock.txt
RUN python3 -m venv .venvs/docs \
  && .venvs/docs/bin/pip install --no-cache-dir --require-hashes --only-binary :all: -r /tmp/requirements-mkdocs.lock.txt \
  && rm /tmp/requirements-mkdocs.lock.txt

# Global taskfiles for `task -g`, as on the workstation: nolte/taskfiles in
# ~/.local/share/taskfile-collection plus ~/Taskfile.yml. ADD checks the
# remote branch on every build, so the weekly rebuild picks up new commits.
ADD --chown=${USERNAME}:${USERNAME} https://github.com/nolte/taskfiles.git#develop /home/${USERNAME}/.local/share/taskfile-collection
COPY --chown=${USERNAME}:${USERNAME} shared/Taskfile.yml /home/${USERNAME}/Taskfile.yml
COPY --chown=${USERNAME}:${USERNAME} shared/.taskrc.yml /home/${USERNAME}/.taskrc.yml
# Remote taskfiles are still an experiment in Task 3; the portfolio repos need them.
ENV TASK_X_REMOTE_TASKFILES=1

WORKDIR /
USER root

# OCI labels (spec dockerfile-best-practices); version, revision and created
# are passed in by images.yml through build.args in devcontainer.json.
ARG BASE_IMAGE
ARG IMAGE_VERSION=local
ARG IMAGE_REVISION=unknown
ARG IMAGE_CREATED=unknown
LABEL org.opencontainers.image.source="https://github.com/nolte/vscode-devcontainers" \
      org.opencontainers.image.title="vscode-devcontainers/devops" \
      org.opencontainers.image.description="Dev Container image with Kubernetes, Helm, Terraform and Ansible tooling managed by asdf" \
      org.opencontainers.image.url="https://github.com/nolte/vscode-devcontainers" \
      org.opencontainers.image.documentation="https://nolte.github.io/vscode-devcontainers/" \
      org.opencontainers.image.licenses="MIT" \
      org.opencontainers.image.base.name="${BASE_IMAGE}" \
      org.opencontainers.image.version="${IMAGE_VERSION}" \
      org.opencontainers.image.revision="${IMAGE_REVISION}" \
      org.opencontainers.image.created="${IMAGE_CREATED}"
