# Multi-stage Rust build: compile in the builder, run in a minimal Debian image.
# IMPORTANT: Set APP_BIN to the actual Cargo binary name when building.
ARG RUST_VERSION=1.96
FROM rust:${RUST_VERSION}-bookworm AS builder

WORKDIR /build

RUN apt-get update && apt-get install -y --no-install-recommends \
    pkg-config libssl-dev ca-certificates \
    && rm -rf /var/lib/apt/lists/*

COPY . .
RUN cargo build --release

FROM debian:bookworm-slim

RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates libssl3 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app
ARG APP_BIN
COPY --from=builder /build/target/release/${APP_BIN} /app/app

ENTRYPOINT ["/app/app"]
