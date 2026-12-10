import 'package:resto_qr/Core/Models/app_exception.dart';
import 'package:resto_qr/Core/Services/supabase_db.dart';
import 'package:resto_qr/Core/Utils/either.dart';
import 'package:resto_qr/Feature/Home/Models/review_model.dart';

class ReviewsRepo {
  ReviewsRepo._();

  static final ReviewsRepo _instance = ReviewsRepo._();

  factory ReviewsRepo() => _instance;

  static const int pageSize = 20;

  final _supabase = SupabaseDb();

  /// Fetches rating summary and star distribution (5..1) for a restaurant.
  Future<Either<AppException, RatingSummaryModel>> getRatingSummary({
    required String restaurantId,
  }) async {
    try {
      final response = await _supabase
          .get(table: 'comments', columns: 'rating')
          .eq('restaurant_id', restaurantId)
          .timeout(const .new(seconds: 15));

      final rows = response as List;
      if (rows.isEmpty) {
        return right(const RatingSummaryModel.empty());
      }

      final counts = <int, int>{5: 0, 4: 0, 3: 0, 2: 0, 1: 0};
      var sum = 0;
      var total = 0;

      for (final row in rows) {
        final raw = (row as Map<String, dynamic>)['rating'];
        final star = raw is num
            ? raw.toInt().clamp(1, 5)
            : int.tryParse(raw?.toString() ?? '')?.clamp(1, 5);
        if (star != null) {
          counts[star] = (counts[star] ?? 0) + 1;
          sum += star;
          total += 1;
        }
      }

      final average = total > 0 ? sum / total : 0.0;
      return right(
        RatingSummaryModel(
          averageRating: average,
          totalReviews: total,
          starCounts: counts,
        ),
      );
    } catch (e, stackTrace) {
      return left(ExceptionHandler.handle(error: e, stackTrace: stackTrace));
    }
  }

  Future<Either<AppException, List<ReviewModel>>> getReviewsPage({
    required String restaurantId,
    required int offset,
    int limit = pageSize,
    int? starFilter,
  }) async {
    try {
      var query = _supabase
          .get(
            table: 'comments',
            columns: 'id, user_name, rating, comment, created_at',
          )
          .eq('restaurant_id', restaurantId);

      if (starFilter != null) {
        query = query.eq('rating', starFilter);
      }

      final response = await query
          .order('created_at', ascending: false)
          .range(offset, offset + limit - 1)
          .timeout(const .new(seconds: 15));

      final rows = response as List;
      final reviews = [
        for (var i = 0; i < rows.length; i++)
          ReviewModel.fromMap(
            rows[i] as Map<String, dynamic>,
            index: offset + i,
          ),
      ];

      return right(reviews);
    } catch (e, stackTrace) {
      return left(ExceptionHandler.handle(error: e, stackTrace: stackTrace));
    }
  }
}
