# Slim Rust toolchain image for Pterodactyl.
# This image provides rustc + cargo at runtime; it does NOT compile an app
# during the image build, so Cargo.toml is not required in this repository.

FROM --platform=$TARGETPLATFORM debian:bookworm-slim

LABEL org.opencontainers.image.title="Pterodactyl Rust Slim"
LABEL org.opencontainers.image.description="Minimal Debian-based Rust toolchain image for Pterodactyl"
LABEL org.opencontainers.image.source="https://github.com/naquth/rust-slim"

ENV DEBIAN_FRONTEND=noninteractive
ENV RUSTUP_HOME=/opt/rustup
ENV CARGO_HOME=/home/container/.cargo
ENV PATH=/home/container/.cargo/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin
ENV USER=container
ENV HOME=/home/container

# Runtime + compilation dependencies commonly needed by Rust/Cargo projects.
RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        bash \
        build-essential \
        ca-certificates \
        curl \
        git \
        iproute2 \
        libssl-dev \
        libssl3 \
        pkg-config \
        tzdata \
    && rm -rf /var/lib/apt/lists/* \
    && useradd --create-home --home-dir /home/container --shell /bin/bash container \
    && mkdir -p /opt/rustup /home/container/.cargo \
    && chown -R container:container /home/container

# Install a minimal stable Rust toolchain. Rustup toolchains are kept under
# /opt/rustup; Cargo's writable cache and registry live under /home/container.
RUN curl --fail --silent --show-error --location https://sh.rustup.rs -o /tmp/rustup-init.sh \
    && sh /tmp/rustup-init.sh -y --no-modify-path --profile minimal --default-toolchain stable \
    && rm -f /tmp/rustup-init.sh \
    && chown -R root:root /opt/rustup \
    && chown -R container:container /home/container/.cargo

WORKDIR /home/container

COPY --chmod=755 entrypoint.sh /entrypoint.sh

USER container

CMD ["/bin/bash", "/entrypoint.sh"]
