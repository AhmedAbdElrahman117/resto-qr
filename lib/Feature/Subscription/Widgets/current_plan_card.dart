import 'package:material_ui/material_ui.dart';
import 'package:resto_qr/Core/Entitlement/entitlement_model.dart';
import 'package:resto_qr/Core/Utils/app_constants.dart';
import 'package:resto_qr/Core/Utils/app_localiztion.dart';
import 'package:resto_qr/Core/Utils/app_text.dart';
import 'package:resto_qr/Core/Utils/app_theme.dart';
import 'package:resto_qr/Core/Utils/responsive.dart';
import 'package:resto_qr/Core/Widgets/custom_container.dart';
import 'package:resto_qr/Feature/Subscription/Widgets/billing_issue_banner.dart';
import 'package:resto_qr/Feature/Subscription/Widgets/plan_badge.dart';

class CurrentPlanCard extends StatelessWidget {
  const CurrentPlanCard({
    super.key,
    required this.entitlement,
  });

  final EntitlementModel entitlement;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalization.of(context);
    final theme = AppTheme();
    final constants = AppConstants();
    final isDark = theme.isDark(context);

    final accent = switch (entitlement.badgeType) {
      PlanBadgeType.pro => constants.neonBlue,
      PlanBadgeType.proTrial => const Color(0xFF8B5CF6),
      PlanBadgeType.freeLaunch => constants.successColor,
      PlanBadgeType.paymentIssue => constants.errorRed,
      PlanBadgeType.expired => const Color(0xFFF59E0B),
      PlanBadgeType.free => theme.secondaryText(context),
    };

    return CustomContainer(
      padding: Responsive.cardPadding(context),
      borderColor: entitlement.isProTier || entitlement.hasPaymentIssue
          ? accent.withValues(alpha: isDark ? 0.5 : 0.35)
          : theme.borderColor(context),
      child: Column(
        crossAxisAlignment: .start,
        spacing: Responsive.gapMd(context),
        children: [
          Row(
            mainAxisAlignment: .spaceBetween,
            crossAxisAlignment: .center,
            spacing: Responsive.gapSm(context),
            children: [
              Text(
                l10n.currentPlan,
                style: AppText().caption(context),
              ),
              Flexible(
                child: PlanBadge(entitlement: entitlement),
              ),
            ],
          ),
          Row(
            spacing: Responsive.gapMd(context),
            children: [
              Container(
                padding: Responsive.iconBoxPadding(context),
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: isDark ? 0.18 : 0.12),
                  borderRadius: .circular(Responsive.tileRadius(context)),
                ),
                child: Icon(
                  entitlement.isProTier
                      ? Icons.workspace_premium_rounded
                      : Icons.layers_outlined,
                  color: accent,
                  size: Responsive.iconLg(context),
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: .start,
                  spacing: Responsive.gapXs(context),
                  children: [
                    Text(
                      _planHeadline(context, entitlement),
                      style: AppText().bold18(context),
                      maxLines: 1,
                      overflow: .ellipsis,
                    ),
                    Row(
                      spacing: Responsive.w(context, 6, min: 4, max: 8),
                      children: [
                        Icon(
                          Icons.event_rounded,
                          size: Responsive.icon(context, 14, min: 13, max: 16),
                          color: entitlement.hasPaymentIssue ||
                                  entitlement.isExpired
                              ? accent
                              : theme.secondaryText(context),
                        ),
                        Expanded(
                          child: Text(
                            entitlement.statusSubtitle(context),
                            style: AppText().regular12(context).copyWith(
                              color: entitlement.hasPaymentIssue ||
                                      entitlement.isExpired
                                  ? accent
                                  : theme.secondaryText(context),
                              fontWeight: entitlement.hasPaymentIssue ||
                                      entitlement.isExpired
                                  ? .w600
                                  : .w400,
                            ),
                            maxLines: 2,
                            overflow: .ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (entitlement.hasPaymentIssue)
            BillingIssueBanner(entitlement: entitlement),
        ],
      ),
    );
  }

  String _planHeadline(BuildContext context, EntitlementModel ent) {
    final l10n = AppLocalization.of(context);
    if (ent.isSubscribed) {
      return 'RestoQR ${ent.badgeLabel(context)}';
    }
    if (ent.isFreePromo) {
      return l10n.planBadgeFreeLaunch;
    }
    return l10n.planBadgeFree;
  }
}
