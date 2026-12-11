import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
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
import 'package:skeletonizer/skeletonizer.dart';

class BannerListCard extends StatefulWidget {
  final BannerModel banner;

  const BannerListCard({
    super.key,
    required this.banner,
  });

  @override
  State<BannerListCard> createState() => _BannerListCardState();
}

class _BannerListCardState extends State<BannerListCard> {
  late final ValueNotifier<bool?> _isLive;

  @override
  void initState() {
    _isLive = ValueNotifier<bool?>(widget.banner.isLive);
    super.initState();
  }

  @override
  void didUpdateWidget(covariant BannerListCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.banner.id != widget.banner.id ||
        (oldWidget.banner.isLive != widget.banner.isLive &&
            _isLive.value != null)) {
      _isLive.value = widget.banner.isLive;
    }
  }

  @override
  void dispose() {
    _isLive.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme();
    final constants = AppConstants();
    final l10n = AppLocalization.of(context);
    final isDark = theme.isDark(context);
    final hasLink = widget.banner.redirectUrl?.trim().isNotEmpty == true;
    final expiresAt = widget.banner.expiresAt;
    final isExpired = expiresAt != null && expiresAt.isBefore(DateTime.now());

    final previewHeight = Responsive.w(context, 180, min: 145, max: 220);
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
          SizedBox(
            width: .infinity,
            height: previewHeight,
            child: Stack(
              fit: .expand,
              children: [
                Skeleton.leaf(
                  child: UniversalImage(
                    source: widget.banner.imageUrl,
                    fit: BoxFit.cover,
                  ),
                ),
                const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: .topCenter,
                      end: .bottomCenter,
                      stops: [0.0, 0.4, 0.72, 1.0],
                      colors: [
                        Color(0x660F172A),
                        Color(0x000F172A),
                        Color(0x1F0F172A),
                        Color(0x990F172A),
                      ],
                    ),
                  ),
                ),
                PositionedDirectional(
                  top: 12,
                  start: 12,
                  child: _statusPill(),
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
                          l10n.clicks(widget.banner.interactions),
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

          // Details + Action Bar
          Padding(
            padding: .all(cardPad),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Container(
                  padding: const .symmetric(horizontal: 10, vertical: 8),
                  decoration: BoxDecoration(
                    color: theme.primaryBackground(context),
                    borderRadius: .circular(10),
                    border: .all(
                      color: theme.borderColor(context),
                    ),
                  ),
                  child: Row(
                    spacing: 8,
                    children: [
                      Icon(
                        hasLink ? Icons.link_rounded : Icons.link_off_rounded,
                        size: 16,
                        color: hasLink
                            ? constants.neonBlue
                            : theme.secondaryText(context),
                      ),
                      Expanded(
                        child: Text(
                          hasLink
                              ? widget.banner.redirectUrl!.trim()
                              : l10n.noRedirectLink,
                          maxLines: 1,
                          overflow: .ellipsis,
                          style: AppText()
                              .regular14(
                                context,
                                hasLink
                                    ? theme.primaryText(context)
                                    : theme.secondaryText(context),
                              )
                              .copyWith(fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                ),

                if (expiresAt != null) ...[
                  const SizedBox(height: 10),
                  Row(
                    spacing: 6,
                    children: [
                      Icon(
                        Icons.schedule_rounded,
                        size: 15,
                        color: isExpired
                            ? constants.errorRed
                            : theme.secondaryText(context),
                      ),
                      Expanded(
                        child: Text(
                          l10n.expires(expiresAt.toDateTimeShort()),
                          maxLines: 1,
                          overflow: .ellipsis,
                          style: AppText()
                              .smallTag(context)
                              .copyWith(
                                color: isExpired
                                    ? constants.errorRed
                                    : theme.secondaryText(context),
                                fontWeight: isExpired ? .w600 : .w400,
                              ),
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
                              menuId: widget.banner.menuId,
                              restaurantId: context
                                  .read<LoginCubit>()
                                  .state
                                  .user
                                  .restaurantID!,
                              currentBanner: widget.banner,
                            ),
                          );
                        },
                        icon: const Icon(Icons.edit_rounded, size: 16),
                        label: Text(
                          l10n.edit,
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
                    _visibilityButton(context, isDark),
                    IconButton(
                      onPressed: () {
                        AppDialogs().showDialog(
                          context: context,
                          child: GeneralDialog(
                            title: l10n.deleteBanner,
                            message: l10n.deleteBannerConfirmation,
                            onConfirm: (dialogContext) {
                              Navigation().pop(dialogContext);
                              context.read<BannerCubit>().deleteBanner(
                                banner: widget.banner,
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

  Widget _statusPill() {
    final constants = AppConstants();
    return ValueListenableBuilder<bool?>(
      valueListenable: _isLive,
      builder: (context, value, _) {
        final isUpdating = value == null;
        final isLiveVal = value == true;
        final dotColor = isUpdating
            ? constants.neonBlue
            : isLiveVal
            ? constants.successColor
            : constants.errorRed;

        return AnimatedContainer(
          duration: const .new(milliseconds: 220),
          padding: const .symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: const Color(0xCC0F172A),
            borderRadius: .circular(20),
          ),
          child: AnimatedSize(
            duration: const .new(milliseconds: 200),
            curve: Curves.easeInOut,
            child: AnimatedSwitcher(
              duration: const .new(milliseconds: 200),
              child: Row(
                key: ValueKey<String>(
                  isUpdating
                      ? 'updating'
                      : isLiveVal
                      ? 'live'
                      : 'hidden',
                ),
                mainAxisSize: .min,
                spacing: 6,
                children: [
                  if (isUpdating)
                    SizedBox(
                      width: 11,
                      height: 11,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: constants.neonBlue,
                      ),
                    )
                  else
                    Container(
                      width: 7,
                      height: 7,
                      decoration: BoxDecoration(
                        color: dotColor,
                        shape: .circle,
                      ),
                    ),
                  Text(
                    isUpdating
                        ? AppLocalization.of(context).updating
                        : isLiveVal
                        ? AppLocalization.of(context).live
                        : AppLocalization.of(context).hidden,
                    style: AppText()
                        .semiBold14(context, Colors.white)
                        .copyWith(fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _visibilityButton(BuildContext context, bool isDark) {
    final theme = AppTheme();
    return ValueListenableBuilder<bool?>(
      valueListenable: _isLive,
      builder: (context, value, _) {
        return IconButton(
          onPressed: value == null
              ? null
              : () async {
                  final currentState = _isLive.value!;
                  _isLive.value = null;

                  try {
                    await context.read<BannerCubit>().toggleBannerActive(
                      widget.banner,
                    );
                    if (mounted) {
                      _isLive.value = !currentState;
                    }
                  } catch (_) {
                    if (mounted) {
                      _isLive.value = currentState;
                    }
                  }
                },
          icon: AnimatedSwitcher(
            duration: const .new(milliseconds: 220),
            transitionBuilder: (child, animation) =>
                FadeTransition(opacity: animation, child: child),
            child: value == null
                ? const SizedBox(
                    key: ValueKey('loading'),
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : value
                ? const FaIcon(
                    FontAwesomeIcons.eye,
                    key: ValueKey('eye'),
                    size: 18,
                  )
                : const FaIcon(
                    FontAwesomeIcons.eyeSlash,
                    key: ValueKey('slash'),
                    size: 18,
                  ),
          ),
          style: IconButton.styleFrom(
            backgroundColor: theme
                .iconColor(context)
                .withValues(
                  alpha: isDark ? 0.2 : 0.12,
                ),
            foregroundColor: theme.adaptiveIconColor(context),
            disabledBackgroundColor: theme
                .iconColor(context)
                .withValues(
                  alpha: isDark ? 0.16 : 0.1,
                ),
            disabledForegroundColor: theme.iconColor(context),
            shape: RoundedRectangleBorder(
              borderRadius: .circular(12),
            ),
            padding: const .symmetric(vertical: 12, horizontal: 14),
          ),
        );
      },
    );
  }
}
