import 'package:material_ui/material_ui.dart';
import 'package:resto_qr/Core/Utils/app_constants.dart';
import 'package:resto_qr/Core/Utils/app_localiztion.dart';
import 'package:resto_qr/Core/Utils/app_text.dart';
import 'package:resto_qr/Core/Utils/app_theme.dart';
import 'package:resto_qr/Core/Utils/responsive.dart';
import 'package:resto_qr/Core/Widgets/universal_image.dart';
import 'package:resto_qr/Feature/Website/Banners/Models/banner_model.dart';

class TopBannersCard extends StatelessWidget {
  const TopBannersCard({
    super.key,
    required this.banner,
    required this.index,
    this.width,
  });

  final BannerModel banner;
  final int index;
  final double? width;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalization.of(context);
    final constants = AppConstants();
    final theme = AppTheme();
    final statusColor = banner.isLive
        ? constants.successColor
        : constants.errorRed;

    final formattedClicks = AppLocalization.formatNumber(
      banner.interactions,
      context: context,
    );

    final cardWidth = width ?? Responsive.w(context, 264, min: 215, max: 310);
    final cardRadius = Responsive.radius(context, 16);

    return Container(
      width: cardWidth,
      decoration: BoxDecoration(
        borderRadius: .circular(cardRadius),
        border: .all(
          color: theme.borderColor(context),
          width: 1.5,
        ),
        color: theme.fillColor(context),
      ),
      child: ClipRRect(
        borderRadius: .circular(cardRadius - 1.5),
        child: Stack(
          fit: .expand,
          children: [
            UniversalImage(
              source: banner.imageUrl,
              fit: BoxFit.cover,
            ),

            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: .topCenter,
                  end: .bottomCenter,
                  stops: [0.0, 0.35, 0.65, 1.0],
                  colors: [
                    Color(0x660F172A),
                    Color(0x0D0F172A),
                    Color(0x330F172A),
                    Color(0xDD0F172A),
                  ],
                ),
              ),
            ),

            Padding(
              padding: const .all(12),
              child: Column(
                mainAxisAlignment: .spaceBetween,
                crossAxisAlignment: .start,
                children: [
                  Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      Container(
                        padding: const .symmetric(horizontal: 9, vertical: 4),
                        decoration: BoxDecoration(
                          color: const Color(0xBF0F172A),
                          borderRadius: .circular(20),
                        ),
                        child: Row(
                          mainAxisSize: .min,
                          mainAxisAlignment: .start,
                          spacing: 5,
                          children: [
                            Container(
                              width: 6,
                              height: 6,
                              decoration: BoxDecoration(
                                color: statusColor,
                                shape: .circle,
                              ),
                            ),
                            Text(
                              banner.isLive ? l10n.live : l10n.hidden,
                              style: AppText()
                                  .semiBold14(context, Colors.white)
                                  .copyWith(fontSize: 11),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  Row(
                    crossAxisAlignment: .end,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: .start,
                          mainAxisSize: .min,
                          children: [
                            if (banner.expiresAt != null) ...[
                              const SizedBox(height: 3),
                              Row(
                                mainAxisSize: .min,
                                spacing: 4,
                                children: [
                                  const Icon(
                                    Icons.schedule_rounded,
                                    size: 12,
                                    color: Colors.white70,
                                  ),
                                  Flexible(
                                    child: Text(
                                      AppLocalization.formatDate(
                                        banner.expiresAt!,
                                        context: context,
                                      ),
                                      maxLines: 1,
                                      overflow: .ellipsis,
                                      style: AppText().regular12(
                                        context,
                                        Colors.white70,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const .symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: constants.neonBlue,
                          borderRadius: .circular(20),
                        ),
                        child: Row(
                          mainAxisSize: .min,
                          spacing: 4,
                          children: [
                            const Icon(
                              Icons.touch_app_rounded,
                              size: 13,
                              color: Colors.white,
                            ),
                            Text(
                              l10n.interactionsLabel(formattedClicks),
                              style: AppText()
                                  .semiBold14(context, Colors.white)
                                  .copyWith(fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
