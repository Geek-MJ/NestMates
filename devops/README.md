# NestMates — DevOps use case

Supplementary individual exercise for the Docker Delivery course. The original software engineering project and its live Vercel/Render environment remain unchanged. The isolated local stack uses synthetic data, not the existing MongoDB Atlas database.

## TD integration

| TD | Implementation | Evidence |
|---|---|---|
| TD01 | Container lifecycle, loopback proxy, health and SPA routes | [Lifecycle](evidence/TD01/lifecycle.txt) |
| TD02 | Multi-stage Dockerfiles, lockfiles, OCI labels, GHCR digests | [Build](evidence/TD02/), [CI release](evidence/TD06/baseline/) |
| TD03 | Private MongoDB, protected file secrets, named volumes, record persistence, backup and isolated restore | [Persistence and recovery](evidence/TD03/) |
| TD04 | Health-aware Compose, Nginx routing and WebSocket upgrade, dependency fault and recovery | [Incident](evidence/TD04/incident.txt) |
| TD05 | Non-root API/proxy, read-only roots, bounded resources, dropped capabilities, SBOM and vulnerability review | [Runtime checks](evidence/TD05/runtime.txt), [Scan comparison](evidence/TD05/scan-summary.md), [Final review](evidence/TD06/final/REVIEW.md) |
| TD06 | Hosted validation/build/publish/scan/candidate workflow, digest-only local promotion and recovery | [Release evidence](evidence/TD06/) |

## Architecture

Browser → Nginx (127.0.0.1:8081) → Express/Socket.IO (3000) → MongoDB (27017).

Nginx serves the Vite SPA, handles browser refreshes and forwards REST and Socket.IO traffic. Only the proxy publishes a port. The API joins separate edge and internal data networks. MongoDB stores its data in a Compose-owned volume and the application authenticates as a database-scoped read/write user. JWT and MongoDB credentials are mounted from protected host files. Translation and SMTP are intentionally unconfigured in this isolated rehearsal.

See [runbook](RUNBOOK.md), [security](SECURITY.md), [Kubernetes handoff](KUBERNETES.md), and [claims index](claims-index.md). The actual local environment is Docker Desktop on macOS, with linux/amd64 containers. Independent approval and partner replay were not performed. This is supplementary evidence, not an approved replacement for the professor's Flask/PostgreSQL project.

## Release

The final published candidate is the checksum-bound pair in [evidence/TD06/final/release.env](evidence/TD06/final/release.env). Hosted integration tests: 100 passed, zero failed. Historical candidates are retained only to reproduce the actual recovery exercises. AI assistance was used for implementation, execution, debugging and documentation; the student must review and explain the result.

The original frontend and backend source files are unchanged on main. Docker-specific health endpoints and mounted-file configuration are applied only inside the API image by devops/build/adapt-runtime.mjs. The existing Vercel/Render application configuration and CI workflow are retained. Historical images and evidence refer to their actual source commits.
