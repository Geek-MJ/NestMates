# Patched release scan review

Scope: isolated loopback-only rehearsal with synthetic data; not a production approval. The pinned runtime base updates remove the unused npm toolchain. Unused Nginx modules were removed and fixed Nginx, Brotli and supporting packages were pinned.

## api

Severity counts: HIGH: 57, LOW: 82, MEDIUM: 80, UNKNOWN: 9

Owner: maintainer. High and critical findings remain open until patched and rescanned. Remediation review within seven days; no public production rollout.

| Severity | CVE | Package | Installed | Fixed | Scope / next action |
|---|---|---|---|---|---|
| HIGH | CVE-2026-76642 | bsdutils | 1:2.41.5-0+deb13u1 | not supplied | OS runtime; Monitor upstream; remove if unused |
| HIGH | CVE-2026-78408 | bsdutils | 1:2.41.5-0+deb13u1 | not supplied | OS runtime; Monitor upstream; remove if unused |
| HIGH | CVE-2026-78409 | bsdutils | 1:2.41.5-0+deb13u1 | not supplied | OS runtime; Monitor upstream; remove if unused |
| HIGH | CVE-2026-78410 | bsdutils | 1:2.41.5-0+deb13u1 | not supplied | OS runtime; Monitor upstream; remove if unused |
| HIGH | CVE-2026-54369 | libacl1 | 2.3.2-2+b1 | not supplied | OS runtime; Monitor upstream; remove if unused |
| HIGH | CVE-2026-76642 | libblkid1 | 2.41.5-0+deb13u1 | not supplied | OS runtime; Monitor upstream; remove if unused |
| HIGH | CVE-2026-78408 | libblkid1 | 2.41.5-0+deb13u1 | not supplied | OS runtime; Monitor upstream; remove if unused |
| HIGH | CVE-2026-78409 | libblkid1 | 2.41.5-0+deb13u1 | not supplied | OS runtime; Monitor upstream; remove if unused |
| HIGH | CVE-2026-78410 | libblkid1 | 2.41.5-0+deb13u1 | not supplied | OS runtime; Monitor upstream; remove if unused |
| HIGH | CVE-2026-76642 | liblastlog2-2 | 2.41.5-0+deb13u1 | not supplied | OS runtime; Monitor upstream; remove if unused |
| HIGH | CVE-2026-78408 | liblastlog2-2 | 2.41.5-0+deb13u1 | not supplied | OS runtime; Monitor upstream; remove if unused |
| HIGH | CVE-2026-78409 | liblastlog2-2 | 2.41.5-0+deb13u1 | not supplied | OS runtime; Monitor upstream; remove if unused |
| HIGH | CVE-2026-78410 | liblastlog2-2 | 2.41.5-0+deb13u1 | not supplied | OS runtime; Monitor upstream; remove if unused |
| HIGH | CVE-2026-76642 | libmount1 | 2.41.5-0+deb13u1 | not supplied | OS runtime; Monitor upstream; remove if unused |
| HIGH | CVE-2026-78408 | libmount1 | 2.41.5-0+deb13u1 | not supplied | OS runtime; Monitor upstream; remove if unused |
| HIGH | CVE-2026-78409 | libmount1 | 2.41.5-0+deb13u1 | not supplied | OS runtime; Monitor upstream; remove if unused |
| HIGH | CVE-2026-78410 | libmount1 | 2.41.5-0+deb13u1 | not supplied | OS runtime; Monitor upstream; remove if unused |
| HIGH | CVE-2026-76642 | libsmartcols1 | 2.41.5-0+deb13u1 | not supplied | OS runtime; Monitor upstream; remove if unused |
| HIGH | CVE-2026-78408 | libsmartcols1 | 2.41.5-0+deb13u1 | not supplied | OS runtime; Monitor upstream; remove if unused |
| HIGH | CVE-2026-78409 | libsmartcols1 | 2.41.5-0+deb13u1 | not supplied | OS runtime; Monitor upstream; remove if unused |
| HIGH | CVE-2026-78410 | libsmartcols1 | 2.41.5-0+deb13u1 | not supplied | OS runtime; Monitor upstream; remove if unused |
| HIGH | CVE-2026-119373 | libsqlite3-0 | 3.46.1-7+deb13u2 | not supplied | OS runtime; Monitor upstream; remove if unused |
| HIGH | CVE-2026-119374 | libsqlite3-0 | 3.46.1-7+deb13u2 | not supplied | OS runtime; Monitor upstream; remove if unused |
| HIGH | CVE-2026-119379 | libsqlite3-0 | 3.46.1-7+deb13u2 | not supplied | OS runtime; Monitor upstream; remove if unused |
| HIGH | CVE-2026-107494 | libssl3t64 | 3.5.9-1~deb13u1 | not supplied | OS runtime; Monitor upstream; remove if unused |
| HIGH | CVE-2026-124709 | libssl3t64 | 3.5.9-1~deb13u1 | not supplied | OS runtime; Monitor upstream; remove if unused |
| HIGH | CVE-2026-16742 | libsystemd0 | 257.13-1~deb13u1 | not supplied | OS runtime; Monitor upstream; remove if unused |
| HIGH | CVE-2025-69720 | libtinfo6 | 6.5+20250216-2 | not supplied | OS runtime; Monitor upstream; remove if unused |
| HIGH | CVE-2026-16742 | libudev1 | 257.13-1~deb13u1 | not supplied | OS runtime; Monitor upstream; remove if unused |
| HIGH | CVE-2026-76642 | libuuid1 | 2.41.5-0+deb13u1 | not supplied | OS runtime; Monitor upstream; remove if unused |
| HIGH | CVE-2026-78408 | libuuid1 | 2.41.5-0+deb13u1 | not supplied | OS runtime; Monitor upstream; remove if unused |
| HIGH | CVE-2026-78409 | libuuid1 | 2.41.5-0+deb13u1 | not supplied | OS runtime; Monitor upstream; remove if unused |
| HIGH | CVE-2026-78410 | libuuid1 | 2.41.5-0+deb13u1 | not supplied | OS runtime; Monitor upstream; remove if unused |
| HIGH | CVE-2026-124851 | libzstd1 | 1.5.7+dfsg-1 | 1.5.7+dfsg-1+deb13u1 | OS runtime; Update to fixed version, rebuild and retest |
| HIGH | CVE-2026-76642 | login | 1:4.16.0-2+really2.41.5-0+deb13u1 | not supplied | OS runtime; Monitor upstream; remove if unused |
| HIGH | CVE-2026-78408 | login | 1:4.16.0-2+really2.41.5-0+deb13u1 | not supplied | OS runtime; Monitor upstream; remove if unused |
| HIGH | CVE-2026-78409 | login | 1:4.16.0-2+really2.41.5-0+deb13u1 | not supplied | OS runtime; Monitor upstream; remove if unused |
| HIGH | CVE-2026-78410 | login | 1:4.16.0-2+really2.41.5-0+deb13u1 | not supplied | OS runtime; Monitor upstream; remove if unused |
| HIGH | CVE-2026-76642 | mount | 2.41.5-0+deb13u1 | not supplied | OS runtime; Monitor upstream; remove if unused |
| HIGH | CVE-2026-78408 | mount | 2.41.5-0+deb13u1 | not supplied | OS runtime; Monitor upstream; remove if unused |
| HIGH | CVE-2026-78409 | mount | 2.41.5-0+deb13u1 | not supplied | OS runtime; Monitor upstream; remove if unused |
| HIGH | CVE-2026-78410 | mount | 2.41.5-0+deb13u1 | not supplied | OS runtime; Monitor upstream; remove if unused |
| HIGH | CVE-2025-69720 | ncurses-base | 6.5+20250216-2 | not supplied | OS runtime; Monitor upstream; remove if unused |
| HIGH | CVE-2025-69720 | ncurses-bin | 6.5+20250216-2 | not supplied | OS runtime; Monitor upstream; remove if unused |
| HIGH | CVE-2026-107494 | openssl-provider-legacy | 3.5.9-1~deb13u1 | not supplied | OS runtime; Monitor upstream; remove if unused |
| HIGH | CVE-2026-124709 | openssl-provider-legacy | 3.5.9-1~deb13u1 | not supplied | OS runtime; Monitor upstream; remove if unused |
| HIGH | CVE-2026-9538 | perl-base | 5.40.1-6+deb13u1 | not supplied | OS runtime; Monitor upstream; remove if unused |
| HIGH | CVE-2026-76642 | util-linux | 2.41.5-0+deb13u1 | not supplied | OS runtime; Monitor upstream; remove if unused |
| HIGH | CVE-2026-78408 | util-linux | 2.41.5-0+deb13u1 | not supplied | OS runtime; Monitor upstream; remove if unused |
| HIGH | CVE-2026-78409 | util-linux | 2.41.5-0+deb13u1 | not supplied | OS runtime; Monitor upstream; remove if unused |
| HIGH | CVE-2026-78410 | util-linux | 2.41.5-0+deb13u1 | not supplied | OS runtime; Monitor upstream; remove if unused |
| HIGH | CVE-2026-111181 | body-parser | 2.3.0 | 2.4.0, 1.20.9 | application/runtime dependency; Update to fixed version, rebuild and retest |
| HIGH | CVE-2026-137200 | engine.io | 6.6.11 | 6.6.12 | application/runtime dependency; Update to fixed version, rebuild and retest |
| HIGH | CVE-2026-125117 | mongoose | 9.10.4 | 6.13.12, 7.8.13, 8.24.7, 9.11.4 | application/runtime dependency; Update to fixed version, rebuild and retest |
| HIGH | CVE-2026-125119 | mongoose | 9.10.4 | 6.13.12, 7.8.13, 8.24.7, 9.11.4 | application/runtime dependency; Update to fixed version, rebuild and retest |
| HIGH | CVE-2026-113872 | multer | 2.4.0 | 2.5.0 | application/runtime dependency; Update to fixed version, rebuild and retest |
| HIGH | CVE-2026-140009 | ws | 8.21.3 | 5.2.8, 6.2.7, 7.5.14, 8.23.0 | application/runtime dependency; Update to fixed version, rebuild and retest |

## proxy

Severity counts: HIGH: 6, LOW: 44, MEDIUM: 2

Owner: maintainer. High and critical findings remain open until patched and rescanned. Remediation review within seven days; no public production rollout.

| Severity | CVE | Package | Installed | Fixed | Scope / next action |
|---|---|---|---|---|---|
| HIGH | CVE-2026-140044 | busybox | 1.37.0-r31 | 1.37.0-r32 | OS runtime; Update to fixed version, rebuild and retest |
| HIGH | CVE-2026-140044 | busybox-binsh | 1.37.0-r31 | 1.37.0-r32 | OS runtime; Update to fixed version, rebuild and retest |
| HIGH | CVE-2026-92392 | curl | 8.22.0-r0 | 8.23.0-r0 | OS runtime; Update to fixed version, rebuild and retest |
| HIGH | CVE-2026-92392 | libcurl | 8.22.0-r0 | 8.23.0-r0 | OS runtime; Update to fixed version, rebuild and retest |
| HIGH | CVE-2026-107891 | musl-utils | 1.2.6-r2 | 1.2.6-r3 | OS runtime; Update to fixed version, rebuild and retest |
| HIGH | CVE-2026-140044 | ssl_client | 1.37.0-r31 | 1.37.0-r32 | OS runtime; Update to fixed version, rebuild and retest |
