import 'package:flutter/widgets.dart';

int coverCacheWidthForViewport(
  BuildContext context, {
  double widthMultiplier = 1.0,
  int min = 320,
  int max = 2048,
}) {
  final dpr = MediaQuery.devicePixelRatioOf(context);
  final logicalWidth = MediaQuery.sizeOf(context).width * widthMultiplier;
  return (logicalWidth * dpr).round().clamp(min, max);
}

/// The largest side of the artwork in a desktop detail page's header.
const double desktopDetailArtworkMaxSize = 300;

/// The decode width of a detail page's header cover, across the screen.
int detailHeaderCoverCacheWidth(BuildContext context) =>
    coverCacheWidthForViewport(context);
