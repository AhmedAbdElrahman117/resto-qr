import 'package:material_ui/material_ui.dart';

abstract final class Responsive {
  static const double baseWidth = 375.0;
  static const double baseHeight = 812.0;

  /// Global multiplier applied to all responsive widget sizes (10% smaller).
  static const double sizeFactor = 0.9;

  static const double compactBreakpoint = 360.0;
  static const double expandedBreakpoint = 600.0;

  static Size sizeOf(BuildContext context) => MediaQuery.sizeOf(context);

  static bool isCompactWidth(double width) => width < compactBreakpoint;
  static bool isExpandedWidth(double width) => width >= expandedBreakpoint;

  static bool isCompact(BuildContext context) =>
      isCompactWidth(sizeOf(context).width);

  static bool isExpanded(BuildContext context) =>
      isExpandedWidth(sizeOf(context).width);

  static bool isShortHeight(double height) => height < 620.0;

  static double widthScale(
    BuildContext context, {
    double min = 0.82,
    double max = 1.25,
  }) {
    final width = sizeOf(context).width;
    return (width / baseWidth).clamp(min, max);
  }

  static double heightScale(
    BuildContext context, {
    double min = 0.74,
    double max = 1.18,
  }) {
    final height = sizeOf(context).height;
    return (height / baseHeight).clamp(min, max);
  }

  static double w(
    BuildContext context,
    double size, {
    double? min,
    double? max,
  }) {
    final effectiveSize = size * sizeFactor;
    final scaled = effectiveSize * widthScale(context);
    return scaled.clamp(
      (min ?? size * 0.82) * sizeFactor,
      (max ?? size * 1.25) * sizeFactor,
    );
  }

  static double h(
    BuildContext context,
    double size, {
    double? min,
    double? max,
  }) {
    final effectiveSize = size * sizeFactor;
    final scaled = effectiveSize * heightScale(context);
    return scaled.clamp(
      (min ?? size * 0.74) * sizeFactor,
      (max ?? size * 1.18) * sizeFactor,
    );
  }

  static double icon(
    BuildContext context,
    double size, {
    double? min,
    double? max,
  }) => w(context, size, min: min ?? size * 0.85, max: max ?? size * 1.22);

  static double radius(BuildContext context, double size) =>
      w(context, size, min: size * 0.85, max: size * 1.18);

  static double spacing(BuildContext context, double size) =>
      w(context, size, min: size * 0.78, max: size * 1.25);

  static double buttonHeight(BuildContext context, {double base = 50}) =>
      w(context, base, min: 44, max: 54);

  static double horizontalPadding(double width) {
    if (width < compactBreakpoint) return 12.0;
    if (width < expandedBreakpoint) return 16.0;
    return 24.0;
  }

  static double horizontalPaddingOf(BuildContext context) =>
      horizontalPadding(sizeOf(context).width);

  static EdgeInsets screenPadding(
    BuildContext context, {
    double vertical = 0,
  }) {
    final width = sizeOf(context).width;
    return EdgeInsets.symmetric(
      horizontal: horizontalPadding(width),
      vertical: vertical == 0 ? 0 : h(context, vertical),
    );
  }
}

class ResponsiveConstrainedBody extends StatelessWidget {
  const ResponsiveConstrainedBody({
    super.key,
    required this.child,
    this.maxWidth = 600,
    this.padding,
    this.center = true,
  });

  final Widget child;
  final double maxWidth;
  final EdgeInsetsGeometry? padding;
  final bool center;

  @override
  Widget build(BuildContext context) {
    Widget content = ConstrainedBox(
      constraints: BoxConstraints(maxWidth: maxWidth),
      child: child,
    );

    if (padding != null) {
      content = Padding(padding: padding!, child: content);
    }

    return center ? Center(child: content) : content;
  }
}
