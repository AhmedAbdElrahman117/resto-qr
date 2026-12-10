import 'package:material_ui/material_ui.dart';
import 'package:resto_qr/Core/Utils/app_localiztion.dart';

class ReviewModel {
  const ReviewModel({
    required this.id,
    required this.reviewerName,
    this.userPhone,
    required this.rating,
    required this.comment,
    this.createdAt,
    this.timeLabel = '',
    this.useBrandAvatar = false,
  });

  final String id;
  final String reviewerName;
  final String? userPhone;
  final int rating;
  final String comment;
  final DateTime? createdAt;
  final String timeLabel;
  final bool useBrandAvatar;

  factory ReviewModel.fromMap(Map<String, dynamic> map, {int index = 0}) {
    final rawName = (map['user_name'] as String?)?.trim() ?? '';
    final rawPhone = (map['user_phone'] as String?)?.trim();
    final rawRating = map['rating'];
    final parsedRating = rawRating is num
        ? rawRating.toInt().clamp(1, 5)
        : int.tryParse(rawRating?.toString() ?? '')?.clamp(1, 5) ?? 5;
    final rawCreatedAt = map['created_at']?.toString();
    final parsedDate = rawCreatedAt != null
        ? DateTime.tryParse(rawCreatedAt)
        : null;

    return ReviewModel(
      id: (map['id'] ?? '').toString(),
      reviewerName: rawName,
      userPhone: (rawPhone != null && rawPhone.isNotEmpty) ? rawPhone : null,
      rating: parsedRating,
      comment: (map['comment'] as String?)?.trim() ?? '',
      createdAt: parsedDate,
      useBrandAvatar: index.isEven,
    );
  }

  String displayName(BuildContext context) {
    final trimmed = reviewerName.trim();
    if (trimmed.isNotEmpty) return trimmed;
    return AppLocalization.of(context).anonymousCustomer;
  }

  String initialsFor(BuildContext context) {
    final parts = displayName(context)
        .split(RegExp(r'\s+'))
        .where((p) => p.isNotEmpty)
        .toList();
    if (parts.isEmpty) return '?';
    if (parts.length == 1) {
      return String.fromCharCodes(parts.first.runes.take(2)).toUpperCase();
    }
    return '${String.fromCharCode(parts.first.runes.first)}'
            '${String.fromCharCode(parts[1].runes.first)}'
        .toUpperCase();
  }

  String formatRelativeTime(BuildContext context) {
    if (createdAt == null) {
      return timeLabel;
    }
    final l10n = AppLocalization.of(context);
    final local = createdAt!.toLocal();
    final now = DateTime.now();
    final diff = now.difference(local);

    if (diff.inMinutes < 1) {
      return l10n.justNow;
    }
    if (diff.inHours < 1) {
      return l10n.minutesAgo(
        AppLocalization.formatNumber(diff.inMinutes, context: context),
      );
    }
    if (diff.inHours < 24) {
      return l10n.hoursAgo(
        AppLocalization.formatNumber(diff.inHours, context: context),
      );
    }
    if (diff.inDays == 1) {
      return l10n.yesterday;
    }
    if (diff.inDays < 7) {
      return l10n.daysAgo(
        AppLocalization.formatNumber(diff.inDays, context: context),
      );
    }
    return AppLocalization.formatDate(local, context: context);
  }
}

class EmptyReviewModel extends ReviewModel {
  const EmptyReviewModel()
    : super(
        id: 'skeleton',
        reviewerName: 'Elena Martinez',
        userPhone: '+20 100 000 0000',
        rating: 5,
        comment:
            'The food was fresh and delicious, and ordering through the QR menu was effortless.',
        timeLabel: '2 hours ago',
        useBrandAvatar: true,
      );
}

class RatingSummaryModel {
  const RatingSummaryModel({
    required this.averageRating,
    required this.totalReviews,
    this.starCounts = const {5: 0, 4: 0, 3: 0, 2: 0, 1: 0},
  });

  const RatingSummaryModel.empty()
    : averageRating = 0,
      totalReviews = 0,
      starCounts = const {5: 0, 4: 0, 3: 0, 2: 0, 1: 0};

  final double averageRating;
  final int totalReviews;
  final Map<int, int> starCounts;

  double fractionForStar(int star) {
    if (totalReviews <= 0) return 0;
    final count = starCounts[star] ?? 0;
    return (count / totalReviews).clamp(0.0, 1.0);
  }

  int percentForStar(int star) {
    return (fractionForStar(star) * 100).round();
  }
}
