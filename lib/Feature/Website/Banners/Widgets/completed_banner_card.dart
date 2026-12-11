import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:resto_qr/Core/Dialogs/general_dialog.dart';
import 'package:resto_qr/Core/Utils/app_constants.dart';
import 'package:resto_qr/Core/Utils/app_dialogs.dart';
import 'package:resto_qr/Core/Utils/app_extensions.dart';
import 'package:resto_qr/Core/Utils/app_localiztion.dart';
import 'package:resto_qr/Core/Utils/app_text.dart';
import 'package:resto_qr/Core/Utils/app_theme.dart';
import 'package:resto_qr/Core/Utils/navigation.dart';
import 'package:resto_qr/Core/Utils/responsive.dart';
import 'package:resto_qr/Core/Widgets/universal_image.dart';
import 'package:resto_qr/Feature/Auth/View%20Model/Login%20Cubit/login_cubit.dart';
import 'package:resto_qr/Feature/Website/Banners/Models/banner_model.dart';
import 'package:resto_qr/Feature/Website/Banners/View%20Model/banner_cubit.dart';
import 'package:resto_qr/Feature/Website/Banners/Widgets/add_banner_dialog.dart';

class CompletedBannerCard extends StatelessWidget {
  final BannerModel banner;

  const CompletedBannerCard({
    super.key,
    required this.banner,
  });

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme();
    final constants = AppConstants();
    final l10n = AppLocalization.of(context);
    final isDark = theme.isDark(context);
    final hasLink = banner.redirectUrl?.trim().isNotEmpty == true;
    final expiresAt = banner.expiresAt;

    final previewHeight = Responsive.w(context, 170, min: 140, max: 210);
    final cardPad = Responsive.w(context, 14, min: 10, max: 18);

    return Container(
      decoration: BoxDecoration(
        color: theme.fillColor(context),
        borderRadius: .circular(Responsive.radius(context, 16)),
        border: .all(
          color: theme.borderColor(context),
          width: 1.5,
        ),
      ),
      clipBehavior: .antiAlias,
      child: Column(
        crossAxisAlignment: .start,
        children: [
          // Archived / Dimmed Banner Preview
          SizedBox(
            width: .infinity,
            height: previewHeight,
            child: Stack(
              fit: .expand,
              children: [
                ColorFiltered(
                  colorFilter: const ColorFilter.mode(
                    Color(0x4D0F172A),
                    BlendMode.darken,
                  ),
                  child: UniversalImage(
                    source: banner.imageUrl,
                    fit: BoxFit.cover,
                  ),
                ),
                const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: .topCenter,
                      end: .bottomCenter,
                      stops: [0.0, 0.5, 1.0],
                      colors: [
                        Color(0x660F172A),
                        Color(0x1A0F172A),
                        Color(0xA60F172A),
                      ],
                    ),
                  ),
                ),
                PositionedDirectional(
                  top: 12,
                  start: 12,
                  child: Container(
                    padding: const .symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: const Color(0xCC0F172A),
                      borderRadius: .circular(20),
                    ),
                    child: Row(
                      mainAxisSize: .min,
                      spacing: 5,
                      children: [
                        const Icon(
                          Icons.history_rounded,
                          size: 13,
                          color: Colors.white70,
                        ),
                        Text(
                          l10n.expired,
                          style: AppText()
                              .semiBold14(context, Colors.white)
                              .copyWith(fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ),
                PositionedDirectional(
                  bottom: 12,
                  end: 12,
                  child: Container(
                    padding: const .symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: const Color(0xCC0F172A),
                      borderRadius: .circular(20),
                    ),
                    child: Row(
                      mainAxisSize: .min,
                      spacing: 5,
                      children: [
                        Icon(
                          Icons.touch_app_rounded,
                          size: 14,
                          color: constants.neonBlue,
                        ),
                        Text(
                          l10n.totalClicks(banner.interactions),
                          style: AppText()
                              .semiBold14(context, Colors.white)
                              .copyWith(fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Metadata + Republish / Delete Bar
          Padding(
            padding: .all(cardPad),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                if (expiresAt != null)
                  Row(
                    spacing: 6,
                    children: [
                      Icon(
                        Icons.event_busy_rounded,
                        size: 16,
                        color: theme.secondaryText(context),
                      ),
                      Expanded(
                        child: Text(
                          l10n.ended(expiresAt.toDateTimeShort()),
                          maxLines: 1,
                          overflow: .ellipsis,
                          style: AppText().caption(context),
                        ),
                      ),
                    ],
                  ),

                if (hasLink) ...[
                  if (expiresAt != null) const SizedBox(height: 8),
                  Row(
                    spacing: 6,
                    children: [
                      Icon(
                        Icons.link_rounded,
                        size: 16,
                        color: theme.secondaryText(context),
                      ),
                      Expanded(
                        child: Text(
                          banner.redirectUrl!.trim(),
                          maxLines: 1,
                          overflow: .ellipsis,
                          style: AppText().smallTag(context),
                        ),
                      ),
                    ],
                  ),
                ],

                Divider(
                  color: theme.borderColor(context),
                  height: 24,
                ),

                Row(
                  spacing: 10,
                  children: [
                    Expanded(
                      child: TextButton.icon(
                        onPressed: () {
                          AppDialogs().showDialog(
                            context: context,
                            child: AddBannerDialog(
                              cubit: context.read<BannerCubit>(),
                              menuId: banner.menuId,
                              restaurantId: context
                                  .read<LoginCubit>()
                                  .state
                                  .user
                                  .restaurantID!,
                              currentBanner: banner,
                            ),
                          );
                        },
                        icon: const Icon(Icons.refresh_rounded, size: 17),
                        label: Text(
                          l10n.republishBanner,
                          maxLines: 1,
                          overflow: .ellipsis,
                          style: AppText().semiBold14(context, Colors.white),
                        ),
                        style: TextButton.styleFrom(
                          backgroundColor: constants.neonBlue,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: .circular(12),
                          ),
                          padding: const .symmetric(
                            vertical: 12,
                            horizontal: 16,
                          ),
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        AppDialogs().showDialog(
                          context: context,
                          child: GeneralDialog(
                            title: l10n.deleteBanner,
                            message: l10n.deleteExpiredBannerConfirmation,
                            onConfirm: (dialogContext) {
                              Navigation().pop(dialogContext);
                              context.read<BannerCubit>().deleteBanner(
                                banner: banner,
                              );
                            },
                          ),
                        );
                      },
                      tooltip: l10n.deleteBanner,
                      icon: const Icon(Icons.delete_outline_rounded, size: 20),
                      style: IconButton.styleFrom(
                        backgroundColor: constants.errorRed.withValues(
                          alpha: isDark ? 0.18 : 0.12,
                        ),
                        foregroundColor: constants.errorRed,
                        shape: RoundedRectangleBorder(
                          borderRadius: .circular(12),
                        ),
                        padding: const .symmetric(vertical: 12, horizontal: 14),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
