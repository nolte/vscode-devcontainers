FROM mcr.microsoft.com/devcontainers/base:trixie

# Release binaries are fetched from their download URLs instead of via
# devcontainers-extra features, which query the unauthenticated GitHub API
# and hit its rate limit on shared CI runners.

# renovate: datasource=github-releases depName=kubernetes-sigs/kind
ARG KIND_VERSION=v0.33.0
# renovate: datasource=github-releases depName=ahmetb/kubectx
ARG KUBECTX_VERSION=v0.11.0
# renovate: datasource=github-releases depName=argoproj/argo-cd
ARG ARGOCD_VERSION=v3.6.7
# renovate: datasource=github-releases depName=terraform-docs/terraform-docs
ARG TERRAFORM_DOCS_VERSION=v0.25.1
# renovate: datasource=github-releases depName=nektos/act
ARG ACT_VERSION=v0.2.99

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

RUN apt-get update \
  && apt-get install -y --no-install-recommends shellcheck \
  && rm -rf /var/lib/apt/lists/*

RUN gh=https://github.com \
  && curl -fsSLo /usr/local/bin/kind "$gh/kubernetes-sigs/kind/releases/download/${KIND_VERSION}/kind-linux-amd64" \
  && curl -fsSLo /usr/local/bin/argocd "$gh/argoproj/argo-cd/releases/download/${ARGOCD_VERSION}/argocd-linux-amd64" \
  && chmod +x /usr/local/bin/kind /usr/local/bin/argocd \
  && for tool in kubectx kubens; do \
       curl -fsSL "$gh/ahmetb/kubectx/releases/download/${KUBECTX_VERSION}/${tool}_${KUBECTX_VERSION}_linux_x86_64.tar.gz" \
         | tar -xz -C /usr/local/bin "$tool"; \
     done \
  && curl -fsSL "$gh/terraform-docs/terraform-docs/releases/download/${TERRAFORM_DOCS_VERSION}/terraform-docs-${TERRAFORM_DOCS_VERSION}-linux-amd64.tar.gz" \
       | tar -xz -C /usr/local/bin terraform-docs \
  && curl -fsSL "$gh/nektos/act/releases/download/${ACT_VERSION}/act_Linux_x86_64.tar.gz" \
       | tar -xz -C /usr/local/bin act
