#!/usr/bin/env bash
set -Eeuo pipefail
cd "$(dirname "$0")/.."
source scripts/release-common.sh
[[ $# == 1 && "${CONFIRM_LOCAL_DEPLOY:-}" == yes ]] || { echo 'Explicit local rehearsal confirmation required'; exit 64; }
dir=$(cd "$1" && pwd)
candidate="$dir/release.env"
validate_release "$candidate"
[[ -s "$dir/REVIEW.md" ]] || { echo 'Scan review required'; exit 65; }
(cd "$dir" && shasum -a 256 -c SHA256SUMS)
unset NEST_API_IMAGE NEST_PROXY_IMAGE
umask 077
mkdir -p state
mkdir state/operation.lock || exit 75
trap 'rmdir state/operation.lock' EXIT
sha=$(value "$candidate" RELEASE_GIT_SHA)
db_before=$(dc release.env ps -q mongo)
[[ -n "$db_before" ]]
# Bootstrap can replace the locally built first release. Subsequent promotions
# require a known-good immutable release and retain it before activation.
if validate_release release.env >/dev/null 2>&1; then
  initial=no
  [[ "$(value release.env NEST_API_IMAGE)" != "$(value "$candidate" NEST_API_IMAGE)" ]] || exit 65
  cp release.env state/known-good.env
else
  initial=yes
  [[ "${ALLOW_INITIAL_BOOTSTRAP:-}" == yes ]] || { echo 'Initial registry bootstrap must be explicit'; exit 65; }
  cp release.env state/local-bootstrap.env
fi
expected="${INJECT_EXPECTED_SHA:-$sha}"
if ! activate "$candidate" "$expected"; then
  echo 'Candidate failed; recovering recorded prior release' >&2
  if [[ "$initial" == no ]]; then
    prior_sha=$(value state/known-good.env RELEASE_GIT_SHA)
    activate state/known-good.env "$prior_sha" || { echo 'RECOVERY FAILED'; exit 70; }
  else
    dc state/local-bootstrap.env up -d --no-build --no-deps --force-recreate --wait --wait-timeout 90 api proxy
    bash scripts/smoke.sh
  fi
  echo 'PASS: rejected candidate and recovered prior release'
  exit 69
fi
[[ "$db_before" == "$(dc "$candidate" ps -q mongo)" ]]
if [[ "$initial" == no ]]; then install_release state/known-good.env state/previous.env; fi
install_release "$candidate" release.env
echo "PASS: local immutable release $sha; MongoDB container retained"
