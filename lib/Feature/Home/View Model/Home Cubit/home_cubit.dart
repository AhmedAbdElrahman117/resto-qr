import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:resto_qr/Core/Cubit/safe_cubit.dart';
import 'package:resto_qr/Feature/Home/Models/analytics_model.dart';
import 'package:resto_qr/Feature/Home/Models/review_model.dart';
import 'package:resto_qr/Feature/Home/Repo/home_repo.dart';
import 'package:resto_qr/Feature/Home/Repo/reviews_repo.dart';
import 'package:resto_qr/Feature/Home/View%20Model/Home%20Cubit/home_state.dart';

class HomeCubit extends Cubit<HomeState> with SafeCubit {
  HomeCubit({required this.restaurantId, required this.menuId})
    : super(HomeInitialState()) {
    Future.wait([
      getAnalytics(restaurantId: restaurantId, menuId: menuId),
      getTop5Items(restaurantId: restaurantId),
      getActiveBanners(menuId: menuId),
      getLatestReviews(restaurantId: restaurantId),
    ]);
  }

  final String restaurantId;
  final String menuId;

  final HomeRepo _homeRepo = HomeRepo();
  final ReviewsRepo _reviewsRepo = ReviewsRepo();

  AnalyticsModel? latestAnalytics;

  Future<void> getAnalytics({
    required String restaurantId,
    required String menuId,
  }) async {
    safeEmit(StatsLoadingState());

    final result = await _homeRepo.getAnalytics(
      restaurantId: restaurantId,
      menuId: menuId,
    );

    result.fold(
      (error) => safeEmit(StatsErrorState(message: error.message)),
      (data) {
        latestAnalytics = data;
        safeEmit(StatsLoadedState(analytics: data));
      },
    );
  }

  Future<void> getTop5Items({required String restaurantId}) async {
    safeEmit(TopItemsLoadingState());

    final result = await _homeRepo.getTop5Items(restaurantId: restaurantId);

    result.fold(
      (error) => safeEmit(TopItemsErrorState(message: error.message)),
      (data) => data.isEmpty
          ? safeEmit(TopItemsEmptyState())
          : safeEmit(TopItemsLoadedState(topItems: data)),
    );
  }

  Future<void> getActiveBanners({required String menuId}) async {
    safeEmit(BannersLoadingState());

    final result = await _homeRepo.getActiveBanners(menuId: menuId);

    result.fold(
      (error) => safeEmit(BannersErrorState(message: error.message)),
      (data) => data.isEmpty
          ? safeEmit(BannersEmptyState())
          : safeEmit(BannersLoadedState(banners: data)),
    );
  }

  Future<void> getLatestReviews({required String restaurantId}) async {
    safeEmit(ReviewsLoadingState());

    final summaryFuture = _reviewsRepo.getRatingSummary(
      restaurantId: restaurantId,
    );
    final reviewsFuture = _reviewsRepo.getReviewsPage(
      restaurantId: restaurantId,
      offset: 0,
      limit: 5,
    );

    final summaryResult = await summaryFuture;
    final reviewsResult = await reviewsFuture;

    reviewsResult.fold(
      (error) => safeEmit(ReviewsErrorState(message: error.message)),
      (reviews) {
        if (reviews.isEmpty) {
          safeEmit(ReviewsEmptyState());
          return;
        }
        final summary = summaryResult.fold(
          (_) => const RatingSummaryModel.empty(),
          (value) => value,
        );
        safeEmit(
          ReviewsLoadedState(
            reviewsData: HomeReviewsData(summary: summary, reviews: reviews),
          ),
        );
      },
    );
  }
}
