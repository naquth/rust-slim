# Pterodactyl Rust Slim

Custom Rust/Cargo image intended for a Pterodactyl server. Unlike the previous
template, this repository does **not** run `cargo build` while building the
Docker image. It creates a reusable Rust toolchain image, so this repository
does not need a `Cargo.toml`.

## Included

- Debian Bookworm slim
- Rust stable toolchain with minimal rustup profile (`rustc`, `cargo`)
- `build-essential`, `pkg-config`, `libssl-dev`
- `bash`, `curl`, `git`, `ca-certificates`, `iproute2`, `tzdata`
- Pterodactyl-compatible `/home/container` working directory and entrypoint
- Rustup toolchains in `/opt/rustup`; writable Cargo home/cache in
  `/home/container/.cargo`

## Publish

1. Extract these files into the root of the `naquth/rust-slim` repository.
2. Commit and push to branch `main`.
3. GitHub Actions builds and publishes:

   `ghcr.io/naquth/rust-slim:latest`

The workflow uses the repository's built-in `GITHUB_TOKEN`; no PAT or extra
secret is required. Ensure Actions has permission to write packages.

## Use in Pterodactyl

After the GitHub Actions run succeeds, add this image to the server's Docker
Image list and test it on a disposable server first:

`ghcr.io/naquth/rust-slim:latest`

Keep the existing `ghcr.io/ptero-eggs/yolks:rust_latest` image available until
the new image has been tested. Do not remove the old image or change a
production server before confirming its startup command and dependencies work.

## Notes

- This image is a Rust build/runtime environment, not a precompiled bot image.
  Your Pterodactyl startup command can continue to run `cargo run --release`
  or your existing start script.
- Rust is installed using the current stable channel. To pin a toolchain,
  replace `stable` in the Dockerfile with a version such as `1.96.0`.
- Projects requiring extra native libraries (for example FFmpeg or Opus) may
  need those runtime packages added to the Dockerfile.
- The workflow targets `linux/amd64`, matching a typical x86_64 VPS.
