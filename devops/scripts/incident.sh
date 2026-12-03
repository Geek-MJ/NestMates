#!/usr/bin/env bash
set -Eeuo pipefail
cd "$(dirname "$0")/.."
dc() { docker compose --env-file release.env "$@"; }
base=http://127.0.0.1:8081
api_before=$(dc ps -q api)
recover() { dc start mongo >/dev/null 2>&1 || true; }
trap recover EXIT
dc stop mongo
echo 'Injected fault: MongoDB stopped, API remains running'
ready=0
for _ in $(seq 1 30); do
  code=$(curl -s --max-time 3 -o /dev/null -w '%{http_code}' "$base/readyz" || true)
  if [[ "$code" == 503 ]]; then ready=1; break; fi
  sleep 2
done
[[ "$ready" == 1 ]]
[[ "$(curl -s --max-time 3 -o /dev/null -w '%{http_code}' "$base/healthz")" == 200 ]]
echo 'PASS: liveness 200 and readiness 503 during dependency failure'
dc start mongo
ready=0
for _ in $(seq 1 30); do
  if curl -fsS --max-time 3 "$base/readyz" >/dev/null 2>&1; then ready=1; break; fi
  sleep 2
done
[[ "$ready" == 1 ]]
[[ "$(dc ps -q api)" == "$api_before" ]]
bash scripts/smoke.sh
trap - EXIT
echo 'PASS: database restart recovered readiness without API recreation'
