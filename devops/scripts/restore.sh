#!/usr/bin/env bash
set -Eeuo pipefail
cd "$(dirname "$0")/.."
[[ "${CONFIRM_RESTORE:-}" == isolated ]] || { echo 'Set CONFIRM_RESTORE=isolated'; exit 64; }
file="backups/${1:-nestmates.archive.gz}"
[[ "$file" =~ ^backups/[a-zA-Z0-9._-]+\.archive\.gz$ && -f "$file" && ! -L "$file" ]] || exit 64
shasum -a 256 -c "$file.sha256"
name=nestmates-devops-restore
volume=nestmates-devops_restore
config=nestmates-devops_restore-config
if docker container inspect "$name" >/dev/null 2>&1 || docker volume inspect "$volume" >/dev/null 2>&1 || docker volume inspect "$config" >/dev/null 2>&1; then
  echo 'Recovery target exists; refusing overwrite'; exit 65
fi
live=$(docker compose --env-file release.env ps -q mongo)
cleanup() {
  docker rm -f "$name" >/dev/null 2>&1 || true
  docker volume rm "$volume" "$config" >/dev/null 2>&1 || true
}
docker volume create --label nestmates.devops=recovery "$volume" >/dev/null
docker volume create --label nestmates.devops=recovery "$config" >/dev/null
trap cleanup EXIT
docker run -d --name "$name" --platform linux/amd64 --network none --memory 768m --cpus 1 --pids-limit 256 --security-opt no-new-privileges:true -v "$volume:/data/db" -v "$config:/data/configdb" mongo:8.0@sha256:9441accde1ef1963cd2c03f8b375d0e68fd0eec1ee087fb5735a4a688023e4f4 >/dev/null
ready=0
for _ in $(seq 1 50); do
  if docker exec "$name" mongosh --quiet --eval 'db.adminCommand({ping:1}).ok' >/dev/null 2>&1; then ready=1; break; fi
  sleep 2
done
test "$ready" = 1
docker inspect -f 'Network={{.HostConfig.NetworkMode}} Ports={{json .HostConfig.PortBindings}}' "$name"
docker exec -i "$name" mongorestore --archive --gzip --nsInclude 'nestmates.*' --stopOnError < "$file"
docker exec "$name" mongosh nestmates --quiet --eval 'const doc=db.users.findOne({email:/^rehearsal-/}); if(!doc) quit(1); db.users.deleteOne({_id:doc._id}); if(db.users.findOne({_id:doc._id})) quit(1); print("PASS: removed synthetic account in isolated recovery database");'
docker exec -i "$name" mongorestore --archive --gzip --nsInclude 'nestmates.*' --drop --stopOnError < "$file"
docker exec "$name" mongosh nestmates --quiet --eval 'if (!db.users.findOne({email:/^rehearsal-/})) quit(1); print("PASS: synthetic account restored");'
test "$live" = "$(docker compose --env-file release.env ps -q mongo)"
bash scripts/smoke.sh
echo 'PASS: verified recovery in an isolated database, live MongoDB unchanged'
