#!/usr/bin/env bash
# Sourced by the local rehearsal operations; no deployment on import.
validate_release() {
  python3 - "$1" <<'PY'
import re,sys,pathlib
lines=pathlib.Path(sys.argv[1]).read_text().splitlines()
d={}
for line in lines:
 k,v=line.split('=',1)
 assert k not in d and k in {'NEST_API_IMAGE','NEST_PROXY_IMAGE','RELEASE_GIT_SHA','RUN_ID'}, 'invalid release field'
 d[k]=v
for role in ('API','PROXY'):
 assert re.fullmatch('ghcr.io/geek-mj/nestmates-devops-'+role.lower()+r'@sha256:[0-9a-f]{64}',d['NEST_'+role+'_IMAGE']), 'mutable or unexpected image'
assert re.fullmatch(r'[0-9a-f]{40}',d['RELEASE_GIT_SHA']), 'invalid release SHA'
assert re.fullmatch(r'[0-9]+',d['RUN_ID']), 'invalid run ID'
PY
}
value() { sed -n "s/^$2=//p" "$1"; }
dc() { docker compose --env-file "$1" -f compose.yaml "${@:2}"; }
activate() {
  local file="$1" expected="$2" sha api proxy
  validate_release "$file" || return 1
  sha=$(value "$file" RELEASE_GIT_SHA)
  api=$(value "$file" NEST_API_IMAGE)
  proxy=$(value "$file" NEST_PROXY_IMAGE)
  dc "$file" pull api proxy || return 1
  for image in "$api" "$proxy"; do
    [[ "$(docker image inspect -f '{{index .Config.Labels "org.opencontainers.image.revision"}}' "$image")" == "$sha" ]] || return 1
  done
  dc "$file" up -d --no-build --no-deps --force-recreate --wait --wait-timeout 90 api proxy || return 1
  [[ "$(docker inspect -f '{{.Config.Image}}' "$(dc "$file" ps -q api)")" == "$api" ]] || return 1
  [[ "$(docker inspect -f '{{.Config.Image}}' "$(dc "$file" ps -q proxy)")" == "$proxy" ]] || return 1
  EXPECTED_GIT_SHA="$expected" bash scripts/smoke.sh || return 1
  NEST_RELEASE_FILE="$file" python3 scripts/regression.py || return 1
}
install_release() { cp "$1" "$2.next" && mv "$2.next" "$2"; }
