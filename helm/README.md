# Auth Service Helm Placeholder

This directory reserves the future Helm chart location for `service-auth`.

Minimum chart expectations:

- Deployment
- Service
- Secret/ConfigMap references
- readiness probe: `/health/ready`
- liveness probe: `/health/live`
- container port: `3001`

No production chart is claimed here yet; this is scaffolding for repository extraction.