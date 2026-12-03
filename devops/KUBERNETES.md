# Kubernetes handoff

The proxy and API images would become Deployments with fixed digest references, non-root security contexts, readOnlyRootFilesystem, allowPrivilegeEscalation=false, capabilities.drop ALL, temporary emptyDir mounts and resource requests/limits. Use /healthz for process liveness, /readyz for readiness and /version for release identity. Route REST and Socket.IO through an ingress with WebSocket support and suitable timeouts. Enforce edge/data separation with NetworkPolicy and expose only the proxy service.

MongoDB would need persistent volumes, a database-scoped Secret and cluster-appropriate replica-set/backup configuration. The single-node Compose rehearsal is not a high-availability deployment. A future cluster rollout requires separate validation of DNS, storage classes, secret ownership, shutdown behavior, readiness and recovery. No Kubernetes resources were deployed.
