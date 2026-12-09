import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:resto_qr/Core/Cubit/safe_cubit.dart';
import 'package:resto_qr/Feature/Home/Repo/reviews_repo.dart';
import 'package:resto_qr/Feature/Home/View%20Model/Customer%20Reviews%20Cubit/customer_reviews_state.dart';

class CustomerReviewsCubit extends Cubit<CustomerReviewsState> with SafeCubit {
  CustomerReviewsCubit({required this.restaurantId})
    : super(const CustomerReviewsState()) {
    _loadInitial();
  }

  final String restaurantId;
  final ReviewsRepo _repo = ReviewsRepo();

  int _requestToken = 0;

  Future<void> _loadInitial() async {
    await Future.wait([
      _fetchSummary(),
      _fetchFirstPage(starFilter: null),
    ]);
  }

  Future<void> _fetchSummary() async {
    final result = await _repo.getRatingSummary(restaurantId: restaurantId);
    result.fold(
      (_) => safeEmit(state.copyWith(isSummaryLoading: false)),
      (summary) => safeEmit(
        state.copyWith(
          summary: summary,
          isSummaryLoading: false,
        ),
      ),
    );
  }

  Future<void> selectStarFilter(int? star) async {
    if (state.selectedStar == star && !state.isLoading) {
      return;
    }
    await _fetchFirstPage(starFilter: star);
  }

  Future<void> _fetchFirstPage({required int? starFilter}) async {
    final token = ++_requestToken;
    safeEmit(
      state.copyWith(
        selectedStar: starFilter,
        clearSelectedStar: starFilter == null,
        isLoading: true,
        isLoadingMore: false,
        hasMore: true,
        reviews: const [],
        clearError: true,
      ),
    );

    final result = await _repo.getReviewsPage(
      restaurantId: restaurantId,
      offset: 0,
      limit: ReviewsRepo.pageSize,
      starFilter: starFilter,
    );

    if (token != _requestToken) return;

    result.fold(
      (error) => safeEmit(
        state.copyWith(
          isLoading: false,
          hasMore: false,
          errorMessage: error.message,
        ),
      ),
      (batch) => safeEmit(
        state.copyWith(
          reviews: batch,
          isLoading: false,
          hasMore: batch.length == ReviewsRepo.pageSize,
          clearError: true,
        ),
      ),
    );
  }

  Future<void> loadMore() async {
    if (state.isLoading ||
        state.isLoadingMore ||
        !state.hasMore ||
        state.reviews.length < ReviewsRepo.pageSize) {
      return;
    }

    final token = _requestToken;
    safeEmit(state.copyWith(isLoadingMore: true));

    final result = await _repo.getReviewsPage(
      restaurantId: restaurantId,
      offset: state.reviews.length,
      limit: ReviewsRepo.pageSize,
      starFilter: state.selectedStar,
    );

    if (token != _requestToken) return;

    result.fold(
      (_) => safeEmit(state.copyWith(isLoadingMore: false)),
      (batch) => safeEmit(
        state.copyWith(
          reviews: [...state.reviews, ...batch],
          isLoadingMore: false,
          hasMore: batch.length == ReviewsRepo.pageSize,
        ),
      ),
    );
  }
}
