import 'package:material_ui/material_ui.dart';
import 'package:resto_qr/Core/Entitlement/entitlement_model.dart';
import 'package:resto_qr/Core/Utils/app_constants.dart';
import 'package:resto_qr/Core/Utils/app_localiztion.dart';
import 'package:resto_qr/Core/Utils/app_text.dart';
import 'package:resto_qr/Core/Utils/app_theme.dart';
import 'package:resto_qr/Core/Utils/navigation.dart';
import 'package:resto_qr/Core/Utils/responsive.dart';
import 'package:resto_qr/Feature/Subscription/Repo/subscription_repo.dart';
import 'package:resto_qr/Feature/Subscription/Views/subscriptions_view.dart';

class BillingIssueBanner extends StatelessWidget {
  const BillingIssueBanner({
    super.key,
    required this.entitlement,
  });

  final EntitlementModel entitlement;

  @override
  Widget build(BuildContext context) {
    if (!entitlement.hasPaymentIssue) return const SizedBox.shrink();

    final l10n = AppLocalization.of(context);
    final constants = AppConstants();
    final theme = AppTheme();
    final isDark = theme.isDark(context);
    final accent = entitlement.isOnHold
        ? constants.errorRed
        : const Color(0xFFF59E0B);

    return Container(
      width: .infinity,
      padding: Responsive.cardPadding(context),
      decoration: BoxDecoration(
        color: accent.withValues(alpha: isDark ? 0.14 : 0.08),
        borderRadius: .circular(Responsive.tileRadius(context)),
        border: .all(
          color: accent.withValues(alpha: isDark ? 0.45 : 0.35),
          width: 1.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: .start,
        spacing: Responsive.gapSm(context),
        children: [
          Row(
            spacing: Responsive.gapSm(context),
            children: [
              Icon(
                Icons.warning_amber_rounded,
                color: accent,
                size: Responsive.iconMd(context),
              ),
              Expanded(
                child: Text(
                  l10n.paymentIssueBannerTitle,
                  style: AppText().semiBold14(context, accent),
                ),
              ),
            ],
          ),
          Text(
            entitlement.isOnHold
                ? l10n.paymentIssueBannerHold
                : l10n.paymentIssueBannerGrace,
            style: AppText()
                .caption(context)
                .copyWith(color: theme.primaryText(context), height: 1.4),
          ),
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: TextButton.icon(
              onPressed: () =>
                  SubscriptionRepo().openGooglePlaySubscriptions(),
              icon: Icon(
                Icons.open_in_new_rounded,
                size: Responsive.iconSm(context),
                color: accent,
              ),
              label: Text(
                l10n.updatePaymentMethod,
                style: AppText().semiBold14(context, accent),
              ),
              style: TextButton.styleFrom(
                padding: const .symmetric(horizontal: 10, vertical: 6),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class FreePromoLaunchBanner extends StatelessWidget {
  const FreePromoLaunchBanner({
    super.key,
    required this.entitlement,
    this.onDismiss,
  });

  final EntitlementModel entitlement;
  final VoidCallback? onDismiss;

  @override
  Widget build(BuildContext context) {
    final endsAt = entitlement.freePromoEndsAt;
    if (!entitlement.isFreePromo ||
        !entitlement.showFreePromoBanner ||
        endsAt == null) {
      return const SizedBox.shrink();
    }

    final l10n = AppLocalization.of(context);
    final constants = AppConstants();
    final theme = AppTheme();
    final isDark = theme.isDark(context);
    final accent = constants.successColor;
    final formattedDate = AppLocalization.formatDate(endsAt, context: context);

    return InkWell(
      onTap: () => Navigation().push(context, const SubscriptionsView()),
      borderRadius: .circular(Responsive.tileRadius(context)),
      child: Container(
        width: .infinity,
        padding: Responsive.cardPadding(context),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              accent.withValues(alpha: isDark ? 0.18 : 0.10),
              constants.neonBlue.withValues(alpha: isDark ? 0.14 : 0.08),
            ],
          ),
          borderRadius: .circular(Responsive.tileRadius(context)),
          border: .all(
            color: accent.withValues(alpha: isDark ? 0.42 : 0.30),
            width: 1.4,
          ),
        ),
        child: Row(
          crossAxisAlignment: .center,
          spacing: Responsive.gapMd(context),
          children: [
            Container(
              padding: Responsive.iconBoxPadding(context),
              decoration: BoxDecoration(
                color: accent.withValues(alpha: isDark ? 0.22 : 0.15),
                borderRadius: .circular(Responsive.smRadius(context)),
              ),
              child: Icon(
                Icons.celebration_rounded,
                color: accent,
                size: Responsive.iconMd(context),
              ),
            ),
            Expanded(
              child: Text(
                l10n.freePromoBannerMessage(formattedDate),
                style: AppText().regular12(context).copyWith(
                  color: theme.primaryText(context),
                  fontWeight: .w500,
                  height: 1.35,
                ),
              ),
            ),
            if (onDismiss != null)
              IconButton(
                onPressed: onDismiss,
                padding: .zero,
                constraints: const BoxConstraints(),
                visualDensity: VisualDensity.compact,
                icon: Icon(
                  Icons.close_rounded,
                  size: Responsive.iconSm(context),
                  color: theme.secondaryText(context),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
