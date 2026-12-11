import 'package:material_ui/material_ui.dart';
import 'package:resto_qr/Core/Utils/app_constants.dart';
import 'package:resto_qr/Core/Utils/app_localiztion.dart';
import 'package:resto_qr/Core/Utils/app_text.dart';
import 'package:resto_qr/Core/Utils/app_theme.dart';
import 'package:resto_qr/Core/Utils/responsive.dart';
import 'package:resto_qr/Core/Widgets/custom_container.dart';
import 'package:resto_qr/Feature/Home/Models/review_model.dart';
import 'package:resto_qr/Feature/Home/Widgets/rating_stars_row.dart';

class RatingDistributionCard extends StatelessWidget {
  const RatingDistributionCard({
    super.key,
    required this.summary,
  });

  final RatingSummaryModel summary;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalization.of(context);
    final theme = AppTheme();
    final isDark = theme.isDark(context);
    final neonBlue = AppConstants().neonBlue;
    final trackColor = theme.borderColor(context).withValues(
      alpha: isDark ? 0.5 : 0.65,
    );

    final formattedAvg = AppLocalization.formatNumber(
      summary.averageRating,
      context: context,
      decimalDigits: 1,
    );
    final formattedMax = AppLocalization.formatNumber(5, context: context);
    final formattedTotal = AppLocalization.formatNumber(
      summary.totalReviews,
      context: context,
    );

    return CustomContainer(
      padding: .all(Responsive.spacing(context, 18)),
      borderRadius: Responsive.radius(context, 16),
      child: Column(
        crossAxisAlignment: .start,
        mainAxisSize: .min,
        children: [
          Row(
            crossAxisAlignment: .baseline,
            textBaseline: .alphabetic,
            children: [
              Text(
                formattedAvg,
                style: AppText().bold32(context).copyWith(height: 1.05),
              ),
              const SizedBox(width: 4),
              Text(
                '/$formattedMax',
                style: AppText().regular16(context, theme.secondaryText(context)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          RatingStarsRow(
            rating: summary.averageRating,
            size: Responsive.icon(context, 20, min: 16, max: 24),
            spacing: Responsive.spacing(context, 4),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.basedOnReviews(formattedTotal),
            style: AppText().smallTag(context),
          ),
          const SizedBox(height: 18),
          for (var star = 5; star >= 1; star--) ...[
            _DistributionRow(
              star: star,
              fraction: summary.fractionForStar(star),
              trackColor: trackColor,
              fillColor: neonBlue,
            ),
            if (star > 1) const SizedBox(height: 8),
          ],
        ],
      ),
    );
  }
}

class _DistributionRow extends StatelessWidget {
  const _DistributionRow({
    required this.star,
    required this.fraction,
    required this.trackColor,
    required this.fillColor,
  });

  final int star;
  final double fraction;
  final Color trackColor;
  final Color fillColor;

  @override
  Widget build(BuildContext context) {
    final starLabel = AppLocalization.formatNumber(star, context: context);
    final percentLabel = AppLocalization.formatPercent(
      fraction,
      context: context,
    );

    return Row(
      children: [
        SizedBox(
          width: 30,
          child: Row(
            mainAxisSize: .min,
            children: [
              Text(
                starLabel,
                style: AppText().semiBold14(context),
              ),
              const SizedBox(width: 2),
              Icon(
                Icons.star_rounded,
                size: 13,
                color: AppTheme().primaryText(context),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: ClipRRect(
            borderRadius: .circular(99),
            child: LinearProgressIndicator(
              value: fraction,
              minHeight: 7,
              backgroundColor: trackColor,
              valueColor: AlwaysStoppedAnimation<Color>(fillColor),
            ),
          ),
        ),
        const SizedBox(width: 12),
        SizedBox(
          width: 40,
          child: Text(
            percentLabel,
            textAlign: .end,
            style: AppText().smallTag(context),
          ),
        ),
      ],
    );
  }
}
