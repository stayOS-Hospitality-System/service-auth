# Auth Service Contracts

This directory is the placeholder for service-local contract assets after extraction to `service-auth`.

## Current implemented HTTP surface

- `POST /api/v1/auth/token`
- `POST /api/v1/auth/verify`
- `GET /api/v1/auth/me`

## Operational endpoints

- `GET /health`
- `GET /health/ready`
- `GET /health/live`

## Current source of truth

Until the contract split is completed, the broader platform contract source remains under the monorepo `api/` directory and will ultimately live in `platform-contracts`.

Do not treat this folder as a fully extracted OpenAPI slice yet.