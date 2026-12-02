#!/usr/bin/env bash
set -euo pipefail

service=${1:?Missing service}
image=${2:?Missing image}
case "$service:$image" in
  backend:ghcr.io/*-backend:*|frontend:ghcr.io/*-frontend:*) ;;
  *) echo "Unexpected deployment target" >&2; exit 2 ;;
esac

cd /root
umask 077
exec 9>.smashhub-deploy.lock
flock -n 9

base=(docker compose --env-file .env.vps -f compose.vps.yaml)
override=compose.images.yaml
if [[ ! -f "$override" ]]; then
  printf '%s\n' 'services: {}' > "$override"
fi
current=("${base[@]}" -f "$override")
previous=$(mktemp)
candidate=$(mktemp)
trap 'rm -f "$previous" "$candidate"' EXIT
cp "$override" "$previous"

resolve_image() {
  "${current[@]}" config --images "$1"
}

backend_image=$(resolve_image backend)
frontend_image=$(resolve_image frontend)
case "$service" in
  backend) backend_image=$image ;;
  frontend) frontend_image=$image ;;
esac

printf 'services:\n  backend:\n    image: "%s"\n  frontend:\n    image: "%s"\n' \
  "$backend_image" "$frontend_image" > "$candidate"

docker pull "$image"
"${base[@]}" -f "$candidate" config --quiet
install -m 600 "$candidate" "$override"

healthy() {
  local attempt
  for attempt in {1..35}; do
    if curl --noproxy '*' --resolve smashhub.id.vn:443:127.0.0.1 -fsS \
        --max-time 5 -o /dev/null https://smashhub.id.vn/ &&
      curl --noproxy '*' --resolve smashhub.id.vn:443:127.0.0.1 -fsS \
        --max-time 5 'https://smashhub.id.vn/cms/products?size=1' |
        grep -Eq '"totalElements"[[:space:]]*:[[:space:]]*[0-9]+'; then
      return 0
    fi
    sleep 2
  done
  return 1
}

if "${current[@]}" up -d --no-deps --no-build "$service" &&
   { [[ "$service" != backend ]] || "${current[@]}" up -d --no-deps --no-build --force-recreate frontend; } &&
   healthy; then
  echo "Deployment healthy: $image"
  exit 0
fi

echo "Health check failed, restoring previous image. Database migrations are not rolled back." >&2
install -m 600 "$previous" "$override"
"${current[@]}" up -d --no-deps --no-build "$service"
if [[ "$service" == backend ]]; then
  "${current[@]}" up -d --no-deps --no-build --force-recreate frontend
fi
healthy
exit 1
