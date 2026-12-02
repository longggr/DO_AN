#!/usr/bin/env bash
set -euo pipefail
umask 077

if [[ ! ${SSH_ORIGINAL_COMMAND:-} =~ ^deploy-frontend\ ([a-f0-9]{40})$ ]]; then
  echo "Invalid frontend deployment request" >&2
  exit 2
fi
commit=${BASH_REMATCH[1]}
IFS= read -r registry_token
[[ -n "$registry_token" ]]

export DOCKER_CONFIG
DOCKER_CONFIG=$(mktemp -d)
trap 'rm -f "$DOCKER_CONFIG/config.json"; rmdir "$DOCKER_CONFIG"' EXIT
printf '%s' "$registry_token" | docker login ghcr.io -u longggr --password-stdin
unset registry_token

bash /root/smashhub-ci/deploy-vps.sh frontend \
  "ghcr.io/longggr/complete-smashhub-e-commerce-platform-frontend:$commit" </dev/null
