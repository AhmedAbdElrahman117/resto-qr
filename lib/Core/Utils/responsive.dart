import 'package:material_ui/material_ui.dart';

abstract final class Responsive {
  static const double baseWidth = 375.0;
  static const double baseHeight = 812.0;

  /// Global multiplier applied to all responsive widget sizes (10% smaller).
  static const double sizeFactor = 0.9;

  static const double compactBreakpoint = 360.0;
  static const double expandedBreakpoint = 600.0;

  // --- Max-Width Presets for ResponsiveConstrainedBody ---
  static const double compactMaxWidth = 520.0;
  static const double contentMaxWidth = 680.0;
  static const double wideMaxWidth = 760.0;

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

  // --- Semantic Paddings (optional overrides only for exceptions) ---
  static EdgeInsets cardPadding(BuildContext context, {double? all}) =>
      EdgeInsets.all(spacing(context, all ?? 12));

  static EdgeInsets listTilePadding(
    BuildContext context, {
    double? vertical,
    double? horizontal,
  }) => EdgeInsets.symmetric(
    vertical: vertical != null
        ? w(context, vertical)
        : w(context, 6, min: 4, max: 10),
    horizontal: horizontal != null
        ? w(context, horizontal)
        : w(context, 12, min: 10, max: 16),
  );

  static EdgeInsets iconBoxPadding(BuildContext context, {double? all}) =>
      EdgeInsets.all(
        all != null ? w(context, all) : w(context, 11, min: 8, max: 14),
      );

  static EdgeInsets pagePadding(BuildContext context, {double vertical = 0}) =>
      screenPadding(context, vertical: vertical);

  // --- Semantic Gaps / Spacings ---
  static double gapXs(BuildContext context) => spacing(context, 4);
  static double gapSm(BuildContext context) => spacing(context, 8);
  static double gapMd(BuildContext context) => spacing(context, 12);
  static double gapLg(BuildContext context) => spacing(context, 16);
  static double sectionGap(BuildContext context) => spacing(context, 24);
  static double pageBottomGap(BuildContext context) => spacing(context, 32);
  static double vGap(BuildContext context, {double base = 16}) =>
      h(context, base, min: base * 0.75, max: base * 1.25);

  // --- Semantic Border Radii ---
  static double smRadius(BuildContext context) => radius(context, 8);
  static double tileRadius(BuildContext context) => radius(context, 12);
  static double cardRadius(BuildContext context) => radius(context, 16);

  // --- Semantic Icon & Common Container Sizes ---
  static double iconSm(BuildContext context) => icon(context, 16);
  static double iconMd(BuildContext context) => icon(context, 20);
  static double iconLg(BuildContext context) => icon(context, 22);
  static double trailingIcon(BuildContext context) => icon(context, 16);
  static double iconBoxSize(BuildContext context, {double size = 38}) =>
      w(context, size, min: size * 0.84, max: size * 1.16);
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
