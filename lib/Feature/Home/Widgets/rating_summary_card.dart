import 'package:material_ui/material_ui.dart';
import 'package:resto_qr/Core/Utils/app_localiztion.dart';
import 'package:resto_qr/Core/Utils/app_text.dart';
import 'package:resto_qr/Core/Utils/app_theme.dart';
import 'package:resto_qr/Core/Utils/responsive.dart';
import 'package:resto_qr/Core/Widgets/custom_container.dart';
import 'package:resto_qr/Feature/Home/Models/review_model.dart';
import 'package:resto_qr/Feature/Home/Widgets/rating_stars_row.dart';

class RatingSummaryCard extends StatelessWidget {
  const RatingSummaryCard({
    super.key,
    required this.summary,
  });

  final RatingSummaryModel summary;

  static const Color _starGold = Color(0xFFF59E0B);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalization.of(context);
    final isDark = AppTheme().isDark(context);
    final formattedRating = AppLocalization.formatNumber(
      summary.averageRating,
      context: context,
      decimalDigits: 1,
    );
    final formattedMax = AppLocalization.formatNumber(5, context: context);
    final formattedCount = AppLocalization.formatNumber(
      summary.totalReviews,
      context: context,
    );

    final starBoxSize = Responsive.w(context, 54, min: 44, max: 62);

    return CustomContainer(
      padding: .all(Responsive.spacing(context, 15)),
      borderRadius: Responsive.radius(context, 16),
      child: Row(
        children: [
          Container(
            width: starBoxSize,
            height: starBoxSize,
            decoration: BoxDecoration(
              color: _starGold.withValues(alpha: isDark ? 0.16 : 0.12),
              borderRadius: .circular(Responsive.radius(context, 14)),
            ),
            child: Icon(
              Icons.star_rounded,
              color: _starGold,
              size: Responsive.icon(context, 28),
            ),
          ),
          SizedBox(width: Responsive.spacing(context, 12)),
          Expanded(
            child: Column(
              crossAxisAlignment: .start,
              mainAxisSize: .min,
              children: [
                Wrap(
                  crossAxisAlignment: .end,
                  spacing: 6,
                  runSpacing: 2,
                  children: [
                    Text(
                      formattedRating,
                      style: AppText().bold28(context).copyWith(height: 1.05),
                    ),
                    Padding(
                      padding: const .only(bottom: 2),
                      child: Text(
                        l10n.outOfFive(formattedMax),
                        style: AppText().caption(context),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  l10n.basedOnReviews(formattedCount),
                  maxLines: 1,
                  overflow: .ellipsis,
                  style: AppText().smallTag(context),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          RatingStarsRow(
            rating: summary.averageRating,
            size: Responsive.icon(context, 17, min: 14, max: 20),
          ),
        ],
      ),
    );
  }
}
