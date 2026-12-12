import 'package:material_ui/material_ui.dart';
import 'package:resto_qr/Core/Utils/app_constants.dart';
import 'package:resto_qr/Core/Utils/app_localiztion.dart';
import 'package:resto_qr/Core/Utils/app_text.dart';
import 'package:resto_qr/Core/Utils/app_theme.dart';
import 'package:resto_qr/Core/Utils/responsive.dart';
import 'package:resto_qr/Core/Widgets/custom_container.dart';
import 'package:resto_qr/Core/Widgets/universal_image.dart';
import 'package:resto_qr/Feature/Menu/Models/item_model.dart';
import 'package:skeletonizer/skeletonizer.dart';

class TopItemTile extends StatelessWidget {
  const TopItemTile({
    super.key,
    required this.rank,
    required this.item,
  });

  final ItemModel item;
  final String rank;

  Color _rankColor(AppConstants constants) {
    final normalized = AppLocalization.toLatinDigits(rank).trim();
    return switch (normalized) {
      '1' => const Color(0xFFF59E0B), // Gold
      '2' => const Color(0xFF94A3B8), // Silver
      '3' => const Color(0xFFD97706), // Bronze
      _ => constants.neonBlue,
    };
  }

  String? _firstValidImage() {
    for (final url in item.imageURL) {
      final trimmed = url.trim();
      if (trimmed.isNotEmpty &&
          trimmed != 'http:' &&
          trimmed != 'http' &&
          (trimmed.startsWith('http') || trimmed.startsWith('assets/'))) {
        return trimmed;
      }
    }
    return null;
  }

  String? _formattedPrice(BuildContext context) {
    final raw = (item.discount != null && item.discount!.trim().isNotEmpty)
        ? item.discount!
        : item.price;
    final parsed = double.tryParse(raw.trim());
    if (parsed == null) return raw.trim().isEmpty ? null : raw.trim();
    return AppLocalization.formatCurrency(parsed, context: context);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalization.of(context);
    final theme = AppTheme();
    final constants = AppConstants();
    final isDark = theme.isDark(context);

    final statusColor = item.isVisible
        ? constants.successColor
        : constants.errorRed;
    final rankColor = _rankColor(constants);
    final imageUrl = _firstValidImage();
    final priceText = _formattedPrice(context);
    final hasDiscount =
        item.discountPercent != null && item.discountPercent!.trim().isNotEmpty;

    final thumbSize = Responsive.w(context, 54, min: 44, max: 64);

    return CustomContainer(
      padding: .all(Responsive.spacing(context, 12)),
      borderRadius: Responsive.radius(context, 16),
      child: Row(
        children: [
          Stack(
            clipBehavior: .none,
            children: [
              Skeleton.leaf(
                child: ClipRRect(
                  borderRadius: .circular(Responsive.radius(context, 12)),
                  child: Container(
                    width: thumbSize,
                    height: thumbSize,
                    color: constants.neonBlue.withValues(
                      alpha: isDark ? 0.16 : 0.1,
                    ),
                    child: imageUrl != null
                        ? UniversalImage(
                            source: imageUrl,
                            width: thumbSize,
                            height: thumbSize,
                            fit: .cover,
                          )
                        : Icon(
                            Icons.restaurant_menu_rounded,
                            color: constants.neonBlue,
                            size: Responsive.icon(context, 24),
                          ),
                  ),
                ),
              ),
              PositionedDirectional(
                top: -6,
                start: -6,
                child: Container(
                  constraints: const BoxConstraints(
                    minWidth: 22,
                    minHeight: 22,
                  ),
                  padding: const .symmetric(horizontal: 5, vertical: 2),
                  decoration: BoxDecoration(
                    color: rankColor,
                    borderRadius: .circular(8),
                    border: .all(
                      color: theme.fillColor(context),
                      width: 2,
                    ),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    rank,
                    style: AppText()
                        .bold14(context, Colors.white)
                        .copyWith(fontSize: 11, height: 1.0),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment: .start,
              mainAxisSize: .min,
              children: [
                Text(
                  item.name,
                  maxLines: 1,
                  overflow: .ellipsis,
                  style: AppText().semiBold16(context),
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 10,
                  runSpacing: 4,
                  crossAxisAlignment: .center,
                  children: [
                    Row(
                      mainAxisSize: .min,
                      spacing: 4,
                      children: [
                        Icon(
                          Icons.visibility_outlined,
                          size: 14,
                          color: theme.secondaryText(context),
                        ),
                        Text(
                          l10n.itemViewsCount(
                            AppLocalization.formatNumber(
                              item.viewsCount,
                              context: context,
                            ),
                          ),
                          style: AppText().smallTag(context),
                        ),
                      ],
                    ),
                    if (priceText != null)
                      Text(
                        priceText,
                        style: AppText()
                            .semiBold14(context, constants.neonBlue)
                            .copyWith(fontSize: 13),
                      ),
                    if (hasDiscount)
                      Container(
                        padding: const .symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF59E0B).withValues(
                            alpha: isDark ? 0.2 : 0.14,
                          ),
                          borderRadius: .circular(6),
                        ),
                        child: Text(
                          '-${item.discountPercent}%',
                          style: AppText()
                              .bold14(context, const Color(0xFFF59E0B))
                              .copyWith(fontSize: 11),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(width: 10),

          Container(
            padding: const .symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: statusColor.withValues(alpha: isDark ? 0.18 : 0.12),
              borderRadius: .circular(20),
            ),
            child: Row(
              mainAxisSize: .min,
              spacing: 5,
              children: [
                Container(
                  width: 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: statusColor,
                    shape: .circle,
                  ),
                ),
                Text(
                  item.isVisible ? l10n.live : l10n.hidden,
                  style: AppText()
                      .semiBold14(context, statusColor)
                      .copyWith(fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
