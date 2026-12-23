# Mornye Android (Full)

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/brand/logo/ns3-banner-dark.png">
  <img alt="Mornye" src="assets/brand/logo/ns3-banner-light.png">
</picture>

Mornye music app ka complete Android project: Flutter frontend aur Rust backend ek hi
repository me, taaki APK seedha yahin se build ho.

Mornye Link (phone <-> desktop/phone linking) is project me nahi hai - wo feature
poori tarah hata diya gaya hai.

## Structure

- `lib/` - Dart UI, providers, controllers aur services
- `android/` - Android Gradle project (Kotlin, CMake native audio)
- `rust_backend/` - Rust backend workspace (`mornye-mobile` UniFFI library)
- `assets/` - fonts, images, shaders, licenses
- `third_party/` - patched Flutter plugins
- `patches/` - pinned Flutter SDK patch
- `scripts/` - build aur codegen scripts

## Build

Requirements: Flutter 3.50.3 (`.fvmrc`), Android SDK, Android NDK 30.0.16248370, Rust
(`rust_backend/rust-toolchain.toml` pinned).

```bash
dart scripts/gen_l10n.dart
bash scripts/build_android.sh            # release APK(s)
bash scripts/build_android.sh --lite     # without the Discord SDK
```

Gradle khud `scripts/build_rust_backend.sh android` chala kar Rust library aur Kotlin
bindings stage karta hai (`android/app/build.gradle.kts`).

## Rust backend

```bash
bash scripts/build_rust_backend.sh android
bash scripts/check_rust_backend.sh
```

## License

LGPL-3.0-only. `LICENSE` aur `COPYING` (dono app assets me bundled), third-party notices
`NOTICE` aur `rust_backend/NOTICE` me.
