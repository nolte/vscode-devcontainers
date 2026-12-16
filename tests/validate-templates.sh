#!/usr/bin/env bash
# Validate every Dev Container template under templates/src/:
#   - devcontainer-template.json parses and its id matches the folder name
#   - the template's devcontainer.json resolves with the Dev Container CLI
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cli=(npx -y @devcontainers/cli)
failed=0

for dir in "$root"/templates/src/*/; do
  id="$(basename "$dir")"
  if ! jq -e --arg id "$id" '.id == $id' "$dir/devcontainer-template.json" >/dev/null; then
    echo "FAIL $id: id in devcontainer-template.json does not match the folder name"
    failed=1
    continue
  fi
  if ! "${cli[@]}" read-configuration --workspace-folder "$dir" >/dev/null 2>&1; then
    echo "FAIL $id: devcontainer.json does not resolve"
    failed=1
    continue
  fi
  echo "ok   $id"
done

exit "$failed"
