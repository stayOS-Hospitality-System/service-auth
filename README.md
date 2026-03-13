# StayOS Auth Service

Transition-state standalone-repo candidate for the future `service-auth` repository.

## Purpose

The auth service currently owns:

- token issuance via `POST /api/v1/auth/token`
- token verification via `POST /api/v1/auth/verify`
- current-user lookup via `GET /api/v1/auth/me`
- operational health endpoints under `/health`

## Current State

- implementation exists in `src/`
- migrations exist in `migrations/`
- test folders exist, but the required test pyramid is still incomplete
- contracts are not yet fully sliced out of the platform OpenAPI source
- the service still depends on `@stayos/shared` via `file:../shared`

## Local Commands

- `npm run build`
- `npm run type-check`
- `npm run test:unit`
- `npm run test:integration`
- `npm run test:e2e`

## Transition Constraint

Before this service becomes a fully independent repository, replace the local `file:../shared` dependency with a published/shared package from `platform-shared-libs`.

See `docs/SHARED_LIBRARY_DECOUPLING_PLAN.md` for the exact transition sequence.

## Repo-Shape Scaffolding Added Here

- `contracts/`
- `helm/`
- `docs/adr/`
- `ops/runbooks/`
- `.github/workflows/`
- `Dockerfile`
- `test/` (target layout placeholder while current Jest config still uses `tests/`)