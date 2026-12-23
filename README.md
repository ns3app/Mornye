<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/brand/logo/ns3-banner-dark.png">
  <img alt="ns3" src="assets/brand/logo/ns3-banner-light.png" width="460">
</picture>

# ns3

**Android music player, library manager, and extension-driven downloader — Flutter frontend with a Rust backend in a single repository.**

[![Android APK](https://github.com/ns3app/Mornye/actions/workflows/android.yml/badge.svg)](https://github.com/ns3app/Mornye/actions/workflows/android.yml)
![Platform](https://img.shields.io/badge/platform-Android-3DDC84?logo=android&logoColor=white)
![Flutter](https://img.shields.io/badge/Flutter-3.50.3-02569B?logo=flutter&logoColor=white)
![Rust](https://img.shields.io/badge/Rust-1.100.1-000000?logo=rust&logoColor=white)
![License](https://img.shields.io/badge/license-LGPL--3.0--only-blue)

</div>

---

## Overview

**ns3** is a standalone Android fork of [Mornye](https://github.com/mornyeapp/Mornye) that keeps the Flutter UI, Android native audio layer, and Rust backend together in one repository so release APKs can be built directly from source.

This repository targets **Android only**. Desktop/cross-device features from upstream (**Mornye Link**, **Discord**, and **Last.fm** integrations) have been removed.

## Features

- **Audio Playback & Output**
  - Media3 / ExoPlayer playback engine paired with a C++ native audio layer (Oboe, WavPack, libFLAC)
  - Dolby AC-3 / E-AC-3 / AC-4 / ALAC decoder support built via Media3 FFmpeg JNI
  - Direct USB bit-perfect DAC output with hardware volume control and resampling
  - Parametric equalizer, ReplayGain, Automix, and music haptics
  - Casting support (Google Cast, DLNA, and FCast)
  - Android Auto, Android TV (`LEANBACK_LAUNCHER`), and home-screen widgets (player & download queue)
- **Library, Downloads & Storage**
  - QuickJS-sandboxed extension runtime (`rquickjs`) for music metadata and downloads
  - Local library scanning with full Android Storage Access Framework (SAF) support and CUE sheet parsing
  - SMB / network storage browsing, podcasts, audiobooks, and internet radio
  - Smart playlists, folder playlists, and streaming backup & restore
  - Hi-Res authenticity checks, spectrogram/audio comparison tools, and FFmpeg audio conversion
- **Lyrics, Recognition & Insights**
  - Synced lyrics from multiple providers with lock-screen lyrics, sharing, and AI translation options
  - Song recognition from microphone PCM input
  - Optional on-device transcription (`whisper_ggml_plus`)
  - Listening statistics, Rewind summaries, and ListenBrainz scrobbling
- **Interface & Localization**
  - Material 3 Expressive UI, dynamic color, and custom GLSL shaders
  - 13 active UI locales (`en`, `ko`, `fr`, `es_ES`, `de`, `uk`, `ru`, `tr`, `id`, `pt_PT`, `ja`, `vi`, `zh_CN`)

## Repository Structure

| Path | Description |
| --- | --- |
| `lib/` | Flutter UI, Riverpod providers, controllers, services, and localization ARBs |
| `android/` | Android Gradle project, Kotlin host/channel plugins, widgets, and CMake native audio |
| `rust_backend/` | Rust workspace producing the `mornye-mobile` UniFFI library (`core`, `network`, `providers`, `extensions`, `cast`, `mobile`, `bindgen`) |
| `assets/` | Brand logos, fonts, images, GLSL shaders, romanization data, and bundled licenses |
| `third_party/` | Vendored & patched Flutter plugins (`audio_service`, `audioplayers_android`, `ffmpeg_kit_flutter_new_audio`, `mornye_symbols`) |
| `patches/` | Pinned Flutter SDK semantics-geometry patch |
| `scripts/` | Build, localization generation, SDK patching, Dolby decoder, and APK verification scripts |
| `.github/workflows/` | GitHub Actions workflow (`android.yml`) for building release APKs |

## Requirements

- **Flutter**: `3.50.3` (pinned in [`.fvmrc`](.fvmrc))
- **Java**: JDK `25`
- **Android SDK**: `platforms;android-37.0`, `build-tools;37.0.0`, `cmake;4.1.2`
- **Android NDK**: `30.0.16248370` (`ANDROID_NDK_HOME` set accordingly)
- **Rust**: `1.100.1` (pinned in [`rust_backend/rust-toolchain.toml`](rust_backend/rust-toolchain.toml))
- **Linux host dependency**: `libclang-dev` (required to generate QuickJS bindings)

## Building Locally

```bash
# 1. Install Dart/Flutter dependencies and generate active localizations
flutter pub get
dart scripts/gen_l10n.dart

# 2. Apply the pinned Flutter 3.50.3 framework patch
dart scripts/prepare_flutter_sdk.dart

# 3. Build release APKs (arm64-v8a, armeabi-v7a, and universal)
bash scripts/build_android.sh --target lib/main.dart
```

Notes:
- Gradle automatically invokes `scripts/build_rust_backend.sh android` (compiling `libmornye_mobile.so` and staging UniFFI Kotlin bindings) and `scripts/build_android_dolby.sh` before `preBuild`.
- To build a single ABI, set `MORNYE_RUST_ANDROID_ABIS`:
  ```bash
  MORNYE_RUST_ANDROID_ABIS=arm64-v8a bash scripts/build_android.sh --target lib/main.dart
  ```
- Release APKs are written to `build/app/outputs/flutter-apk/` and automatically audited by `scripts/check_backend_apk.py`.
- If `android/key.properties` is present, Gradle signs with your release keystore; otherwise it falls back to the debug signing key.

## Rust Backend

```bash
# Stage host + Android Rust libraries and Kotlin UniFFI bindings
bash scripts/build_rust_backend.sh android

# Formatting, Clippy, and workspace tests
bash scripts/check_rust_backend.sh
```

> **Note:** Several `#[cfg(test)]` suites under `rust_backend/crates/mobile/` include JSON fixtures from `test/fixtures/`, which are not currently present in this repository, so `cargo clippy --all-targets` and `cargo test` require those fixtures to compile.

## CI / GitHub Actions

[`.github/workflows/android.yml`](.github/workflows/android.yml) runs automatically on pushes to `master` and via manual `workflow_dispatch`:

1. Installs Java 25, pinned Rust (`rustup show`), `libclang-dev`, Android SDK/NDK, and Flutter `3.50.3`
2. Runs `flutter pub get`, `dart scripts/gen_l10n.dart`, and `dart scripts/prepare_flutter_sdk.dart`
3. Builds release APKs via `bash scripts/build_android.sh --target lib/main.dart`
4. Uploads the built APKs as the `android-apk-<sha>` workflow artifact

## Architecture Notes

- Dart communicates with the Android host and Rust backend over the `com.zarz.mornye/backend` `MethodChannel` (documented in [`android/README.md`](android/README.md)).
- The Kotlin bridge layers live in `android/app/src/rust/kotlin/com/zarz/mornye/`, calling UniFFI-generated bindings in package `com.mornye.backend` through JNA.
- Large JSON responses (> 256 KiB) spill to temporary cache files (`__json_file`) and are decoded off the UI isolate.

## License & Credits

**ns3** is licensed under **LGPL-3.0-only**. See [`LICENSE`](LICENSE) and [`COPYING`](COPYING) for full license terms.

Based on **Mornye** (Copyright 2026 zarzet). Third-party notices and licenses are preserved in [`NOTICE`](NOTICE), [`rust_backend/NOTICE`](rust_backend/NOTICE), `third_party/`, and `assets/licenses/`.
