#!/usr/bin/env bash
set -Eeuo pipefail
cd "$(dirname "$0")/.."
source scripts/release-common.sh
unset NEST_API_IMAGE NEST_PROXY_IMAGE
umask 077
mkdir state/operation.lock || exit 75
trap 'rmdir state/operation.lock' EXIT
validate_release release.env
validate_release state/previous.env
[[ "$(value release.env NEST_API_IMAGE)" != "$(value state/previous.env NEST_API_IMAGE)" ]]
db_before=$(dc release.env ps -q mongo)
cp release.env state/current-before-rollback.env
sha=$(value state/previous.env RELEASE_GIT_SHA)
if ! activate state/previous.env "$sha"; then
  activate state/current-before-rollback.env "$(value state/current-before-rollback.env RELEASE_GIT_SHA)" || exit 70
  exit 69
fi
[[ "$db_before" == "$(dc state/previous.env ps -q mongo)" ]]
install_release state/previous.env release.env
install_release state/current-before-rollback.env state/previous.env
echo "PASS: restored previous immutable release $sha"
