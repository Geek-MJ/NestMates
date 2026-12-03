# Local operations

Run from the NestMates repository root on the dedicated devops-usecase branch. Docker Desktop, Bash, Python 3, curl, openssl and access to the release packages are needed.

1. Run `bash devops/scripts/bootstrap.sh`. This creates protected local files only when missing.
2. Use the final checksum-verified release in `devops/evidence/TD06/final/`. Both GHCR packages are public. Authenticate to GHCR using an authorized account if the packages are private. Copy its release.env to devops/release.env. Do not copy production credentials.
3. Start with `docker compose --env-file devops/release.env -f devops/compose.yaml pull`, then `docker compose --env-file devops/release.env -f devops/compose.yaml up -d --wait --wait-timeout 180`.
4. Access http://127.0.0.1:8081. Run `bash devops/scripts/smoke.sh`, `python3 devops/scripts/verify_runtime.py`, and `python3 devops/scripts/regression.py`. Regression creates a synthetic account. Do not point these scripts at production.
5. For the controlled dependency failure run `bash devops/scripts/incident.sh`. It stops only the isolated MongoDB and waits for readiness recovery.
6. Run `bash devops/scripts/backup.sh rehearsal.archive.gz` and `CONFIRM_RESTORE=isolated bash devops/scripts/restore.sh rehearsal.archive.gz`. The latter restores to a disposable network-none database; use only the synthetic rehearsal data.
7. For a reviewed candidate use `CONFIRM_LOCAL_DEPLOY=yes bash devops/scripts/deploy.sh evidence/TD06/final`. The argument is relative to devops because the script enters that directory. It verifies checksums, exact repository coordinates and OCI revisions, recreates the API/proxy only, and restores the previous immutable release on failure. Initial bootstrap from local tags additionally requires ALLOW_INITIAL_BOOTSTRAP=yes. Use `bash devops/scripts/rollback.sh` after a successful promotion to return to the recorded previous immutable pair.
8. Stop with `docker compose --env-file devops/release.env -f devops/compose.yaml stop`. Retain the named volumes. Do not use global prune or remove other projects.

GitHub Actions produces release artifacts but does not deploy remotely. The operator confirmation is only for local testing, not independent production approval. The previous release is retained for recovery; do not promote unresolved critical findings to a public service.
