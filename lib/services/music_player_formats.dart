part of 'music_player_service.dart';

/// FLAC copies of songs are an AVPlayer (iOS and macOS engine) feature.
/// Android plays the resolved source as it is, so this keeps the call sites
/// and does nothing else.
class _MusicFormats {
  _MusicFormats(this.handler);

  static const _skipLimit = 10;

  final MusicPlayerHandler handler;

  bool owns(String? path) => false;

  static bool _isUrl(String path) =>
      const {'http', 'https'}.contains(Uri.tryParse(path)?.scheme);

  Future<String?> resolve(PlayableMedia media) => handler._resolveSource(media);

  Future<String?> afterFailure(PlayableMedia media, String path) async => null;

  Future<void> invalidate(String source) async {}

  Future<bool> skipUnplayable(
    PlayableMedia media,
    String? path,
    int generation, {
    required bool startPaused,
  }) async => false;

  Future<void> dispose() async {}
}
