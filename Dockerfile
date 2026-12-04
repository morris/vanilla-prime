# Build stage
FROM node:lts-slim AS build

WORKDIR /app

COPY package.json package-lock.json ./

ENV PLAYWRIGHT_SKIP_BROWSER_DOWNLOAD=1

RUN npm ci --omit=optional --no-audit --no-fund --ignore-scripts

COPY public ./public
COPY scripts ./scripts
COPY src ./src
COPY tsconfig.json tsconfig.build.json cbst.json .

RUN npm run build

# Server stage
FROM nginxinc/nginx-unprivileged:stable-alpine-slim

ENV PUBLIC_DIR=/usr/share/nginx/html

COPY nginx.conf /etc/nginx/nginx.conf
COPY --chmod=755 scripts/env.sh /docker-entrypoint.d/env.sh
COPY --from=build --chown=nginx:nginx /app/dist /usr/share/nginx/html
