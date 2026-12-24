import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:resto_qr/Core/Dialogs/dialog_cancel_button.dart';
import 'package:resto_qr/Core/Entitlement/entitlement_cubit.dart';
import 'package:resto_qr/Core/Entitlement/entitlement_model.dart';
import 'package:resto_qr/Core/Utils/app_constants.dart';
import 'package:resto_qr/Core/Utils/app_localiztion.dart';
import 'package:resto_qr/Core/Utils/app_text.dart';
import 'package:resto_qr/Core/Utils/app_theme.dart';
import 'package:resto_qr/Core/Utils/navigation.dart';
import 'package:resto_qr/Core/Utils/responsive.dart';
import 'package:resto_qr/Core/Widgets/custom_dialog.dart';
import 'package:resto_qr/Feature/Subscription/Repo/subscription_repo.dart';
import 'package:resto_qr/Feature/Subscription/Views/subscriptions_view.dart';

class LockedFeatureDialog extends StatelessWidget {
  const LockedFeatureDialog({
    super.key,
    required this.featureName,
    this.limitValue,
    this.isOfflineStale = false,
  });

  final String featureName;
  final int? limitValue;
  final bool isOfflineStale;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalization.of(context);
    final theme = AppTheme();
    final constants = AppConstants();
    final isDark = theme.isDark(context);
    final ent = context.read<EntitlementCubit>().current;

    final isExpiredOrHold = ent.isExpired || ent.isOnHold;
    final accent = ent.isOnHold
        ? constants.errorRed
        : ent.isExpired
        ? const Color(0xFFF59E0B)
        : constants.neonBlue;

    final primaryLabel = isExpiredOrHold ? l10n.renewPlan : l10n.viewPlans;
    final reasonMessage = _resolveReason(context, ent);

    return CustomDialog(
      padding: .zero,
      child: Column(
        mainAxisSize: .min,
        children: [
          Container(
            width: .infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: .topCenter,
                end: .bottomCenter,
                colors: [
                  accent.withValues(alpha: isDark ? 0.16 : 0.08),
                  accent.withValues(alpha: 0.0),
                ],
              ),
            ),
            child: Stack(
              alignment: .topCenter,
              children: [
                SizedBox(
                  width: .infinity,
                  child: Padding(
                    padding: const .fromLTRB(24, 28, 24, 20),
                    child: Column(
                      mainAxisSize: .min,
                      crossAxisAlignment: .center,
                      children: [
                        Container(
                          width: Responsive.w(context, 74, min: 60, max: 82),
                          height: Responsive.w(context, 74, min: 60, max: 82),
                          alignment: .center,
                          decoration: BoxDecoration(
                            shape: .circle,
                            color: accent.withValues(
                              alpha: isDark ? 0.12 : 0.08,
                            ),
                          ),
                          child: Container(
                            width: Responsive.w(context, 54, min: 44, max: 62),
                            height: Responsive.w(context, 54, min: 44, max: 62),
                            alignment: .center,
                            decoration: BoxDecoration(
                              shape: .circle,
                              gradient: LinearGradient(
                                begin: .topLeft,
                                end: .bottomRight,
                                colors: [
                                  accent.withValues(
                                    alpha: isDark ? 0.28 : 0.18,
                                  ),
                                  accent.withValues(
                                    alpha: isDark ? 0.14 : 0.09,
                                  ),
                                ],
                              ),
                              border: .all(
                                color: accent.withValues(
                                  alpha: isDark ? 0.45 : 0.28,
                                ),
                                width: 1.2,
                              ),
                            ),
                            child: Icon(
                              Icons.lock_rounded,
                              size: Responsive.icon(
                                context,
                                26,
                                min: 22,
                                max: 30,
                              ),
                              color: accent,
                            ),
                          ),
                        ),
                        SizedBox(height: Responsive.gapLg(context)),
                        Text(
                          l10n.featureLockedTitle(featureName),
                          textAlign: .center,
                          style: AppText().bold20(context),
                        ),
                        SizedBox(height: Responsive.gapSm(context)),
                        Text(
                          reasonMessage,
                          textAlign: .center,
                          style: AppText()
                              .regular14(context, theme.secondaryText(context))
                              .copyWith(height: 1.45),
                        ),
                      ],
                    ),
                  ),
                ),
                PositionedDirectional(
                  top: 8,
                  end: 8,
                  child: IconButton(
                    onPressed: () => Navigation().pop(context),
                    icon: Icon(
                      Icons.close_rounded,
                      size: Responsive.iconMd(context),
                      color: theme.secondaryText(context),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Divider(
            height: 1,
            thickness: 1,
            color: theme.borderColor(context),
          ),
          Padding(
            padding: const .fromLTRB(20, 16, 20, 20),
            child: Column(
              mainAxisSize: .min,
              spacing: Responsive.gapSm(context),
              children: [
                if (ent.isOnHold)
                  SizedBox(
                    width: .infinity,
                    child: OutlinedButton.icon(
                      onPressed: () {
                        Navigation().pop(context);
                        SubscriptionRepo().openGooglePlaySubscriptions();
                      },
                      icon: Icon(
                        Icons.open_in_new_rounded,
                        size: Responsive.iconSm(context),
                      ),
                      label: Text(
                        l10n.updatePaymentMethod,
                        maxLines: 1,
                        overflow: .ellipsis,
                        style: AppText().semiBold14(context, accent),
                      ),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: accent,
                        side: BorderSide(color: accent, width: 1.4),
                        padding: const .symmetric(horizontal: 14, vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: .circular(
                            Responsive.tileRadius(context),
                          ),
                        ),
                      ),
                    ),
                  ),
                Row(
                  spacing: Responsive.gapMd(context),
                  children: [
                    Expanded(
                      child: DialogCancelButton(
                        label: l10n.notNow,
                        onPressed: () => Navigation().pop(context),
                      ),
                    ),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {
                          Navigation().pop(context);
                          Navigation().push(
                            context,
                            const SubscriptionsView(),
                          );
                        },
                        icon: Icon(
                          Icons.workspace_premium_rounded,
                          size: Responsive.iconSm(context),
                        ),
                        label: Text(
                          primaryLabel,
                          maxLines: 1,
                          overflow: .ellipsis,
                          style: AppText().semiBold14(context, Colors.white),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: constants.neonBlue,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: const .symmetric(
                            horizontal: 14,
                            vertical: 12,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: .circular(
                              Responsive.tileRadius(context),
                            ),
                          ),
                        ),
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

  String _resolveReason(BuildContext context, EntitlementModel ent) {
    final l10n = AppLocalization.of(context);
    if (isOfflineStale) {
      return l10n.offlineProMutationBlocked;
    }
    if (ent.isOnHold) {
      return l10n.featureLockedOnHold(featureName);
    }
    if (limitValue != null) {
      final limitStr = AppLocalization.formatNumber(
        limitValue!,
        context: context,
      );
      if (ent.isExpired && ent.lastSubEndedAt != null) {
        final dateStr = AppLocalization.formatDate(
          ent.lastSubEndedAt!,
          context: context,
        );
        return l10n.featureLockedLimitExpired(dateStr, limitStr, featureName);
      }
      return l10n.featureLockedLimitReached(limitStr, featureName);
    }
    if (ent.isExpired) {
      if (ent.lastSubEndedAt != null) {
        final dateStr = AppLocalization.formatDate(
          ent.lastSubEndedAt!,
          context: context,
        );
        return l10n.featureLockedExpiredWithDate(dateStr, featureName);
      }
      return l10n.featureLockedExpired(featureName);
    }
    return l10n.featureLockedNotSubscribed(featureName);
  }
}
