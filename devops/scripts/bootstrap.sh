#!/usr/bin/env bash
set -Eeuo pipefail
cd "$(dirname "$0")/.."
umask 077
mkdir -p secrets backups state
chmod 700 secrets backups state
for name in jwt_secret mongo_root_password mongo_app_password; do
  if [[ ! -f "secrets/$name" ]]; then openssl rand -hex 32 > "secrets/$name"; fi
  # The protected host directory is 0700; container non-root UIDs read file mounts.
  chmod 444 "secrets/$name"
done
