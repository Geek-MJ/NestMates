FROM node:22-bookworm-slim@sha256:be979e5523c76fa4d5ca4ebd3099078f220aa47ec39c48ad5b5df9314debd6eb AS dependencies
WORKDIR /app
COPY server/package*.json ./
RUN npm ci --omit=dev --no-audit --no-fund
FROM node:22-bookworm-slim@sha256:be979e5523c76fa4d5ca4ebd3099078f220aa47ec39c48ad5b5df9314debd6eb
ARG GIT_SHA
ARG VERSION=0.1.0
LABEL org.opencontainers.image.source="https://github.com/Geek-MJ/NestMates" org.opencontainers.image.revision=$GIT_SHA org.opencontainers.image.version=$VERSION
ENV NODE_ENV=production RELEASE_GIT_SHA=$GIT_SHA RELEASE_VERSION=$VERSION
WORKDIR /app
COPY --from=dependencies --chown=1000:1000 /app/node_modules ./node_modules
COPY --chown=1000:1000 server/package.json ./
COPY --chown=1000:1000 server/src ./src
USER 1000:1000
EXPOSE 3000
STOPSIGNAL SIGTERM
CMD ["node","src/server.js"]
