import 'package:material_ui/material_ui.dart';
import 'package:resto_qr/Core/Entitlement/entitlement_model.dart';
import 'package:resto_qr/Core/Utils/app_constants.dart';
import 'package:resto_qr/Core/Utils/app_localiztion.dart';
import 'package:resto_qr/Core/Utils/app_text.dart';
import 'package:resto_qr/Core/Utils/app_theme.dart';
import 'package:resto_qr/Core/Utils/responsive.dart';
import 'package:resto_qr/Core/Widgets/custom_container.dart';
import 'package:resto_qr/Feature/Subscription/Models/subscription_plan_model.dart';

class PlanCard extends StatelessWidget {
  const PlanCard({
    super.key,
    required this.offer,
    required this.isPurchasing,
    required this.isAnyPurchasing,
    required this.isPlanSwitch,
    required this.onSelect,
  });

  final PlanOfferModel offer;
  final bool isPurchasing;
  final bool isAnyPurchasing;
  final bool isPlanSwitch;
  final VoidCallback onSelect;

  static const _displayFeatures = [
    AppFeature.analyticsDetails,
    AppFeature.customerReviews,
    AppFeature.websiteTheme,
    AppFeature.promotionalBanners,
    AppFeature.bundleOffers,
    AppFeature.itemDiscounts,
    AppFeature.qrPrintPdf,
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalization.of(context);
    final theme = AppTheme();
    final constants = AppConstants();
    final isDark = theme.isDark(context);

    final isHighlighted = offer.isYearly || offer.isCurrentPlan;
    final highlightColor = offer.isCurrentPlan
        ? constants.successColor
        : constants.neonBlue;

    final includedFeatures = _displayFeatures
        .where((f) => offer.plan.enabledFeatures.contains(f.key))
        .toList();

    final canBuy =
        !offer.isCurrentPlan && offer.storeOffer != null && !isAnyPurchasing;

    return CustomContainer(
      padding: Responsive.cardPadding(context),
      borderColor: isHighlighted
          ? highlightColor.withValues(alpha: isDark ? 0.65 : 0.5)
          : theme.borderColor(context),
      child: Column(
        crossAxisAlignment: .start,
        spacing: Responsive.gapMd(context),
        children: [
          Row(
            crossAxisAlignment: .start,
            spacing: Responsive.gapSm(context),
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: .start,
                  spacing: Responsive.gapXs(context),
                  children: [
                    Text(
                      offer.plan.displayName,
                      style: AppText().bold18(context),
                    ),
                    if (offer.plan.description != null &&
                        offer.plan.description!.trim().isNotEmpty)
                      Text(
                        offer.plan.description!,
                        style: AppText().caption(context),
                      ),
                  ],
                ),
              ),
              if (offer.isCurrentPlan)
                _Pill(
                  label: l10n.currentPlanBadge,
                  color: constants.successColor,
                )
              else if (offer.isYearly)
                _Pill(
                  label: l10n.bestValue,
                  color: constants.neonBlue,
                ),
            ],
          ),

          Row(
            crossAxisAlignment: .baseline,
            textBaseline: TextBaseline.alphabetic,
            spacing: Responsive.gapSm(context),
            children: [
              Text(
                offer.formattedPrice ?? '—',
                style: AppText()
                    .bold20(context)
                    .copyWith(color: constants.neonBlue),
              ),
              if (offer.hasFreeTrial)
                _Pill(
                  label: l10n.freeTrialAvailable,
                  color: const Color(0xFF8B5CF6),
                ),
            ],
          ),

          if (includedFeatures.isNotEmpty) ...[
            Divider(
              height: 1,
              thickness: 1,
              color: theme.borderColor(context),
            ),
            Column(
              crossAxisAlignment: .start,
              spacing: Responsive.gapSm(context),
              children: [
                for (final feature in includedFeatures)
                  Row(
                    spacing: Responsive.gapSm(context),
                    children: [
                      Icon(
                        Icons.check_circle_rounded,
                        size: Responsive.iconSm(context),
                        color: constants.successColor,
                      ),
                      Expanded(
                        child: Text(
                          feature.localizedName(context),
                          style: AppText().regular14(context),
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ],

          SizedBox(
            width: .infinity,
            child: ElevatedButton(
              onPressed: canBuy ? onSelect : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: offer.isCurrentPlan
                    ? constants.successColor.withValues(alpha: 0.15)
                    : constants.neonBlue,
                disabledBackgroundColor: offer.isCurrentPlan
                    ? constants.successColor.withValues(alpha: 0.15)
                    : theme.borderColor(context),
                foregroundColor: offer.isCurrentPlan
                    ? constants.successColor
                    : Colors.white,
                disabledForegroundColor: offer.isCurrentPlan
                    ? constants.successColor
                    : theme.secondaryText(context),
                elevation: 0,
                padding: const .symmetric(horizontal: 16, vertical: 13),
                shape: RoundedRectangleBorder(
                  borderRadius: .circular(Responsive.tileRadius(context)),
                ),
              ),
              child: isPurchasing
                  ? SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.2,
                        color: Colors.white,
                      ),
                    )
                  : Text(
                      offer.isCurrentPlan
                          ? l10n.currentPlanBadge
                          : isPlanSwitch
                          ? l10n.switchPlan
                          : l10n.subscribeNow,
                      style: AppText().semiBold14(
                        context,
                        offer.isCurrentPlan
                            ? constants.successColor
                            : canBuy
                            ? Colors.white
                            : theme.secondaryText(context),
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final isDark = AppTheme().isDark(context);
    return Container(
      padding: const .symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: isDark ? 0.2 : 0.12),
        borderRadius: .circular(999),
        border: .all(
          color: color.withValues(alpha: isDark ? 0.45 : 0.3),
        ),
      ),
      child: Text(
        label,
        style: AppText()
            .smallTag(context)
            .copyWith(color: color, fontWeight: .w600),
      ),
    );
  }
}
