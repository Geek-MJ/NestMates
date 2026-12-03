FROM node:22-bookworm-slim@sha256:be979e5523c76fa4d5ca4ebd3099078f220aa47ec39c48ad5b5df9314debd6eb AS build
WORKDIR /app
COPY frontend/package*.json ./
RUN npm ci --no-audit --no-fund
COPY frontend/ .
RUN VITE_API_URL= npm run build
FROM nginxinc/nginx-unprivileged:stable-alpine@sha256:f5116ed4606f3eb015dd4a8e28cb9b351476dc0ad4bc6e9f93b19cec130cdf03
# Remove modules not used by the static/HTTP/WebSocket proxy and pin patched packages.
USER 0:0
RUN apk del nginx-module-geoip nginx-module-image-filter nginx-module-njs nginx-module-xslt \
    && apk add --no-cache --upgrade nginx=1.30.8-r1 brotli-libs=1.2.1-r0 musl=1.2.6-r3 libcrypto3=3.5.10-r0 libssl3=3.5.10-r0 zlib=1.4-r0
ARG GIT_SHA
LABEL org.opencontainers.image.source="https://github.com/Geek-MJ/NestMates" org.opencontainers.image.revision=$GIT_SHA
COPY --from=build /app/dist /usr/share/nginx/html
COPY devops/nginx.conf /etc/nginx/nginx.conf
USER 101:101
EXPOSE 8080
STOPSIGNAL SIGTERM
