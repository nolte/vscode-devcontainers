ARG BASE_IMAGE=mcr.microsoft.com/devcontainers/base:trixie
FROM ${BASE_IMAGE}

# CLI tooling is managed with asdf from .tool-versions, the same way as in
# https://github.com/nolte/workstation. Renovate updates .tool-versions.

# renovate: datasource=github-releases depName=asdf-vm/asdf
ARG ASDF_VERSION=v0.20.2
ARG USERNAME=vscode

ENV ASDF_DATA_DIR=/home/${USERNAME}/.asdf
ENV PATH=${ASDF_DATA_DIR}/shims:${PATH}

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

RUN curl -fsSL "https://github.com/asdf-vm/asdf/releases/download/${ASDF_VERSION}/asdf-${ASDF_VERSION}-linux-amd64.tar.gz" \
    | tar -xz -C /usr/local/bin asdf

USER ${USERNAME}
COPY --chown=${USERNAME}:${USERNAME} .tool-versions /home/${USERNAME}/.tool-versions
WORKDIR /home/${USERNAME}
RUN cut -d' ' -f1 .tool-versions | xargs -n1 asdf plugin add \
  && asdf install \
  && rm -rf "${ASDF_DATA_DIR}/downloads"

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
