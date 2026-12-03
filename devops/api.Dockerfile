FROM node:22-trixie-slim@sha256:f0960f8dc047f358e3fb428f36ccba21732194fa5f0cac849f401e63e62fb9e6 AS dependencies
WORKDIR /app
COPY server/package*.json ./
RUN npm ci --omit=dev --no-audit --no-fund
FROM node:22-trixie-slim@sha256:f0960f8dc047f358e3fb428f36ccba21732194fa5f0cac849f401e63e62fb9e6
ARG GIT_SHA
ARG VERSION=0.1.0
LABEL org.opencontainers.image.source="https://github.com/Geek-MJ/NestMates" org.opencontainers.image.revision=$GIT_SHA org.opencontainers.image.version=$VERSION
ENV NODE_ENV=production RELEASE_GIT_SHA=$GIT_SHA RELEASE_VERSION=$VERSION
WORKDIR /app
# The production service does not need the bundled npm toolchain.
RUN rm -rf /usr/local/lib/node_modules /usr/local/bin/npm /usr/local/bin/npx /usr/local/bin/corepack
COPY --from=dependencies --chown=1000:1000 /app/node_modules ./node_modules
COPY --chown=1000:1000 server/package.json ./
COPY --chown=1000:1000 server/src ./src
COPY devops/build/adapt-runtime.mjs /tmp/adapt-runtime.mjs
RUN node /tmp/adapt-runtime.mjs && rm /tmp/adapt-runtime.mjs
USER 1000:1000
EXPOSE 3000
STOPSIGNAL SIGTERM
CMD ["node","src/server.js"]
