import 'package:flutter/foundation.dart';

/// Keeps the computer awake while the download queue runs: the desktop
/// counterpart of the Android foreground service. On Android the foreground
/// service keeps the process alive, so there is nothing to do here.
abstract interface class DownloadKeepAwake {
  Future<void> begin();
  Future<void> end();
}

/// Nothing to hold on Android: the download foreground service does it.
class BackendDownloadKeepAwake implements DownloadKeepAwake {
  const BackendDownloadKeepAwake();

  @override
  Future<void> begin() async {}

  @override
  Future<void> end() async {}
}

DownloadKeepAwake _downloadKeepAwake = const BackendDownloadKeepAwake();

DownloadKeepAwake get downloadKeepAwake => _downloadKeepAwake;

@visibleForTesting
set debugDownloadKeepAwake(DownloadKeepAwake? value) =>
    _downloadKeepAwake = value ?? const BackendDownloadKeepAwake();
