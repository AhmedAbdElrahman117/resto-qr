import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:resto_qr/Core/Cubit/safe_cubit.dart';
import 'package:resto_qr/Feature/Home/Models/analytics_model.dart';
import 'package:resto_qr/Feature/Home/Repo/home_repo.dart';
import 'package:resto_qr/Feature/Home/View%20Model/Analytics%20Cubit/analytics_details_state.dart';

class AnalyticsDetailsCubit extends Cubit<AnalyticsDetailsState>
    with SafeCubit {
  AnalyticsDetailsCubit({
    required this.restaurantId,
    required this.menuId,
    AnalyticsModel? initialAnalytics,
  }) : super(
         AnalyticsDetailsState(
           analytics: initialAnalytics ?? const AnalyticsModel.empty(),
           isLoading: initialAnalytics == null,
         ),
       ) {
    if (initialAnalytics == null) {
      fetchForPeriod(AnalyticsPeriod.allTime);
    }
  }

  final String restaurantId;
  final String menuId;
  final HomeRepo _repo = HomeRepo();

  int _requestToken = 0;

  Future<void> fetchForPeriod(AnalyticsPeriod period) async {
    if (period == AnalyticsPeriod.custom) return;

    final now = DateTime.now();
    DateTime? start;
    DateTime? end;

    switch (period) {
      case AnalyticsPeriod.allTime:
        start = null;
        end = null;
      case AnalyticsPeriod.today:
        start = DateTime(now.year, now.month, now.day);
        end = now;
      case AnalyticsPeriod.last7Days:
        start = now.subtract(const Duration(days: 7));
        end = now;
      case AnalyticsPeriod.last30Days:
        start = now.subtract(const Duration(days: 30));
        end = now;
      case AnalyticsPeriod.custom:
        return;
    }

    await _load(
      period: period,
      startTime: start,
      endTime: end,
      clearCustomRange: true,
    );
  }

  Future<void> fetchForCustomRange(DateTimeRange range) async {
    final start = DateTime(
      range.start.year,
      range.start.month,
      range.start.day,
    );
    final end = DateTime(
      range.end.year,
      range.end.month,
      range.end.day,
      23,
      59,
      59,
      999,
    );

    await _load(
      period: AnalyticsPeriod.custom,
      startTime: start,
      endTime: end,
      customRange: range,
    );
  }

  Future<void> refresh() async {
    if (state.period == AnalyticsPeriod.custom && state.customRange != null) {
      await fetchForCustomRange(state.customRange!);
    } else {
      await fetchForPeriod(state.period);
    }
  }

  Future<void> _load({
    required AnalyticsPeriod period,
    DateTime? startTime,
    DateTime? endTime,
    DateTimeRange? customRange,
    bool clearCustomRange = false,
  }) async {
    final token = ++_requestToken;
    safeEmit(
      state.copyWith(
        period: period,
        customRange: customRange,
        clearCustomRange: clearCustomRange,
        isLoading: true,
        clearError: true,
      ),
    );

    final result = await _repo.getAnalytics(
      restaurantId: restaurantId,
      menuId: menuId,
      startTime: startTime,
      endTime: endTime,
    );

    if (token != _requestToken) return;

    result.fold(
      (error) => safeEmit(
        state.copyWith(
          isLoading: false,
          errorMessage: error.message,
        ),
      ),
      (data) => safeEmit(
        state.copyWith(
          analytics: data,
          isLoading: false,
          clearError: true,
        ),
      ),
    );
  }
}
