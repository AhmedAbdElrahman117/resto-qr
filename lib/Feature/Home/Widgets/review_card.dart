import 'package:material_ui/material_ui.dart';
import 'package:resto_qr/Core/Utils/app_constants.dart';
import 'package:resto_qr/Core/Utils/app_text.dart';
import 'package:resto_qr/Core/Utils/app_theme.dart';
import 'package:resto_qr/Core/Utils/responsive.dart';
import 'package:resto_qr/Core/Widgets/custom_container.dart';
import 'package:resto_qr/Feature/Home/Models/review_model.dart';
import 'package:resto_qr/Feature/Home/Widgets/rating_stars_row.dart';
import 'package:url_launcher/url_launcher.dart';

class ReviewCard extends StatelessWidget {
  const ReviewCard({
    super.key,
    required this.review,
  });

  final ReviewModel review;

  Future<void> _callPhone(String phone) async {
    final cleaned = phone.replaceAll(RegExp(r'[^\d+]'), '');
    if (cleaned.isEmpty) return;
    try {
      await launchUrl(Uri(scheme: 'tel', path: cleaned));
    } catch (_) {}
  }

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
    final phoneText = review.userPhone?.trim() ?? '';

    return CustomContainer(
      padding: .all(Responsive.spacing(context, 15)),
      borderRadius: Responsive.radius(context, 16),
      child: Column(
        crossAxisAlignment: .start,
        mainAxisSize: .min,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: Responsive.w(context, 20, min: 17, max: 24),
                backgroundColor: avatarBg,
                child: Text(
                  review.initialsFor(context),
                  style: AppText().semiBold14(context, avatarFg),
                ),
              ),
              SizedBox(width: Responsive.spacing(context, 12)),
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
                size: Responsive.icon(context, 16, min: 13, max: 19),
              ),
            ],
          ),
          if (phoneText.isNotEmpty) ...[
            const SizedBox(height: 10),
            Material(
              color: neonBlue.withValues(alpha: isDark ? 0.14 : 0.08),
              shape: RoundedRectangleBorder(
                borderRadius: .circular(10),
                side: BorderSide(
                  color: neonBlue.withValues(alpha: isDark ? 0.28 : 0.18),
                ),
              ),
              clipBehavior: .antiAlias,
              child: InkWell(
                onTap: () => _callPhone(phoneText),
                child: Padding(
                  padding: const .symmetric(horizontal: 10, vertical: 6),
                  child: Row(
                    mainAxisSize: .min,
                    children: [
                      Icon(
                        Icons.phone_outlined,
                        size: 14,
                        color: neonBlue,
                      ),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Directionality(
                          textDirection: .ltr,
                          child: Text(
                            phoneText,
                            maxLines: 1,
                            overflow: .ellipsis,
                            style: AppText()
                                .regular12(context, neonBlue)
                                .copyWith(fontWeight: FontWeight.w600),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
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
