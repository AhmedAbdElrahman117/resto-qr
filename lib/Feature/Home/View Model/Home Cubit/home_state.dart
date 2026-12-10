import 'package:resto_qr/Core/Base%20State/base_state.dart';
import 'package:resto_qr/Feature/Home/Models/analytics_model.dart';
import 'package:resto_qr/Feature/Home/Models/review_model.dart';
import 'package:resto_qr/Feature/Menu/Models/item_model.dart';
import 'package:resto_qr/Feature/Website/Banners/Models/banner_model.dart';

class HomeState {}

class HomeInitialState extends HomeState {}

class StatsLoadingState extends HomeState implements DataLoading {}

class StatsLoadedState extends HomeState implements DataLoaded {
  final AnalyticsModel analytics;

  StatsLoadedState({required this.analytics});

  @override
  get data => analytics;
}

class StatsErrorState extends HomeState implements DataError {
  final String message;

  StatsErrorState({required this.message});

  @override
  get errorMessage => message;
}

class TopItemsLoadingState extends HomeState implements DataLoading {}

class TopItemsLoadedState extends HomeState implements DataLoaded {
  final List<ItemModel> topItems;

  TopItemsLoadedState({required this.topItems});

  @override
  get data => topItems;
}

class TopItemsErrorState extends HomeState implements DataError {
  final String message;

  TopItemsErrorState({required this.message});

  @override
  get errorMessage => message;
}

class TopItemsEmptyState extends HomeState implements DataEmpty {}

class BannersLoadingState extends HomeState implements DataLoading {}

class BannersLoadedState extends HomeState implements DataLoaded {
  final List<BannerModel> banners;

  BannersLoadedState({required this.banners});

  @override
  get data => banners;
}

class BannersErrorState extends HomeState implements DataError {
  final String message;

  BannersErrorState({required this.message});

  @override
  get errorMessage => message;
}

class BannersEmptyState extends HomeState implements DataEmpty {}

class HomeReviewsData {
  const HomeReviewsData({
    required this.summary,
    required this.reviews,
  });

  final RatingSummaryModel summary;
  final List<ReviewModel> reviews;
}

class ReviewsLoadingState extends HomeState implements DataLoading {}

class ReviewsLoadedState extends HomeState implements DataLoaded {
  final HomeReviewsData reviewsData;

  ReviewsLoadedState({required this.reviewsData});

  @override
  get data => reviewsData;
}

class ReviewsErrorState extends HomeState implements DataError {
  final String message;

  ReviewsErrorState({required this.message});

  @override
  get errorMessage => message;
}

class ReviewsEmptyState extends HomeState implements DataEmpty {}
