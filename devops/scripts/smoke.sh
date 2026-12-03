#!/usr/bin/env bash
set -Eeuo pipefail
cd "$(dirname "$0")/.."
base=http://127.0.0.1:8081
for path in / /tasks /chat /healthz /readyz /api/health /version; do
  code=$(curl --max-time 10 -s -o /dev/null -w '%{http_code}' "$base$path")
  [[ "$code" == 200 ]]
  printf 'PASS %s HTTP %s\n' "$path" "$code"
done
curl -fsS "$base/version" | python3 -c 'import json,os,sys; v=json.load(sys.stdin); assert v["application"]=="nestmates"; expected=os.environ.get("EXPECTED_GIT_SHA"); assert not expected or v["git_sha"]==expected; print("PASS release",v["git_sha"])'
curl -fsS "$base/socket.io/?EIO=4&transport=polling" | python3 -c 'import sys; s=sys.stdin.read(); assert s.startswith("0{"); print("PASS Socket.IO polling handshake")'
