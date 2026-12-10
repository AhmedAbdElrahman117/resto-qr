import 'package:material_ui/material_ui.dart';
import 'package:resto_qr/Feature/Home/Models/analytics_model.dart';

class AnalyticsDetailsState {
  const AnalyticsDetailsState({
    this.analytics = const AnalyticsModel.empty(),
    this.isLoading = true,
    this.period = AnalyticsPeriod.allTime,
    this.customRange,
    this.errorMessage,
  });

  final AnalyticsModel analytics;
  final bool isLoading;
  final AnalyticsPeriod period;
  final DateTimeRange? customRange;
  final String? errorMessage;

  AnalyticsDetailsState copyWith({
    AnalyticsModel? analytics,
    bool? isLoading,
    AnalyticsPeriod? period,
    DateTimeRange? customRange,
    bool clearCustomRange = false,
    String? errorMessage,
    bool clearError = false,
  }) {
    return AnalyticsDetailsState(
      analytics: analytics ?? this.analytics,
      isLoading: isLoading ?? this.isLoading,
      period: period ?? this.period,
      customRange: clearCustomRange ? null : (customRange ?? this.customRange),
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}
