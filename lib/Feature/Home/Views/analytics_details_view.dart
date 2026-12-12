import 'dart:math' as math;

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:resto_qr/Core/Utils/app_constants.dart';
import 'package:resto_qr/Core/Utils/app_localiztion.dart';
import 'package:resto_qr/Core/Utils/app_text.dart';
import 'package:resto_qr/Core/Utils/app_theme.dart';
import 'package:resto_qr/Core/Utils/assets.dart';
import 'package:resto_qr/Core/Utils/responsive.dart';
import 'package:resto_qr/Core/Widgets/custom_container.dart';
import 'package:resto_qr/Core/Widgets/empty_state_widget.dart';
import 'package:resto_qr/Core/Widgets/universal_image.dart';
import 'package:resto_qr/Feature/Home/Models/analytics_model.dart';
import 'package:resto_qr/Feature/Home/View%20Model/Analytics%20Cubit/analytics_details_cubit.dart';
import 'package:resto_qr/Feature/Home/View%20Model/Analytics%20Cubit/analytics_details_state.dart';
import 'package:skeletonizer/skeletonizer.dart';

class AnalyticsDetailsView extends StatelessWidget {
  const AnalyticsDetailsView({
    super.key,
    required this.restaurantName,
  });

  final String restaurantName;

  static const double _tabletBreakpoint = 600;
  static const double _maxContentWidth = 960;
  static const Color _violet = Color(0xFF8B5CF6);
  static const Color _rose = Color(0xFFF43F5E);
  static const Color _amber = Color(0xFFF59E0B);
  static const Color _teal = Color(0xFF14B8A6);
  static const Color _indigo = Color(0xFF6366F1);

  Future<void> _pickCustomRange(
    BuildContext context,
    DateTimeRange? initialRange,
  ) async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2023, 1, 1),
      lastDate: today,
      initialDateRange:
          initialRange ??
          DateTimeRange(
            start: today.subtract(const Duration(days: 7)),
            end: today,
          ),
      helpText: AppLocalization.of(context).selectDateRange,
    );
    if (picked != null && context.mounted) {
      context.read<AnalyticsDetailsCubit>().fetchForCustomRange(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalization.of(context);
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: Column(
          crossAxisAlignment: .start,
          mainAxisSize: .min,
          children: [
            Text(
              l10n.analyticsDetails,
              maxLines: 1,
              overflow: .ellipsis,
              style: AppText().bold18(context),
            ),
            if (restaurantName.trim().isNotEmpty)
              Text(
                restaurantName,
                maxLines: 1,
                overflow: .ellipsis,
                style: AppText().smallTag(context),
              ),
          ],
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: _maxContentWidth),
          child: RefreshIndicator(
            color: AppConstants().neonBlue,
            onRefresh: () => context.read<AnalyticsDetailsCubit>().refresh(),
            child: CustomScrollView(
              physics: const BouncingScrollPhysics(
                parent: AlwaysScrollableScrollPhysics(),
              ),
              slivers: [
                const SliverToBoxAdapter(child: SizedBox(height: 16)),

                SliverToBoxAdapter(
                  child: BlocBuilder<AnalyticsDetailsCubit, AnalyticsDetailsState>(
                    buildWhen: (prev, curr) =>
                        prev.period != curr.period ||
                        prev.customRange != curr.customRange,
                    builder: (context, state) {
                      return _PeriodSelectorBar(
                        selectedPeriod: state.period,
                        customRange: state.customRange,
                        onSelectPeriod: (period) {
                          if (period == AnalyticsPeriod.custom) {
                            _pickCustomRange(context, state.customRange);
                          } else {
                            context
                                .read<AnalyticsDetailsCubit>()
                                .fetchForPeriod(period);
                          }
                        },
                      );
                    },
                  ),
                ),

                const SliverToBoxAdapter(child: SizedBox(height: 16)),

                SliverPadding(
                  padding: .symmetric(
                    horizontal: Responsive.horizontalPadding(
                      MediaQuery.sizeOf(context).width,
                    ),
                  ),
                  sliver: SliverToBoxAdapter(
                    child:
                        BlocBuilder<AnalyticsDetailsCubit, AnalyticsDetailsState>(
                          builder: (context, state) {
                            if (state.errorMessage != null && !state.isLoading) {
                              return Padding(
                                padding: const .symmetric(vertical: 40),
                                child: EmptyStateWidget(
                                  title: l10n.error,
                                  message: state.errorMessage!,
                                  image: Assets.imagesError,
                                ),
                              );
                            }

                            return Skeletonizer(
                              enabled: state.isLoading,
                              enableSwitchAnimation: true,
                              child: _AnalyticsBody(
                                analytics: state.analytics,
                                period: state.period,
                              ),
                            );
                          },
                        ),
                  ),
                ),

                const SliverToBoxAdapter(child: SizedBox(height: 36)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PeriodSelectorBar extends StatelessWidget {
  const _PeriodSelectorBar({
    required this.selectedPeriod,
    required this.customRange,
    required this.onSelectPeriod,
  });

  final AnalyticsPeriod selectedPeriod;
  final DateTimeRange? customRange;
  final ValueChanged<AnalyticsPeriod> onSelectPeriod;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalization.of(context);
    final theme = AppTheme();
    final neonBlue = AppConstants().neonBlue;

    final items = <(AnalyticsPeriod, String, IconData?)>[
      (AnalyticsPeriod.allTime, l10n.allTime, null),
      (AnalyticsPeriod.today, l10n.today, null),
      (AnalyticsPeriod.last7Days, l10n.last7Days, null),
      (AnalyticsPeriod.last30Days, l10n.last30Days, null),
      (AnalyticsPeriod.custom, l10n.customPeriod, Icons.date_range_rounded),
    ];

    return Column(
      crossAxisAlignment: .start,
      mainAxisSize: .min,
      children: [
        SizedBox(
          height: Responsive.w(context, 38, min: 34, max: 44),
          child: ListView.separated(
            scrollDirection: .horizontal,
            physics: const BouncingScrollPhysics(),
            padding: .symmetric(
              horizontal: Responsive.horizontalPadding(
                MediaQuery.sizeOf(context).width,
              ),
            ),
            itemCount: items.length,
            separatorBuilder: (_, _) => SizedBox(
              width: Responsive.spacing(context, 8),
            ),
            itemBuilder: (context, index) {
              final (period, label, icon) = items[index];
              final isSelected = selectedPeriod == period;
              final fg = isSelected ? Colors.white : theme.primaryText(context);

              return InkWell(
                onTap: () => onSelectPeriod(period),
                borderRadius: .circular(20),
                child: AnimatedContainer(
                  duration: const .new(milliseconds: 180),
                  padding: const .symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: isSelected ? neonBlue : theme.fillColor(context),
                    borderRadius: .circular(20),
                    border: .all(
                      color: isSelected ? neonBlue : theme.borderColor(context),
                      width: 1.5,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: .min,
                    spacing: 6,
                    children: [
                      if (icon != null) Icon(icon, size: 15, color: fg),
                      Text(
                        label,
                        style: AppText().semiBold14(context, fg),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        if (selectedPeriod == AnalyticsPeriod.custom && customRange != null) ...[
          const SizedBox(height: 10),
          Padding(
            padding: const .symmetric(horizontal: 16),
            child: InkWell(
              onTap: () => onSelectPeriod(AnalyticsPeriod.custom),
              borderRadius: .circular(10),
              child: Container(
                padding: const .symmetric(horizontal: 12, vertical: 7),
                decoration: BoxDecoration(
                  color: neonBlue.withValues(alpha: 0.12),
                  borderRadius: .circular(10),
                ),
                child: Row(
                  mainAxisSize: .min,
                  spacing: 6,
                  children: [
                    Icon(Icons.calendar_today_rounded, size: 14, color: neonBlue),
                    Text(
                      '${AppLocalization.formatDate(customRange!.start, context: context)}  –  ${AppLocalization.formatDate(customRange!.end, context: context)}',
                      style: AppText().semiBold14(context, neonBlue).copyWith(
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _AnalyticsBody extends StatelessWidget {
  const _AnalyticsBody({
    required this.analytics,
    required this.period,
  });

  final AnalyticsModel analytics;
  final AnalyticsPeriod period;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalization.of(context);
    final constants = AppConstants();
    final events = analytics.events;
    final catalog = analytics.catalog;
    final isAllTime = period == AnalyticsPeriod.allTime;

    final displayedMenuVisits = isAllTime
        ? math.max(events.menuVisits, catalog.totalMenuViews)
        : events.menuVisits;
    final displayedBannerClicks = isAllTime
        ? math.max(events.bannerInteractions, catalog.bannersTotalInteractions)
        : events.bannerInteractions;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isTablet =
            constraints.maxWidth >= AnalyticsDetailsView._tabletBreakpoint;
        final heroCols = isTablet ? 4 : 2;
        final catalogCols = isTablet ? 3 : 2;
        const spacing = 12.0;
        final heroWidth =
            (constraints.maxWidth - (spacing * (heroCols - 1))) / heroCols;
        final catalogWidth =
            (constraints.maxWidth - (spacing * (catalogCols - 1))) /
            catalogCols;

        final heroCards = [
          _MetricCardData(
            icon: Icons.visibility_rounded,
            color: constants.neonBlue,
            label: l10n.menuVisits,
            value: AppLocalization.formatNumber(
              displayedMenuVisits,
              context: context,
            ),
            growth: events.menuVisitsGrowth,
          ),
          _MetricCardData(
            icon: Icons.bolt_rounded,
            color: AnalyticsDetailsView._violet,
            label: l10n.totalEvents,
            value: AppLocalization.formatNumber(
              events.totalEvents,
              context: context,
            ),
          ),
          _MetricCardData(
            icon: Icons.groups_rounded,
            color: constants.successColor,
            label: l10n.uniqueSessions,
            value: AppLocalization.formatNumber(
              events.uniqueSessions,
              context: context,
            ),
          ),
          _MetricCardData(
            icon: Icons.campaign_rounded,
            color: AnalyticsDetailsView._amber,
            label: l10n.bannerClicks,
            value: AppLocalization.formatNumber(
              displayedBannerClicks,
              context: context,
            ),
          ),
        ];

        final eventRows = [
          _EventBreakdownRowData(
            icon: Icons.visibility_rounded,
            color: constants.neonBlue,
            label: l10n.menuVisits,
            count: events.menuVisits,
          ),
          _EventBreakdownRowData(
            icon: Icons.restaurant_menu_rounded,
            color: AnalyticsDetailsView._violet,
            label: l10n.itemViews,
            count: events.itemVisits,
          ),
          _EventBreakdownRowData(
            icon: Icons.add_shopping_cart_rounded,
            color: constants.successColor,
            label: l10n.itemCartLabel,
            count: events.itemAddToCart,
          ),
          _EventBreakdownRowData(
            icon: Icons.local_offer_rounded,
            color: AnalyticsDetailsView._teal,
            label: l10n.offerViewsLabel,
            count: events.offerVisits,
          ),
          _EventBreakdownRowData(
            icon: Icons.shopping_bag_rounded,
            color: AnalyticsDetailsView._indigo,
            label: l10n.offerCartLabel,
            count: events.offerAddToCart,
          ),
          _EventBreakdownRowData(
            icon: Icons.campaign_rounded,
            color: AnalyticsDetailsView._amber,
            label: l10n.bannerClicks,
            count: events.bannerInteractions,
          ),
          _EventBreakdownRowData(
            icon: Icons.favorite_rounded,
            color: AnalyticsDetailsView._rose,
            label: l10n.itemFavoritesLabel,
            count: events.itemFavorites,
          ),
          _EventBreakdownRowData(
            icon: Icons.storefront_rounded,
            color: const Color(0xFFEC4899),
            label: l10n.restaurantFavoritesLabel,
            count: events.restaurantFavorites,
          ),
        ];

        final maxEventCount = eventRows.fold<int>(
          0,
          (maxVal, row) => math.max(maxVal, row.count),
        );

        final catalogCards = [
          _CatalogCardData(
            icon: Icons.category_rounded,
            color: constants.neonBlue,
            label: l10n.categories,
            value: AppLocalization.formatNumber(
              catalog.categoriesTotal,
              context: context,
            ),
            sublabel: l10n.visibleOfTotal(
              AppLocalization.formatNumber(
                catalog.categoriesVisible,
                context: context,
              ),
              AppLocalization.formatNumber(
                catalog.categoriesTotal,
                context: context,
              ),
            ),
          ),
          _CatalogCardData(
            icon: Icons.fastfood_rounded,
            color: AnalyticsDetailsView._violet,
            label: l10n.items,
            value: AppLocalization.formatNumber(
              catalog.itemsTotal,
              context: context,
            ),
            sublabel: l10n.visibleOfTotal(
              AppLocalization.formatNumber(
                catalog.itemsVisible,
                context: context,
              ),
              AppLocalization.formatNumber(
                catalog.itemsTotal,
                context: context,
              ),
            ),
          ),
          _CatalogCardData(
            icon: Icons.local_offer_rounded,
            color: AnalyticsDetailsView._teal,
            label: l10n.offers,
            value: AppLocalization.formatNumber(
              catalog.offersTotal,
              context: context,
            ),
            sublabel: l10n.visibleOfTotal(
              AppLocalization.formatNumber(
                catalog.offersVisible,
                context: context,
              ),
              AppLocalization.formatNumber(
                catalog.offersTotal,
                context: context,
              ),
            ),
          ),
          _CatalogCardData(
            icon: Icons.campaign_rounded,
            color: AnalyticsDetailsView._amber,
            label: l10n.activeBanners,
            value: AppLocalization.formatNumber(
              catalog.bannersTotal,
              context: context,
            ),
            sublabel: l10n.activeOfTotal(
              AppLocalization.formatNumber(
                catalog.bannersActive,
                context: context,
              ),
              AppLocalization.formatNumber(
                catalog.bannersTotal,
                context: context,
              ),
            ),
          ),
          _CatalogCardData(
            icon: Icons.favorite_rounded,
            color: AnalyticsDetailsView._rose,
            label: l10n.favoritesCount,
            value: AppLocalization.formatNumber(
              math.max(catalog.totalFavorites, events.totalFavorites),
              context: context,
            ),
            sublabel: l10n.restaurantFavoritesLabel,
          ),
          _CatalogCardData(
            icon: Icons.star_rounded,
            color: AnalyticsDetailsView._amber,
            label: l10n.ratingsAndReviews,
            value: AppLocalization.formatNumber(
              catalog.averageRating,
              context: context,
              decimalDigits: 1,
            ),
            sublabel: l10n.basedOnReviews(
              AppLocalization.formatNumber(
                catalog.reviewsTotal,
                context: context,
              ),
            ),
          ),
        ];

        return Column(
          crossAxisAlignment: .start,
          children: [
            Wrap(
              spacing: spacing,
              runSpacing: spacing,
              children: [
                for (final card in heroCards)
                  SizedBox(
                    width: heroWidth,
                    child: _DetailMetricCard(data: card),
                  ),
              ],
            ),

            const SizedBox(height: 28),

            Text(
              l10n.eventsBreakdown,
              style: AppText().semiBold18(context),
            ),
            const SizedBox(height: 4),
            Text(
              l10n.eventsBreakdownDescription,
              style: AppText().caption(context),
            ),
            const SizedBox(height: 14),

            CustomContainer(
              padding: .all(Responsive.spacing(context, 12)),
              borderRadius: 16,
              child: Column(
                spacing: 14,
                children: [
                  for (final row in eventRows)
                    _EventBreakdownRow(
                      data: row,
                      maxCount: maxEventCount,
                    ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            Text(
              l10n.catalogOverview,
              style: AppText().semiBold18(context),
            ),
            const SizedBox(height: 4),
            Text(
              l10n.catalogOverviewDescription,
              style: AppText().caption(context),
            ),
            const SizedBox(height: 14),

            Wrap(
              spacing: spacing,
              runSpacing: spacing,
              children: [
                for (final card in catalogCards)
                  SizedBox(
                    width: catalogWidth,
                    child: _CatalogStatCard(data: card),
                  ),
              ],
            ),

            if (analytics.topItems.isNotEmpty) ...[
              const SizedBox(height: 28),
              Text(
                l10n.topPerformingItems,
                style: AppText().semiBold18(context),
              ),
              const SizedBox(height: 14),
              Column(
                spacing: 10,
                children: [
                  for (var i = 0; i < analytics.topItems.length; i++)
                    _TopItemPerformanceCard(
                      rank: i + 1,
                      item: analytics.topItems[i],
                    ),
                ],
              ),
            ],

            if (analytics.topOffers.isNotEmpty) ...[
              const SizedBox(height: 28),
              Text(
                l10n.topPerformingOffers,
                style: AppText().semiBold18(context),
              ),
              const SizedBox(height: 14),
              Column(
                spacing: 10,
                children: [
                  for (var i = 0; i < analytics.topOffers.length; i++)
                    _TopOfferPerformanceCard(
                      rank: i + 1,
                      offer: analytics.topOffers[i],
                    ),
                ],
              ),
            ],

            if (analytics.topBanners.isNotEmpty) ...[
              const SizedBox(height: 28),
              Text(
                l10n.bannerPerformance,
                style: AppText().semiBold18(context),
              ),
              const SizedBox(height: 14),
              Column(
                spacing: 10,
                children: [
                  for (var i = 0; i < analytics.topBanners.length; i++)
                    _TopBannerPerformanceCard(
                      rank: i + 1,
                      banner: analytics.topBanners[i],
                    ),
                ],
              ),
            ],
          ],
        );
      },
    );
  }
}

class _MetricCardData {
  const _MetricCardData({
    required this.icon,
    required this.color,
    required this.label,
    required this.value,
    this.growth,
  });

  final IconData icon;
  final Color color;
  final String label;
  final String value;
  final double? growth;
}

class _DetailMetricCard extends StatelessWidget {
  const _DetailMetricCard({required this.data});

  final _MetricCardData data;

  @override
  Widget build(BuildContext context) {
    final isDark = AppTheme().isDark(context);
    final constants = AppConstants();
    final growth = data.growth;

    return CustomContainer(
      padding: .all(Responsive.spacing(context, 12)),
      borderRadius: 16,
      child: Column(
        crossAxisAlignment: .start,
        mainAxisSize: .min,
        children: [
          Row(
            children: [
              Container(
                width: Responsive.w(context, 36, min: 30, max: 42),
                height: Responsive.w(context, 36, min: 30, max: 42),
                decoration: BoxDecoration(
                  color: data.color.withValues(alpha: isDark ? 0.18 : 0.12),
                  borderRadius: .circular(Responsive.radius(context, 10)),
                ),
                child: Icon(
                  data.icon,
                  color: data.color,
                  size: Responsive.icon(context, 19),
                ),
              ),
              const Spacer(),
              if (growth != null)
                Container(
                  padding: const .symmetric(horizontal: 7, vertical: 3),
                  decoration: BoxDecoration(
                    color: (growth >= 0
                            ? constants.successColor
                            : constants.errorRed)
                        .withValues(alpha: isDark ? 0.2 : 0.12),
                    borderRadius: .circular(20),
                  ),
                  child: Text(
                    '${growth >= 0 ? '+' : ''}${AppLocalization.formatNumber(growth, context: context, decimalDigits: 1)}%',
                    style: AppText()
                        .semiBold14(
                          context,
                          growth >= 0
                              ? constants.successColor
                              : constants.errorRed,
                        )
                        .copyWith(fontSize: 11),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            data.value,
            maxLines: 1,
            overflow: .ellipsis,
            style: AppText().bold24(context),
          ),
          const SizedBox(height: 2),
          Text(
            data.label,
            maxLines: 1,
            overflow: .ellipsis,
            style: AppText().smallTag(context),
          ),
        ],
      ),
    );
  }
}

class _EventBreakdownRowData {
  const _EventBreakdownRowData({
    required this.icon,
    required this.color,
    required this.label,
    required this.count,
  });

  final IconData icon;
  final Color color;
  final String label;
  final int count;
}

class _EventBreakdownRow extends StatelessWidget {
  const _EventBreakdownRow({
    required this.data,
    required this.maxCount,
  });

  final _EventBreakdownRowData data;
  final int maxCount;

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme();
    final isDark = theme.isDark(context);
    final fraction = maxCount > 0 ? (data.count / maxCount).clamp(0.0, 1.0) : 0.0;

    return Column(
      mainAxisSize: .min,
      children: [
        Row(
          children: [
            Container(
              width: Responsive.w(context, 30, min: 26, max: 34),
              height: Responsive.w(context, 30, min: 26, max: 34),
              decoration: BoxDecoration(
                color: data.color.withValues(alpha: isDark ? 0.18 : 0.12),
                borderRadius: .circular(Responsive.radius(context, 8)),
              ),
              child: Icon(
                data.icon,
                color: data.color,
                size: Responsive.icon(context, 16),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                data.label,
                maxLines: 1,
                overflow: .ellipsis,
                style: AppText().semiBold14(context),
              ),
            ),
            const SizedBox(width: 8),
            Text(
              AppLocalization.formatNumber(data.count, context: context),
              style: AppText().bold14(context),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: .circular(99),
          child: LinearProgressIndicator(
            value: fraction,
            minHeight: 6,
            backgroundColor: theme.borderColor(context).withValues(
              alpha: isDark ? 0.45 : 0.65,
            ),
            valueColor: AlwaysStoppedAnimation<Color>(data.color),
          ),
        ),
      ],
    );
  }
}

class _CatalogCardData {
  const _CatalogCardData({
    required this.icon,
    required this.color,
    required this.label,
    required this.value,
    required this.sublabel,
  });

  final IconData icon;
  final Color color;
  final String label;
  final String value;
  final String sublabel;
}

class _CatalogStatCard extends StatelessWidget {
  const _CatalogStatCard({required this.data});

  final _CatalogCardData data;

  @override
  Widget build(BuildContext context) {
    final isDark = AppTheme().isDark(context);
    return CustomContainer(
      padding: .all(Responsive.spacing(context, 12)),
      borderRadius: 16,
      child: Column(
        crossAxisAlignment: .start,
        mainAxisSize: .min,
        children: [
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: data.color.withValues(alpha: isDark ? 0.18 : 0.12),
                  borderRadius: .circular(10),
                ),
                child: Icon(data.icon, color: data.color, size: 18),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  data.label,
                  maxLines: 1,
                  overflow: .ellipsis,
                  style: AppText().semiBold14(context),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            data.value,
            maxLines: 1,
            overflow: .ellipsis,
            style: AppText().bold22(context),
          ),
          const SizedBox(height: 2),
          Text(
            data.sublabel,
            maxLines: 1,
            overflow: .ellipsis,
            style: AppText().smallTag(context),
          ),
        ],
      ),
    );
  }
}

class _TopItemPerformanceCard extends StatelessWidget {
  const _TopItemPerformanceCard({
    required this.rank,
    required this.item,
  });

  final int rank;
  final TopItemAnalytics item;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalization.of(context);
    final constants = AppConstants();
    return CustomContainer(
      padding: const .all(12),
      borderRadius: 14,
      child: Row(
        children: [
          CircleAvatar(
            radius: 16,
            backgroundColor: constants.neonBlue,
            child: Text(
              AppLocalization.formatNumber(rank, context: context),
              style: AppText().semiBold14(context, Colors.white),
            ),
          ),
          const SizedBox(width: 12),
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
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    _MiniMetricPill(
                      color: constants.neonBlue,
                      text: l10n.viewsShortLabel(
                        AppLocalization.formatNumber(
                          item.views,
                          context: context,
                        ),
                      ),
                    ),
                    _MiniMetricPill(
                      color: constants.successColor,
                      text: l10n.cartShortLabel(
                        AppLocalization.formatNumber(
                          item.addToCart,
                          context: context,
                        ),
                      ),
                    ),
                    _MiniMetricPill(
                      color: AnalyticsDetailsView._rose,
                      text: l10n.favoritesShortLabel(
                        AppLocalization.formatNumber(
                          item.favorites,
                          context: context,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TopOfferPerformanceCard extends StatelessWidget {
  const _TopOfferPerformanceCard({
    required this.rank,
    required this.offer,
  });

  final int rank;
  final TopOfferAnalytics offer;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalization.of(context);
    final constants = AppConstants();
    return CustomContainer(
      padding: const .all(12),
      borderRadius: 14,
      child: Row(
        children: [
          CircleAvatar(
            radius: 16,
            backgroundColor: AnalyticsDetailsView._teal,
            child: Text(
              AppLocalization.formatNumber(rank, context: context),
              style: AppText().semiBold14(context, Colors.white),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: .start,
              mainAxisSize: .min,
              children: [
                Text(
                  offer.name,
                  maxLines: 1,
                  overflow: .ellipsis,
                  style: AppText().semiBold16(context),
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    _MiniMetricPill(
                      color: AnalyticsDetailsView._teal,
                      text: l10n.viewsShortLabel(
                        AppLocalization.formatNumber(
                          offer.views,
                          context: context,
                        ),
                      ),
                    ),
                    _MiniMetricPill(
                      color: constants.successColor,
                      text: l10n.cartShortLabel(
                        AppLocalization.formatNumber(
                          offer.addToCart,
                          context: context,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TopBannerPerformanceCard extends StatelessWidget {
  const _TopBannerPerformanceCard({
    required this.rank,
    required this.banner,
  });

  final int rank;
  final TopBannerAnalytics banner;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalization.of(context);
    final constants = AppConstants();
    final statusColor = banner.isLive
        ? constants.successColor
        : constants.errorRed;

    return CustomContainer(
      padding: const .all(12),
      borderRadius: 14,
      child: Row(
        children: [
          ClipRRect(
            borderRadius: .circular(10),
            child: SizedBox(
              width: 68,
              height: 44,
              child: banner.imageUrl.isNotEmpty
                  ? UniversalImage(source: banner.imageUrl)
                  : Container(
                      color: constants.neonBlue.withValues(alpha: 0.14),
                      child: Icon(
                        Icons.campaign_rounded,
                        color: constants.neonBlue,
                      ),
                    ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: .start,
              mainAxisSize: .min,
              children: [
                Text(
                  '${l10n.activeBanners} #${AppLocalization.formatNumber(rank, context: context)}',
                  maxLines: 1,
                  overflow: .ellipsis,
                  style: AppText().semiBold14(context),
                ),
                const SizedBox(height: 4),
                _MiniMetricPill(
                  color: statusColor,
                  text: banner.isLive ? l10n.live : l10n.hidden,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          _MiniMetricPill(
            color: AnalyticsDetailsView._amber,
            text: l10n.interactionsLabel(
              AppLocalization.formatNumber(
                banner.interactions,
                context: context,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MiniMetricPill extends StatelessWidget {
  const _MiniMetricPill({
    required this.color,
    required this.text,
  });

  final Color color;
  final String text;

  @override
  Widget build(BuildContext context) {
    final isDark = AppTheme().isDark(context);
    return Container(
      padding: const .symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: isDark ? 0.2 : 0.12),
        borderRadius: .circular(20),
      ),
      child: Text(
        text,
        style: AppText().semiBold14(context, color).copyWith(fontSize: 12),
      ),
    );
  }
}
