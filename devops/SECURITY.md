# Security and residual risk

The proxy is reachable only from host loopback. MongoDB is isolated on an internal network and has no published host port. API/proxy run as non-root with read-only filesystems, all capabilities dropped, no-new-privileges and bounded resources; MongoDB initialization retains its image's required root startup operations but its steady-state PID 1 is non-root. The API uses a database-scoped readWrite account, not the MongoDB root account.

The generated secret files are mounted read-only. Their local parent directory is mode 0700, and the files are readable to the container user. This was tested on Docker Desktop; a Linux deployment needs a deliberate ownership and permission policy. Never export secrets, backup archives, registry tokens or real household data. Logs are local demonstration logs; no explicit log rotation or TLS ingress was verified.

Trivy reports and CycloneDX SBOMs for both application images are retained by digest. High and critical findings must be reviewed and remediated before public deployment. The initial local rehearsal is not production acceptance; the updated runtime bases address some findings. The MongoDB base is pinned but is not included in the two application-image scan artifacts. No claim is made that every application dependency or vulnerability is safe.

No changes were made to the existing Vercel/Render deployment, MongoDB Atlas data or other local Docker projects.
