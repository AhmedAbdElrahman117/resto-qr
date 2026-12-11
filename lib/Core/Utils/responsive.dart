import 'package:material_ui/material_ui.dart';

/// Window-size adaptive helpers following Flutter's responsive layout guidelines.
///
/// Breakpoints are based on available layout width (not device hardware):
/// - Compact mobile: `< 360dp` (e.g. iPhone SE 1st gen, small Android phones)
/// - Standard mobile: `360dp .. 599dp` (standard & large phones)
/// - Expanded (tablet / foldable / landscape): `>= 600dp`
abstract final class Responsive {
  static const double compactBreakpoint = 360.0;
  static const double expandedBreakpoint = 600.0;

  static bool isCompactWidth(double width) => width < compactBreakpoint;
  static bool isExpandedWidth(double width) => width >= expandedBreakpoint;

  static bool isCompact(BuildContext context) =>
      isCompactWidth(MediaQuery.sizeOf(context).width);

  static bool isExpanded(BuildContext context) =>
      isExpandedWidth(MediaQuery.sizeOf(context).width);

  static bool isShortHeight(double height) => height < 620.0;

  /// Responsive horizontal screen padding for any width.
  static double horizontalPadding(double width) {
    if (width < compactBreakpoint) return 12.0;
    if (width < expandedBreakpoint) return 16.0;
    return 24.0;
  }

  /// Responsive vertical spacing helper.
  static double verticalGap(double height, {double compact = 16, double regular = 24}) {
    return height < 640 ? compact : regular;
  }
}

/// Centers content on wide screens while keeping full fluid width on phones.
class ResponsiveConstrainedBody extends StatelessWidget {
  const ResponsiveConstrainedBody({
    super.key,
    required this.child,
    this.maxWidth = 600,
    this.padding,
  });

  final Widget child;
  final double maxWidth;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    Widget content = ConstrainedBox(
      constraints: BoxConstraints(maxWidth: maxWidth),
      child: child,
    );

    if (padding != null) {
      content = Padding(padding: padding!, child: content);
    }

    return Center(child: content);
  }
}
