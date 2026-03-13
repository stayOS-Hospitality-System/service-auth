# Auth Service Runbooks

## Runtime dependencies

- PostgreSQL
- JWT secrets

## Expected environment variables

- `PORT`
- `DB_HOST`
- `DB_PORT`
- `DB_NAME`
- `DB_USER`
- `DB_PASSWORD`
- `JWT_SECRET`
- `JWT_REFRESH_SECRET`

## Health checks

- `GET /health`
- `GET /health/ready`
- `GET /health/live`

## Basic verification commands

- `npm run type-check`
- `npm run build`
- `npm run test:unit`
- `npm run test:integration`
- `npm run test:e2e`

## Transition note

This service should consume `@stayos-hospitality-system/shared` from GitHub Packages rather than a monorepo-local file dependency.