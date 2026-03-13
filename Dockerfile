# Transition-state Dockerfile for auth-service.
# Build from repository root until @stayos/shared is published/extracted:
# docker build -f services/auth-service/Dockerfile .

FROM node:20-alpine AS build

RUN apk update && apk upgrade && apk add --no-cache dumb-init

WORKDIR /workspace/services/auth-service

COPY services/shared /workspace/services/shared
COPY services/auth-service/package*.json ./
COPY services/auth-service/tsconfig.json ./

RUN npm ci

COPY services/auth-service/src ./src
COPY services/auth-service/migrations ./migrations

RUN npm run build && npm prune --omit=dev

FROM node:20-alpine AS production

RUN apk update && apk upgrade && apk add --no-cache dumb-init && rm -rf /var/cache/apk/*
RUN addgroup -g 1001 -S nodejs && adduser -S nodejs -u 1001 -G nodejs

WORKDIR /app

COPY --from=build /workspace/services/auth-service/node_modules ./node_modules
COPY --from=build /workspace/services/auth-service/dist ./dist
COPY --from=build /workspace/services/auth-service/package*.json ./
COPY --from=build /workspace/services/auth-service/migrations ./migrations

USER nodejs

EXPOSE 3001

HEALTHCHECK --interval=30s --timeout=10s --start-period=40s --retries=3 \
  CMD node -e "require('http').get('http://localhost:3001/health', (r) => {process.exit(r.statusCode === 200 ? 0 : 1)})"

ENTRYPOINT ["dumb-init", "--"]
CMD ["node", "dist/index.js"]