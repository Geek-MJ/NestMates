# Scan comparison

Actual Trivy reports for the two published images are retained under TD06.

| Release | API critical | API high | Proxy critical | Proxy high |
|---|---:|---:|---:|---:|
| Initial published baseline | 2 | 65 | 1 | 70 |
| Refreshed base candidate | 0 | 57 | 5 | 28 |
| Patched final candidate | 0 | 57 | 0 | 6 |

The Node runtime moved to a pinned Debian trixie base and no longer contains the unused npm toolchain. The intermediate Nginx stable base introduced new critical findings; the final build removed unused modules and pinned the patched Nginx/Brotli and supporting packages. The final scan has zero critical findings across the two built images. Sixty-three high-severity findings remain open, with per-finding review in [the final release report](../TD06/final/REVIEW.md). This is not a production security approval; MongoDB was not included in these two scans.
