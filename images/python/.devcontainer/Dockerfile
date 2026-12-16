ARG BASE_IMAGE=mcr.microsoft.com/devcontainers/python:3.14-trixie
FROM ${BASE_IMAGE}

# OCI labels (spec dockerfile-best-practices); version, revision and created
# are passed in by images.yml through build.args in devcontainer.json.
ARG BASE_IMAGE
ARG IMAGE_VERSION=local
ARG IMAGE_REVISION=unknown
ARG IMAGE_CREATED=unknown
LABEL org.opencontainers.image.source="https://github.com/nolte/vscode-devcontainers" \
      org.opencontainers.image.title="vscode-devcontainers/python" \
      org.opencontainers.image.description="Dev Container image with Python 3.14, pre-commit and tox" \
      org.opencontainers.image.url="https://github.com/nolte/vscode-devcontainers" \
      org.opencontainers.image.documentation="https://nolte.github.io/vscode-devcontainers/" \
      org.opencontainers.image.licenses="MIT" \
      org.opencontainers.image.base.name="${BASE_IMAGE}" \
      org.opencontainers.image.version="${IMAGE_VERSION}" \
      org.opencontainers.image.revision="${IMAGE_REVISION}" \
      org.opencontainers.image.created="${IMAGE_CREATED}"
