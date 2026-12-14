# syntax=docker/dockerfile:1.7

ARG NODE_VERSION=26.13.1
ARG PNPM_VERSION=11.15.1

FROM node:${NODE_VERSION}-alpine AS build

ARG PNPM_VERSION

RUN apk upgrade --no-cache

WORKDIR /usr/src/app
COPY . .
RUN npm install --global pnpm@${PNPM_VERSION}
RUN pnpm install --frozen-lockfile
RUN pnpm run test:dependency-compat
RUN pnpm run lint
RUN pnpm run build
RUN pnpm prune --prod --ignore-scripts

FROM alpine:3.24 AS production

ARG NODE_VERSION

# Alpine replaces older package revisions; accept updates within the build's Node major.
RUN apk upgrade --no-cache \
    && apk add --no-cache 'libcrypto3>=3.5.9-r1' 'libssl3>=3.5.9-r1' 'nodejs-current~26.13.1' "zlib>=1.4-r0" \
    && addgroup --system --gid 10001 app \
    && adduser --system --uid 10001 --ingroup app --home /usr/src/app app

WORKDIR /usr/src/app
ENV NODE_ENV=production
COPY --from=build --chown=app:app /usr/src/app/dist ./dist
COPY --from=build --chown=app:app /usr/src/app/node_modules ./node_modules
COPY --from=build --chown=app:app /usr/src/app/package.json ./package.json

EXPOSE 3000
# Public RDS roots for verified PostgreSQL connections.
ADD --checksum=sha256:b1711d12bae51838581281e23b6cb97b1074016873b4dafc80ed14002462dd77 --chmod=0444 \
    https://truststore.pki.rds.amazonaws.com/us-east-1/us-east-1-bundle.pem /etc/ssl/certs/rds-us-east-1.pem

USER app
HEALTHCHECK --interval=30s --timeout=5s --start-period=120s --retries=3 \
  CMD ["node", "-e", "const r=require('node:http').get('http://127.0.0.1:3000/v6/leave/health',r=>{r.resume();process.exit(r.statusCode>=200&&r.statusCode<300?0:1)});r.setTimeout(4000,()=>{r.destroy();process.exit(1)});r.on('error',()=>process.exit(1))"]
CMD ["node", "dist/main.js"]
