# Standalone-oriented Dockerfile for auth-service.
# Build from services/auth-service or the extracted service-auth repository:
# docker build -f Dockerfile .

FROM node:20-alpine AS build

RUN apk update && apk upgrade && apk add --no-cache dumb-init

ARG NODE_AUTH_TOKEN

WORKDIR /workspace

COPY package*.json ./
COPY .npmrc ./
COPY tsconfig.json ./

RUN if [ -n "$NODE_AUTH_TOKEN" ]; then \
      printf "//npm.pkg.github.com/:_authToken=%s\n" "$NODE_AUTH_TOKEN" >> .npmrc; \
    fi \
    && npm ci

COPY src ./src
COPY migrations ./migrations

RUN npm run build && npm prune --omit=dev

FROM node:20-alpine AS production

RUN apk update && apk upgrade && apk add --no-cache dumb-init && rm -rf /var/cache/apk/*
RUN addgroup -g 1001 -S nodejs && adduser -S nodejs -u 1001 -G nodejs

WORKDIR /app

COPY --from=build /workspace/node_modules ./node_modules
COPY --from=build /workspace/dist ./dist
COPY --from=build /workspace/package*.json ./
COPY --from=build /workspace/migrations ./migrations

USER nodejs

EXPOSE 3001

HEALTHCHECK --interval=30s --timeout=10s --start-period=40s --retries=3 \
  CMD node -e "require('http').get('http://localhost:3001/health', (r) => {process.exit(r.statusCode === 200 ? 0 : 1)})"

ENTRYPOINT ["dumb-init", "--"]
CMD ["node", "dist/index.js"]