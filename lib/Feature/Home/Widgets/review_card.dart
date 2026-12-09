import 'package:material_ui/material_ui.dart';
import 'package:resto_qr/Core/Utils/app_constants.dart';
import 'package:resto_qr/Core/Utils/app_text.dart';
import 'package:resto_qr/Core/Utils/app_theme.dart';
import 'package:resto_qr/Core/Widgets/custom_container.dart';
import 'package:resto_qr/Feature/Home/Models/review_model.dart';
import 'package:resto_qr/Feature/Home/Widgets/rating_stars_row.dart';

class ReviewCard extends StatelessWidget {
  const ReviewCard({
    super.key,
    required this.review,
  });

  final ReviewModel review;

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme();
    final isDark = theme.isDark(context);
    final neonBlue = AppConstants().neonBlue;

    final avatarBg = review.useBrandAvatar
        ? neonBlue.withValues(alpha: isDark ? 0.2 : 0.12)
        : theme.borderColor(context).withValues(alpha: isDark ? 0.65 : 0.55);
    final avatarFg = review.useBrandAvatar
        ? neonBlue
        : theme.primaryText(context);
    final timeText = review.formatRelativeTime(context);

    return CustomContainer(
      padding: const .all(16),
      borderRadius: 16,
      child: Column(
        crossAxisAlignment: .start,
        mainAxisSize: .min,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: avatarBg,
                child: Text(
                  review.initialsFor(context),
                  style: AppText().semiBold14(context, avatarFg),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: .start,
                  mainAxisSize: .min,
                  children: [
                    Text(
                      review.displayName(context),
                      maxLines: 1,
                      overflow: .ellipsis,
                      style: AppText().semiBold16(context),
                    ),
                    if (timeText.isNotEmpty) ...[
                      const SizedBox(height: 2),
                      Text(
                        timeText,
                        maxLines: 1,
                        overflow: .ellipsis,
                        style: AppText().smallTag(context),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 8),
              RatingStarsRow(
                rating: review.rating.toDouble(),
                size: 16,
              ),
            ],
          ),
          if (review.comment.trim().isNotEmpty) ...[
            const SizedBox(height: 12),
            Text(
              review.comment,
              style: AppText()
                  .regular14(context, theme.secondaryText(context))
                  .copyWith(height: 1.45),
            ),
          ],
        ],
      ),
    );
  }
}
