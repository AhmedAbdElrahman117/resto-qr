import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/svg.dart';
import 'package:resto_qr/Core/Utils/app_constants.dart';
import 'package:resto_qr/Core/Utils/app_theme.dart';
import 'package:resto_qr/Core/Utils/assets.dart';

class SplashLogo extends StatelessWidget {
  const SplashLogo({
    super.key,
    this.logoSize,
  });

  final double? logoSize;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final resolvedLogoSize = logoSize ?? (screenWidth * 0.24).clamp(64.0, 112.0);
    final resolvedPadding = (resolvedLogoSize * 0.22).clamp(14.0, 22.0);

    return Material(
      elevation: 12,
      borderRadius: .circular(16),
      type: .canvas,
      child: Container(
        padding: .all(resolvedPadding),
        decoration: BoxDecoration(
          color: AppTheme().primaryBackground(context),
          borderRadius: .circular(16),
          boxShadow: [
            BoxShadow(
              color: AppConstants().neonBlue.withValues(alpha: 0.7),
              blurRadius: 14,
              offset: const Offset(0, 8),
              spreadRadius: 6,
            ),
            BoxShadow(
              color: AppConstants().neonBlue.withValues(alpha: 0.7),
              blurRadius: 14,
              offset: const Offset(0, -8),
              spreadRadius: 6,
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
