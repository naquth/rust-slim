# Rust Slim Image — GitHub Actions

Template ini membangun binary Rust dalam stage builder dan mengirim hanya binary
ke image runtime Debian slim melalui GitHub Container Registry (GHCR).

## Cara pakai

1. Ekstrak ZIP ke root repository aplikasi Rust (folder yang berisi `Cargo.toml`).
2. Salin `Dockerfile` dan folder `.github` ke repository.
3. Di GitHub repository, buka **Settings → Secrets and variables → Actions → Variables**.
4. Tambahkan variable:
   - Name: `APP_BIN`
   - Value: nama binary Cargo yang dihasilkan (biasanya nama package/binary di `Cargo.toml`).
5. Pastikan repository memiliki `Cargo.toml` dan build dapat berjalan dengan `cargo build --release`.
6. Push ke branch `main` atau jalankan workflow secara manual pada tab Actions.

Image akan dipublikasikan sebagai:

`ghcr.io/OWNER/rust-slim:latest`

## Catatan penting

- Ini template generik, bukan image pengganti langsung untuk bot yang sedang berjalan.
- Jika aplikasi membutuhkan library native tambahan saat runtime (misalnya OpenSSL,
  FFmpeg, atau library lain), tambahkan paket runtime yang sesuai.
- Jika project menghasilkan beberapa binary, sesuaikan Dockerfile untuk menyalin
  binary yang benar.
- Jangan hapus image/container lama di VPS sebelum image baru berhasil diuji.
- Workflow mengasumsikan binary utama bisa dijalankan langsung tanpa script startup
  tambahan. Sesuaikan `ENTRYPOINT` bila project membutuhkan argumen atau script.
