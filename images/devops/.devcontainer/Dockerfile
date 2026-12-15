FROM mcr.microsoft.com/devcontainers/base:trixie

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
