# ADR-0001: Auth Service Repository Boundary

## Status

Accepted for transition planning.

## Context

StayOS is moving toward a hybrid repository strategy. `services/auth-service` is one of the first strong candidates for extraction because it already has a bounded application structure, migrations, HTTP routes, and service-local tests scaffolding.

## Decision

The future `service-auth` repository will own:

- authentication token issuance and verification
- current-user identity lookup for authenticated requests
- service-local CI, Docker, ops, and deployment scaffolding

It will not own broader platform contracts, infrastructure, or shared libraries.

## Consequences

- `@stayos/shared` must move to a published/shared package workflow
- the service contract must be sliced from the platform OpenAPI source
- the test pyramid for this service still needs real unit, integration, contract, and E2E coverage