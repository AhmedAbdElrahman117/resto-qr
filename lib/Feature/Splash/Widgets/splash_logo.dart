import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/svg.dart';
import 'package:resto_qr/Core/Utils/app_constants.dart';
import 'package:resto_qr/Core/Utils/app_theme.dart';
import 'package:resto_qr/Core/Utils/assets.dart';
import 'package:resto_qr/Core/Utils/responsive.dart';

class SplashLogo extends StatelessWidget {
  const SplashLogo({
    super.key,
    this.logoSize,
  });

  final double? logoSize;

  @override
  Widget build(BuildContext context) {
    final resolvedLogoSize =
        logoSize ?? Responsive.w(context, 53, min: 44, max: 66);
    final resolvedPadding = Responsive.w(context, 18, min: 14, max: 22);
    final cornerRadius = Responsive.radius(context, 12);
    final shadowBlur = Responsive.w(context, 14, min: 10, max: 18);
    final shadowSpread = Responsive.w(context, 6, min: 4, max: 8);

    return Material(
      elevation: 12,
      borderRadius: .circular(cornerRadius),
      type: .canvas,
      child: Container(
        padding: .all(resolvedPadding),
        decoration: BoxDecoration(
          color: AppTheme().primaryBackground(context),
          borderRadius: .circular(cornerRadius),
          boxShadow: [
            BoxShadow(
              color: AppConstants().neonBlue.withValues(alpha: 0.7),
              blurRadius: shadowBlur,
              offset: const Offset(0, 8),
              spreadRadius: shadowSpread,
            ),
            BoxShadow(
              color: AppConstants().neonBlue.withValues(alpha: 0.7),
              blurRadius: shadowBlur,
              offset: const Offset(0, -8),
              spreadRadius: shadowSpread,
            ),
          ],
        ),
        child: SvgPicture.asset(
          Assets.imagesLogo,
          width: resolvedLogoSize,
          height: resolvedLogoSize,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
