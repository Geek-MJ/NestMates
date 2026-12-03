#!/usr/bin/env bash
set -Eeuo pipefail
cd "$(dirname "$0")/.."
umask 077
file="backups/${1:-nestmates.archive.gz}"
[[ "$file" =~ ^backups/[a-zA-Z0-9._-]+\.archive\.gz$ && ! -e "$file" && ! -L "$file" ]] || exit 64
mkdir -p backups
tmp=$(mktemp backups/.archive.XXXXXX)
trap 'rm -f "$tmp"' EXIT
docker compose --env-file release.env exec -T mongo sh -ec '
  umask 077
  conf=$(mktemp)
  trap "rm -f \"$conf\"" EXIT
  printf "password: %s\n" "$(cat /run/secrets/mongo_app_password)" > "$conf"
  mongodump --config="$conf" --host 127.0.0.1 --username nestmates --authenticationDatabase nestmates --db nestmates --archive --gzip
' > "$tmp"
test -s "$tmp"
mv "$tmp" "$file"
shasum -a 256 "$file" > "$file.sha256"
cat "$file.sha256"
echo 'PASS: logical MongoDB backup'
