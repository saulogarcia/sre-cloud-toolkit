# syntax=docker/dockerfile:1
# check=error=true

# Multi-stage hardened Dockerfile for Ruby on Rails (aligned with Rails 8+ official template)
# Pin base image with a SHA256 digest in CI/CD for reproducible builds, e.g.:
# FROM docker.io/library/ruby:3.4.2-slim@sha256:<digest> AS base

# Make sure RUBY_VERSION matches .ruby-version and Gemfile
ARG RUBY_VERSION=3.4.2
FROM docker.io/library/ruby:${RUBY_VERSION}-slim AS base

WORKDIR /rails

# Set production environment
ENV RAILS_ENV="production" \
    RAILS_LOG_TO_STDOUT="1" \
    RAILS_SERVE_STATIC_FILES="true" \
    BUNDLE_DEPLOYMENT="1" \
    BUNDLE_PATH="/usr/local/bundle" \
    BUNDLE_WITHOUT="development:test" \
    RUBY_YJIT_ENABLE="1" \
    LD_PRELOAD="/usr/local/lib/libjemalloc.so"

# Install runtime-only base packages (no compilers, headers, or curl)
RUN apt-get update -qq && \
    apt-get install --no-install-recommends -y \
      ca-certificates \
      libjemalloc2 \
      libpq5 \
      libvips \
      libyaml-0-2 && \
    ln -s /usr/lib/$(uname -m)-linux-gnu/libjemalloc.so.2 /usr/local/lib/libjemalloc.so && \
    rm -rf /var/lib/apt/lists/* /var/cache/apt/archives

# --- Stage 1: Build ---
FROM base AS builder

ARG BUNDLER_VERSION=2.6.3

# Install build-time packages needed to compile native gems
RUN apt-get update -qq && \
    apt-get install --no-install-recommends -y \
      build-essential \
      git \
      libpq-dev \
      libyaml-dev \
      pkg-config && \
    rm -rf /var/lib/apt/lists/* /var/cache/apt/archives

RUN gem install bundler -v "${BUNDLER_VERSION}" --no-document

# Install application gems and clean up caches
COPY Gemfile Gemfile.lock ./
RUN bundle install && \
    rm -rf ~/.bundle/ "${BUNDLE_PATH}"/ruby/*/cache "${BUNDLE_PATH}"/ruby/*/bundler/gems/*/.git && \
    bundle exec bootsnap precompile --gemfile

# Copy application code (ensure .dockerignore excludes .git, .env*, master.key, tmp, log)
COPY . .

# Precompile bootsnap code for faster boot times
RUN bundle exec bootsnap precompile app/ lib/

# --- Stage 2: Production Runtime ---
FROM base AS release

# Copy built gems and application from builder (app code stays root-owned / read-only for runtime user)
COPY --from=builder "${BUNDLE_PATH}" "${BUNDLE_PATH}"
COPY --from=builder /rails /rails

# Run as a non-root user with numeric UID:GID (compatible with Kubernetes runAsNonRoot)
# Grant write permissions only to runtime directories
RUN groupadd --system --gid 1000 rails && \
    useradd --system --uid 1000 --gid 1000 --create-home --shell /bin/bash rails && \
    mkdir -p db log storage tmp && \
    chown -R rails:rails db log storage tmp

USER 1000:1000

EXPOSE 3000

# For Rails 8 apps using Thruster, you can switch to: CMD ["./bin/thrust", "./bin/rails", "server"]
CMD ["./bin/rails", "server", "-b", "0.0.0.0"]
