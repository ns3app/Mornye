import 'package:material_ui/material_ui.dart';
import 'package:mornye/theme/mornye_theme.dart';

/// The ink of a tile in a shelf of covers.
class ShelfTileInk extends StatelessWidget {
  const ShelfTileInk({
    super.key,
    required this.onTap,
    required this.borderRadius,
    required this.child,
    this.onLongPress,
  });

  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final BorderRadius borderRadius;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      onLongPress: onLongPress,
      borderRadius: borderRadius,
      child: child,
    );
  }
}
