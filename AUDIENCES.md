# Audiences—nolte/vscode-devcontainers

<!--
Minimal audience artifact for the documentation frontmatter; refine it with the
`audience-identify` skill per spec/project/audience-identification/.
-->

## Bounded context

- `nolte/vscode-devcontainers` publishes prebuilt Dev Container images
  (`devops`, `python`) and Dev Container templates to GHCR.
- Consumers reference an image or apply a template in their own repository.
- Out of scope: the consuming projects themselves and personal dotfiles.

## Audiences

- **user**: _category_: direct-consumer · _surface_: GHCR images, templates,
  README, docs site · _expectation_: open a project in a working toolchain with
  one line of configuration · _track_: `user-docs` · _status_: assumed ·
  _criticality_: primary
- **contributor**: _category_: maintainer · _surface_: `images/`, `templates/`,
  `.tool-versions`, Taskfile, workflows · _expectation_: add or bump a tool and
  verify the image locally before merging · _track_: `developer-docs` ·
  _status_: assumed · _criticality_: secondary
