#!/usr/bin/env bash
set -euo pipefail
IMAGE="${1:?Usage: $0 <image-ref>}"
CTR="pairdrop-smoke-$$"

cleanup() {
  docker rm -f "$CTR" >/dev/null 2>&1 || true
}
trap cleanup EXIT

docker run -d --name "$CTR" \
  --read-only --tmpfs /tmp:uid=1000,gid=1000 \
  --cap-drop ALL --security-opt no-new-privileges:true \
  "$IMAGE" >/dev/null

for _ in $(seq 1 30); do
  st="$(docker inspect -f '{{.State.Health.Status}}' "$CTR")"
  [ "$st" = "healthy" ] && break
  sleep 1
done
if [ "$(docker inspect -f '{{.State.Health.Status}}' "$CTR")" != "healthy" ]; then
  docker logs "$CTR" || true
  exit 1
fi

[ "$(docker exec "$CTR" id -u)" = "1000" ]
docker exec "$CTR" curl -fsS http://127.0.0.1:3000/ | grep -i "PairDrop" >/dev/null

if docker exec -e PORT=59999 "$CTR" /usr/local/bin/pairdrop-healthcheck; then
  echo "ERROR: healthcheck passed on closed port!" >&2
  exit 1
fi
echo "==> PairDrop smoke test PASSED."
