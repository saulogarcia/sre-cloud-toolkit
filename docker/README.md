# Hardened Docker Templates

Minimal, security-focused Dockerfiles designed for production containers (Cloud Run, GKE, or Kamal):

- **Multi-stage builds** to keep compilers, build tools, and dev dependencies out of the final image
- **Non-root runtime users** with least-privilege filesystem permissions
- **Strict `.dockerignore`** to prevent leaking `.env`, `.git`, `master.key`, or local secrets into image layers

## `Dockerfile.node-ts` (TypeScript / Node.js)

- **Lean Debian-based LTS image** (`node:24-slim`) for full `glibc` compatibility with native dependencies
- **Explicit `NODE_ENV=production`** and pruned production `node_modules`
- **Non-root runtime user** (`node`)
- **Zero-dependency `HEALTHCHECK`** using native Node `fetch` (no `curl`/`wget` installed)

## `Dockerfile.ruby` (Ruby on Rails)

Aligned with the official Rails 8+ production Dockerfile template with additional SRE hardening:

- **BuildKit strict checks** (`# check=error=true`) and explicit registry prefix (`docker.io/library/ruby:3.4.2-slim`)
- **3-stage build (`base` → `builder` → `release`)** installing only runtime libraries (`libjemalloc2`, `libpq5`, `libvips`, `libyaml-0-2`) with `--no-install-recommends`
- **Non-root numeric user (`USER 1000:1000`)** compatible with Kubernetes `runAsNonRoot: true`; app code stays root-owned (read-only at runtime) with write access limited to `db`, `log`, `storage`, and `tmp`
- **Production runtime optimizations**: `BUNDLE_DEPLOYMENT=1` (with gem cache cleanup), `bootsnap` precompilation, `RUBY_YJIT_ENABLE=1`, and multi-arch `jemalloc` via `LD_PRELOAD`
- **Orchestrator-managed health checks**: no `HEALTHCHECK` baked in (use Kubernetes/Cloud Run/Kamal HTTP probes against Rails' `/up` endpoint)
