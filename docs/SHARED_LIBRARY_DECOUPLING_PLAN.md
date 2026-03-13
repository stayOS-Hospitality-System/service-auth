# Service-Auth Shared Library Decoupling Plan

## Objective

Replace the current local `@stayos/shared` coupling in `service-auth` with the published package `@stayos-hospitality-system/shared` after repository extraction.

## Current Coupling Snapshot

`services/auth-service` is currently coupled to `services/shared` in four places:

1. `package.json` used `"@stayos/shared": "file:../shared"`
2. `tsconfig.json` mapped `@stayos/shared` to `../shared/src`
3. `jest.config.js` mapped `@stayos/shared` to `../shared/src`
4. `Dockerfile` copies `services/shared` into the build context

## Current Shared API Actually Used by Auth Service

The currently observed auth-service dependency surface is:

- `Logger`
- `Tracer`
- `Result`
- `UseCase`
- `Entity`
- `AggregateRoot`
- `ValueObject`

This is the minimum compatibility surface that must remain stable for the first published version consumed by `service-auth`.

## Target End State

After extraction, `service-auth` should:

- depend on a published version of `@stayos-hospitality-system/shared`
- build without local filesystem references to sibling repositories
- test without Jest path remapping to monorepo-relative source
- use a normal service-local Docker build that does not copy `services/shared`

## Recommended Execution Sequence

### Phase 1 - Extract and Stabilize `platform-shared-libs`

1. split `services/shared` into `platform-shared-libs`
2. confirm the package still builds to `dist/`
3. keep the exported symbols above intact for the first publish
4. choose the package registry for the organization
   - recommended: GitHub Packages under `stayOS-Hospitality-System`
5. publish an initial version of `@stayos-hospitality-system/shared`

Do not broaden the shared API during extraction unless a concrete service requires it.

### Phase 2 - Update `service-auth` After Split

In the extracted `service-auth` repository, make these file-level changes:

1. `package.json`
   - replace `file:../shared` with a published version such as `^1.0.0`
2. `tsconfig.json`
   - remove the `paths` entry for `@stayos/shared`
3. `jest.config.js`
   - remove the `moduleNameMapper` entry for `@stayos/shared`
4. `Dockerfile`
   - remove the `COPY services/shared ...` step
   - switch to a standard service-local install/build flow
5. CI workflow
   - add registry authentication if the package registry is private

### Phase 3 - Validate the Decoupled Service

Run at minimum:

- `npm ci`
- `npm run type-check`
- `npm run lint`
- `npm run test:unit`
- `npm run test:integration`
- `npm run test:e2e`
- `npm run build`

If the package registry requires authentication, validate the same flow in CI before declaring the service independently extractable.

## Suggested First Publish Rules for `@stayos-hospitality-system/shared`

For the first decoupled release, keep the package narrow and predictable:

- preserve current export names
- avoid breaking constructor signatures for `Logger` and `Tracer`
- avoid moving domain base classes during the first publish
- use semver and tag the exact version consumed by `service-auth`

## Risks to Watch

- hidden transitive assumptions on monorepo-relative paths
- CI failures if registry auth is omitted
- future services depending on unpublished shared internals
- overestimating readiness because dependency decoupling is solved before the test pyramid is solved

## Recommended Immediate Follow-Up

After `service-auth` is split, the first focused PR in that new repository should be:

1. switch to `@stayos-hospitality-system/shared`
2. remove local path mappings
3. simplify the Dockerfile
4. rerun build/lint/test validation

That PR should be treated as the point where `service-auth` becomes a true standalone repository candidate rather than only a history-preserved extraction.

For the upstream package-publish readiness work, see `docs/PLATFORM_SHARED_LIBS_PUBLISH_READINESS_PLAN.md` in the transition repository.