import 'package:material_ui/material_ui.dart';
import 'package:resto_qr/Core/Entitlement/entitlement_model.dart';
import 'package:resto_qr/Core/Utils/app_constants.dart';
import 'package:resto_qr/Core/Utils/app_text.dart';
import 'package:resto_qr/Core/Utils/app_theme.dart';
import 'package:resto_qr/Core/Utils/responsive.dart';

class PlanBadge extends StatelessWidget {
  const PlanBadge({
    super.key,
    required this.entitlement,
    this.compact = false,
  });

  final EntitlementModel entitlement;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme();
    final isDark = theme.isDark(context);
    final (color, icon) = _resolveStyle(context, entitlement.badgeType);

    return Container(
      padding: .symmetric(
        horizontal: compact
            ? Responsive.w(context, 8, min: 6, max: 12)
            : Responsive.w(context, 10, min: 8, max: 14),
        vertical: compact
            ? Responsive.h(context, 3, min: 2, max: 5)
            : Responsive.h(context, 5, min: 4, max: 7),
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: isDark ? 0.18 : 0.11),
        borderRadius: .circular(999),
        border: .all(
          color: color.withValues(alpha: isDark ? 0.45 : 0.3),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: .min,
        children: [
          Icon(
            icon,
            size: compact
                ? Responsive.icon(context, 12, min: 11, max: 14)
                : Responsive.icon(context, 14, min: 13, max: 16),
            color: color,
          ),
          SizedBox(width: Responsive.w(context, 4, min: 3, max: 6)),
          Flexible(
            child: Text(
              entitlement.badgeLabel(context),
              maxLines: 1,
              overflow: .ellipsis,
              style: AppText()
                  .smallTag(context)
                  .copyWith(color: color, fontWeight: .w600),
            ),
          ),
        ],
      ),
    );
  }

  (Color, IconData) _resolveStyle(BuildContext context, PlanBadgeType type) {
    final constants = AppConstants();
    final theme = AppTheme();
    return switch (type) {
      PlanBadgeType.pro => (constants.neonBlue, Icons.workspace_premium_rounded),
      PlanBadgeType.proTrial => (
        const Color(0xFF8B5CF6),
        Icons.auto_awesome_rounded,
      ),
      PlanBadgeType.freeLaunch => (
        constants.successColor,
        Icons.celebration_rounded,
      ),
      PlanBadgeType.paymentIssue => (
        constants.errorRed,
        Icons.warning_amber_rounded,
      ),
      PlanBadgeType.expired => (
        const Color(0xFFF59E0B),
        Icons.schedule_rounded,
      ),
      PlanBadgeType.free => (
        theme.secondaryText(context),
        Icons.layers_outlined,
      ),
    };
  }
}
