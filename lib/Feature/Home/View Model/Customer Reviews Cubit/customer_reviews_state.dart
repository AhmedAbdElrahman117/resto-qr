import 'package:resto_qr/Feature/Home/Models/review_model.dart';

class CustomerReviewsState {
  const CustomerReviewsState({
    this.summary = const RatingSummaryModel.empty(),
    this.isSummaryLoading = true,
    this.reviews = const [],
    this.isLoading = true,
    this.isLoadingMore = false,
    this.hasMore = true,
    this.selectedStar,
    this.errorMessage,
  });

  final RatingSummaryModel summary;
  final bool isSummaryLoading;
  final List<ReviewModel> reviews;
  final bool isLoading;
  final bool isLoadingMore;
  final bool hasMore;
  final int? selectedStar;
  final String? errorMessage;

  CustomerReviewsState copyWith({
    RatingSummaryModel? summary,
    bool? isSummaryLoading,
    List<ReviewModel>? reviews,
    bool? isLoading,
    bool? isLoadingMore,
    bool? hasMore,
    int? selectedStar,
    bool clearSelectedStar = false,
    String? errorMessage,
    bool clearError = false,
  }) {
    return CustomerReviewsState(
      summary: summary ?? this.summary,
      isSummaryLoading: isSummaryLoading ?? this.isSummaryLoading,
      reviews: reviews ?? this.reviews,
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      hasMore: hasMore ?? this.hasMore,
      selectedStar: clearSelectedStar
          ? null
          : (selectedStar ?? this.selectedStar),
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}
