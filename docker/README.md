# Hardened Docker Templates

Minimal, security-focused Docker files designed for production containers (Cloud Run, GKE, or Kamal):

- **Multi-stage builds** to keep build tools and dev dependencies out of the final image
- **Non-root runtime user** (`node`)
- **Explicit `NODE_ENV=production`** and lean Debian-based LTS image (`node:24-slim` for full `glibc` compatibility with native dependencies)
- **Zero-dependency `HEALTHCHECK`** using native Node `fetch` (no `curl`/`wget` installed)
- Strict `.dockerignore` to prevent leaking `.env`, `.git`, or local secrets into image layers
