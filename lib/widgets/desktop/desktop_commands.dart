import 'package:material_ui/material_ui.dart';

/// App-wide desktop commands. Each one has one keyboard shortcut, mirrored in
/// the macOS menu bar and named in the tooltip of the control that runs it.
enum DesktopCommand {
  openAudioFiles,
  openAudioFolder,
  playPause,
  next,
  previous,
  volumeUp,
  volumeDown,
  shuffle,
  repeat,
  search,
  settings,
  back,
  forward,
  lyrics,
  upNext,
  toggleSidebar,

  /// Refreshes the page on screen when it can refresh
  /// ([AppRefreshIndicator.refreshVisible]).
  refresh,

  /// Turns the window into the floating mini player, or back.
  miniPlayer,

  fullScreen,
  borderless,

  /// Escape: leaves a focused text field, otherwise closes the top dialog
  /// or page.
  dismiss,
}

/// [label] followed by the shortcut of [command] on desktop; [label] alone on
/// phones and tablets, which have no keyboard shortcuts.
String desktopTooltip(
  BuildContext context,
  String label,
  DesktopCommand command,
) => label;
