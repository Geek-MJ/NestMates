# Refreshed release scan review

Scope: isolated loopback-only rehearsal with synthetic data; not a production approval. Updated Node Debian base, removed unused npm toolchain, updated pinned Nginx stable base.

## api

Severity counts: HIGH: 57, LOW: 82, MEDIUM: 80, UNKNOWN: 9

High and critical findings remain unresolved. Patch affected components, rebuild and rescan; unavailable fixes require upstream monitoring. No production exposure is authorized.
- HIGH | CVE-2026-76642 | bsdutils 1:2.41.5-0+deb13u1 | fixed: not supplied | target: /input/api.tar (debian 13.8)
- HIGH | CVE-2026-78408 | bsdutils 1:2.41.5-0+deb13u1 | fixed: not supplied | target: /input/api.tar (debian 13.8)
- HIGH | CVE-2026-78409 | bsdutils 1:2.41.5-0+deb13u1 | fixed: not supplied | target: /input/api.tar (debian 13.8)
- HIGH | CVE-2026-78410 | bsdutils 1:2.41.5-0+deb13u1 | fixed: not supplied | target: /input/api.tar (debian 13.8)
- HIGH | CVE-2026-54369 | libacl1 2.3.2-2+b1 | fixed: not supplied | target: /input/api.tar (debian 13.8)
- HIGH | CVE-2026-76642 | libblkid1 2.41.5-0+deb13u1 | fixed: not supplied | target: /input/api.tar (debian 13.8)
- HIGH | CVE-2026-78408 | libblkid1 2.41.5-0+deb13u1 | fixed: not supplied | target: /input/api.tar (debian 13.8)
- HIGH | CVE-2026-78409 | libblkid1 2.41.5-0+deb13u1 | fixed: not supplied | target: /input/api.tar (debian 13.8)
- HIGH | CVE-2026-78410 | libblkid1 2.41.5-0+deb13u1 | fixed: not supplied | target: /input/api.tar (debian 13.8)
- HIGH | CVE-2026-76642 | liblastlog2-2 2.41.5-0+deb13u1 | fixed: not supplied | target: /input/api.tar (debian 13.8)
- HIGH | CVE-2026-78408 | liblastlog2-2 2.41.5-0+deb13u1 | fixed: not supplied | target: /input/api.tar (debian 13.8)
- HIGH | CVE-2026-78409 | liblastlog2-2 2.41.5-0+deb13u1 | fixed: not supplied | target: /input/api.tar (debian 13.8)
- HIGH | CVE-2026-78410 | liblastlog2-2 2.41.5-0+deb13u1 | fixed: not supplied | target: /input/api.tar (debian 13.8)
- HIGH | CVE-2026-76642 | libmount1 2.41.5-0+deb13u1 | fixed: not supplied | target: /input/api.tar (debian 13.8)
- HIGH | CVE-2026-78408 | libmount1 2.41.5-0+deb13u1 | fixed: not supplied | target: /input/api.tar (debian 13.8)
- HIGH | CVE-2026-78409 | libmount1 2.41.5-0+deb13u1 | fixed: not supplied | target: /input/api.tar (debian 13.8)
- HIGH | CVE-2026-78410 | libmount1 2.41.5-0+deb13u1 | fixed: not supplied | target: /input/api.tar (debian 13.8)
- HIGH | CVE-2026-76642 | libsmartcols1 2.41.5-0+deb13u1 | fixed: not supplied | target: /input/api.tar (debian 13.8)
- HIGH | CVE-2026-78408 | libsmartcols1 2.41.5-0+deb13u1 | fixed: not supplied | target: /input/api.tar (debian 13.8)
- HIGH | CVE-2026-78409 | libsmartcols1 2.41.5-0+deb13u1 | fixed: not supplied | target: /input/api.tar (debian 13.8)
- HIGH | CVE-2026-78410 | libsmartcols1 2.41.5-0+deb13u1 | fixed: not supplied | target: /input/api.tar (debian 13.8)
- HIGH | CVE-2026-119373 | libsqlite3-0 3.46.1-7+deb13u2 | fixed: not supplied | target: /input/api.tar (debian 13.8)
- HIGH | CVE-2026-119374 | libsqlite3-0 3.46.1-7+deb13u2 | fixed: not supplied | target: /input/api.tar (debian 13.8)
- HIGH | CVE-2026-119379 | libsqlite3-0 3.46.1-7+deb13u2 | fixed: not supplied | target: /input/api.tar (debian 13.8)
- HIGH | CVE-2026-107494 | libssl3t64 3.5.9-1~deb13u1 | fixed: not supplied | target: /input/api.tar (debian 13.8)
- HIGH | CVE-2026-124709 | libssl3t64 3.5.9-1~deb13u1 | fixed: not supplied | target: /input/api.tar (debian 13.8)
- HIGH | CVE-2026-16742 | libsystemd0 257.13-1~deb13u1 | fixed: not supplied | target: /input/api.tar (debian 13.8)
- HIGH | CVE-2025-69720 | libtinfo6 6.5+20250216-2 | fixed: not supplied | target: /input/api.tar (debian 13.8)
- HIGH | CVE-2026-16742 | libudev1 257.13-1~deb13u1 | fixed: not supplied | target: /input/api.tar (debian 13.8)
- HIGH | CVE-2026-76642 | libuuid1 2.41.5-0+deb13u1 | fixed: not supplied | target: /input/api.tar (debian 13.8)
- HIGH | CVE-2026-78408 | libuuid1 2.41.5-0+deb13u1 | fixed: not supplied | target: /input/api.tar (debian 13.8)
- HIGH | CVE-2026-78409 | libuuid1 2.41.5-0+deb13u1 | fixed: not supplied | target: /input/api.tar (debian 13.8)
- HIGH | CVE-2026-78410 | libuuid1 2.41.5-0+deb13u1 | fixed: not supplied | target: /input/api.tar (debian 13.8)
- HIGH | CVE-2026-124851 | libzstd1 1.5.7+dfsg-1 | fixed: 1.5.7+dfsg-1+deb13u1 | target: /input/api.tar (debian 13.8)
- HIGH | CVE-2026-76642 | login 1:4.16.0-2+really2.41.5-0+deb13u1 | fixed: not supplied | target: /input/api.tar (debian 13.8)
- HIGH | CVE-2026-78408 | login 1:4.16.0-2+really2.41.5-0+deb13u1 | fixed: not supplied | target: /input/api.tar (debian 13.8)
- HIGH | CVE-2026-78409 | login 1:4.16.0-2+really2.41.5-0+deb13u1 | fixed: not supplied | target: /input/api.tar (debian 13.8)
- HIGH | CVE-2026-78410 | login 1:4.16.0-2+really2.41.5-0+deb13u1 | fixed: not supplied | target: /input/api.tar (debian 13.8)
- HIGH | CVE-2026-76642 | mount 2.41.5-0+deb13u1 | fixed: not supplied | target: /input/api.tar (debian 13.8)
- HIGH | CVE-2026-78408 | mount 2.41.5-0+deb13u1 | fixed: not supplied | target: /input/api.tar (debian 13.8)
- HIGH | CVE-2026-78409 | mount 2.41.5-0+deb13u1 | fixed: not supplied | target: /input/api.tar (debian 13.8)
- HIGH | CVE-2026-78410 | mount 2.41.5-0+deb13u1 | fixed: not supplied | target: /input/api.tar (debian 13.8)
- HIGH | CVE-2025-69720 | ncurses-base 6.5+20250216-2 | fixed: not supplied | target: /input/api.tar (debian 13.8)
- HIGH | CVE-2025-69720 | ncurses-bin 6.5+20250216-2 | fixed: not supplied | target: /input/api.tar (debian 13.8)
- HIGH | CVE-2026-107494 | openssl-provider-legacy 3.5.9-1~deb13u1 | fixed: not supplied | target: /input/api.tar (debian 13.8)
- HIGH | CVE-2026-124709 | openssl-provider-legacy 3.5.9-1~deb13u1 | fixed: not supplied | target: /input/api.tar (debian 13.8)
- HIGH | CVE-2026-9538 | perl-base 5.40.1-6+deb13u1 | fixed: not supplied | target: /input/api.tar (debian 13.8)
- HIGH | CVE-2026-76642 | util-linux 2.41.5-0+deb13u1 | fixed: not supplied | target: /input/api.tar (debian 13.8)
- HIGH | CVE-2026-78408 | util-linux 2.41.5-0+deb13u1 | fixed: not supplied | target: /input/api.tar (debian 13.8)
- HIGH | CVE-2026-78409 | util-linux 2.41.5-0+deb13u1 | fixed: not supplied | target: /input/api.tar (debian 13.8)
- HIGH | CVE-2026-78410 | util-linux 2.41.5-0+deb13u1 | fixed: not supplied | target: /input/api.tar (debian 13.8)
- HIGH | CVE-2026-111181 | body-parser 2.3.0 | fixed: 2.4.0, 1.20.9 | target: Node.js
- HIGH | CVE-2026-137200 | engine.io 6.6.11 | fixed: 6.6.12 | target: Node.js
- HIGH | CVE-2026-125117 | mongoose 9.10.4 | fixed: 6.13.12, 7.8.13, 8.24.7, 9.11.4 | target: Node.js
- HIGH | CVE-2026-125119 | mongoose 9.10.4 | fixed: 6.13.12, 7.8.13, 8.24.7, 9.11.4 | target: Node.js
- HIGH | CVE-2026-113872 | multer 2.4.0 | fixed: 2.5.0 | target: Node.js
- HIGH | CVE-2026-140009 | ws 8.21.3 | fixed: 5.2.8, 6.2.7, 7.5.14, 8.23.0 | target: Node.js

## proxy

Severity counts: CRITICAL: 5, HIGH: 28, LOW: 57, MEDIUM: 24

High and critical findings remain unresolved. Patch affected components, rebuild and rescan; unavailable fixes require upstream monitoring. No production exposure is authorized.
- CRITICAL | CVE-2026-111497 | brotli-libs 1.2.0-r1 | fixed: 1.2.1-r0 | target: /input/proxy.tar (alpine 3.24.2)
- HIGH | CVE-2026-140044 | busybox 1.37.0-r31 | fixed: 1.37.0-r32 | target: /input/proxy.tar (alpine 3.24.2)
- HIGH | CVE-2026-140044 | busybox-binsh 1.37.0-r31 | fixed: 1.37.0-r32 | target: /input/proxy.tar (alpine 3.24.2)
- HIGH | CVE-2026-92392 | curl 8.22.0-r0 | fixed: 8.23.0-r0 | target: /input/proxy.tar (alpine 3.24.2)
- HIGH | CVE-2026-107494 | libcrypto3 3.5.9-r0 | fixed: 3.5.10-r0 | target: /input/proxy.tar (alpine 3.24.2)
- HIGH | CVE-2026-124709 | libcrypto3 3.5.9-r0 | fixed: 3.5.9-r2 | target: /input/proxy.tar (alpine 3.24.2)
- HIGH | CVE-2026-92392 | libcurl 8.22.0-r0 | fixed: 8.23.0-r0 | target: /input/proxy.tar (alpine 3.24.2)
- HIGH | CVE-2026-113351 | libexpat 2.9.0-r0 | fixed: 2.10.0-r0 | target: /input/proxy.tar (alpine 3.24.2)
- HIGH | CVE-2026-115506 | libexpat 2.9.0-r0 | fixed: 2.10.0-r0 | target: /input/proxy.tar (alpine 3.24.2)
- HIGH | CVE-2026-117610 | libexpat 2.9.0-r0 | fixed: 2.10.0-r0 | target: /input/proxy.tar (alpine 3.24.2)
- HIGH | CVE-2026-118370 | libexpat 2.9.0-r0 | fixed: 2.10.0-r0 | target: /input/proxy.tar (alpine 3.24.2)
- HIGH | CVE-2026-107494 | libssl3 3.5.9-r0 | fixed: 3.5.10-r0 | target: /input/proxy.tar (alpine 3.24.2)
- HIGH | CVE-2026-124709 | libssl3 3.5.9-r0 | fixed: 3.5.9-r2 | target: /input/proxy.tar (alpine 3.24.2)
- HIGH | CVE-2026-11979 | libxml2 2.13.9-r2 | fixed: 2.13.9-r5 | target: /input/proxy.tar (alpine 3.24.2)
- HIGH | CVE-2026-86138 | libxml2 2.13.9-r2 | fixed: 2.13.9-r4 | target: /input/proxy.tar (alpine 3.24.2)
- HIGH | CVE-2026-86139 | libxml2 2.13.9-r2 | fixed: 2.13.9-r4 | target: /input/proxy.tar (alpine 3.24.2)
- HIGH | CVE-2026-86140 | libxml2 2.13.9-r2 | fixed: 2.13.9-r4 | target: /input/proxy.tar (alpine 3.24.2)
- HIGH | CVE-2026-86142 | libxml2 2.13.9-r2 | fixed: 2.13.9-r4 | target: /input/proxy.tar (alpine 3.24.2)
- HIGH | CVE-2026-86143 | libxml2 2.13.9-r2 | fixed: 2.13.9-r4 | target: /input/proxy.tar (alpine 3.24.2)
- HIGH | CVE-2026-86144 | libxml2 2.13.9-r2 | fixed: 2.13.9-r3 | target: /input/proxy.tar (alpine 3.24.2)
- HIGH | CVE-2026-125350 | libxslt 1.1.43-r3 | fixed: 1.1.43-r4 | target: /input/proxy.tar (alpine 3.24.2)
- HIGH | CVE-2026-87636 | libxslt 1.1.43-r3 | fixed: 1.1.43-r4 | target: /input/proxy.tar (alpine 3.24.2)
- HIGH | CVE-2026-9947 | libxslt 1.1.43-r3 | fixed: 1.1.43-r4 | target: /input/proxy.tar (alpine 3.24.2)
- HIGH | CVE-2026-107891 | musl 1.2.6-r2 | fixed: 1.2.6-r3 | target: /input/proxy.tar (alpine 3.24.2)
- HIGH | CVE-2026-107891 | musl-utils 1.2.6-r2 | fixed: 1.2.6-r3 | target: /input/proxy.tar (alpine 3.24.2)
- CRITICAL | CVE-2026-113425 | nginx 1.30.6-r1 | fixed: 1.30.7-r0 | target: /input/proxy.tar (alpine 3.24.2)
- CRITICAL | CVE-2026-121810 | nginx 1.30.6-r1 | fixed: 1.30.7-r0 | target: /input/proxy.tar (alpine 3.24.2)
- CRITICAL | CVE-2026-123007 | nginx 1.30.6-r1 | fixed: 1.30.7-r0 | target: /input/proxy.tar (alpine 3.24.2)
- CRITICAL | CVE-2026-123633 | nginx 1.30.6-r1 | fixed: 1.30.7-r0 | target: /input/proxy.tar (alpine 3.24.2)
- HIGH | CVE-2026-118899 | nginx 1.30.6-r1 | fixed: 1.30.7-r0 | target: /input/proxy.tar (alpine 3.24.2)
- HIGH | CVE-2026-123634 | nginx 1.30.6-r1 | fixed: 1.30.7-r0 | target: /input/proxy.tar (alpine 3.24.2)
- HIGH | CVE-2026-140044 | ssl_client 1.37.0-r31 | fixed: 1.37.0-r32 | target: /input/proxy.tar (alpine 3.24.2)
- HIGH | CVE-2026-85091 | zlib 1.3.2-r0 | fixed: 1.3.2-r1 | target: /input/proxy.tar (alpine 3.24.2)
