import 'package:mornye/l10n/app_localizations.dart';

/// Whether the file manager can show [path]. Android has no file manager to
/// reveal a path in, so this is always false.
bool canRevealInFileManager(String? path) => false;

/// The action's name as the platform's own apps word it.
String revealInFileManagerLabel(AppLocalizations l10n) =>
    l10n.revealInFileManager;

/// Shows [path] in the file manager. False when nothing could be shown,
/// which is always the case on Android.
Future<bool> revealInFileManager(
  String path, {
  bool? isDirectory,
}) async => false;
