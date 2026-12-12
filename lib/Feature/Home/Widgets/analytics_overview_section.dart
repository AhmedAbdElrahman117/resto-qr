import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:resto_qr/Core/Utils/app_constants.dart';
import 'package:resto_qr/Core/Utils/app_localiztion.dart';
import 'package:resto_qr/Core/Utils/app_text.dart';
import 'package:resto_qr/Core/Utils/app_theme.dart';
import 'package:resto_qr/Core/Utils/responsive.dart';
import 'package:resto_qr/Core/Widgets/bloc_widget.dart';
import 'package:resto_qr/Core/Widgets/custom_container.dart';
import 'package:resto_qr/Feature/Home/Models/analytics_model.dart';
import 'package:resto_qr/Feature/Home/View%20Model/Home%20Cubit/home_cubit.dart';
import 'package:resto_qr/Feature/Home/View%20Model/Home%20Cubit/home_state.dart';
import 'package:skeletonizer/skeletonizer.dart';

class AnalyticsOverviewSection extends StatelessWidget {
  const AnalyticsOverviewSection({super.key});

  static const double _tabletBreakpoint = 600;
  static const Color _violet = Color(0xFF8B5CF6);
  static const Color _rose = Color(0xFFF43F5E);
  static const Color _amber = Color(0xFFF59E0B);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalization.of(context);
    return BlocWidget<HomeCubit, HomeState>(
      buildWhen: (prev, curr) =>
          curr is StatsLoadingState ||
          curr is StatsLoadedState ||
          curr is StatsErrorState,
      builder: (context, state) {
        if (state is StatsErrorState) {
          return CustomContainer(
            padding: .all(Responsive.spacing(context, 12)),
            borderRadius: 16,
            child: Center(
              child: Text(
                l10n.failedToLoadAnalytics,
                style: AppText().caption(context),
              ),
            ),
          );
        }

        final isLoading = state is! StatsLoadedState;
        final analytics = state is StatsLoadedState
            ? state.analytics
            : const AnalyticsModel.empty();

        return Skeletonizer(
          enabled: isLoading,
          enableSwitchAnimation: true,
          child: _AnalyticsBriefContent(analytics: analytics),
        );
      },
    );
  }
}

class _AnalyticsBriefContent extends StatelessWidget {
  const _AnalyticsBriefContent({required this.analytics});

  final AnalyticsModel analytics;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalization.of(context);
    final constants = AppConstants();
    final events = analytics.events;
    final catalog = analytics.catalog;

    final menuVisits = math.max(events.menuVisits, catalog.totalMenuViews);
    final itemViews = math.max(events.itemVisits, catalog.itemsTotalViews);
    final addToCart = events.totalAddToCart;
    final favorites = math.max(events.totalFavorites, catalog.totalFavorites);
    final bannerClicks = math.max(
      events.bannerInteractions,
      catalog.bannersTotalInteractions,
    );

    final kpis = [
      _KpiItem(
        icon: Icons.visibility_rounded,
        color: constants.neonBlue,
        label: l10n.menuVisits,
        value: AppLocalization.formatNumber(menuVisits, context: context),
      ),
      _KpiItem(
        icon: Icons.restaurant_menu_rounded,
        color: AnalyticsOverviewSection._violet,
        label: l10n.itemViews,
        value: AppLocalization.formatNumber(itemViews, context: context),
      ),
      _KpiItem(
        icon: Icons.shopping_bag_rounded,
        color: constants.successColor,
        label: l10n.addToCart,
        value: AppLocalization.formatNumber(addToCart, context: context),
      ),
      _KpiItem(
        icon: Icons.favorite_rounded,
        color: AnalyticsOverviewSection._rose,
        label: l10n.favoritesCount,
        value: AppLocalization.formatNumber(favorites, context: context),
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final isTablet =
            constraints.maxWidth >= AnalyticsOverviewSection._tabletBreakpoint;
        final columns = isTablet ? 4 : 2;
        final spacing = Responsive.spacing(context, 12);
        final tileWidth =
            (constraints.maxWidth - (spacing * (columns - 1))) / columns;

        return Column(
          crossAxisAlignment: .stretch,
          children: [
            Wrap(
              spacing: spacing,
              runSpacing: spacing,
              children: [
                for (final item in kpis)
                  SizedBox(
                    width: tileWidth,
                    child: _HomeKpiCard(item: item),
                  ),
              ],
            ),

            const SizedBox(height: 12),

            CustomContainer(
              padding: const .symmetric(horizontal: 14, vertical: 14),
              borderRadius: 16,
              child: isTablet
                  ? Row(
                      children: [
                        Expanded(
                          child: _CatalogMiniStat(
                            icon: Icons.fastfood_rounded,
                            color: AnalyticsOverviewSection._violet,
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
                        ),
                        _VerticalSeparator(),
                        Expanded(
                          child: _CatalogMiniStat(
                            icon: Icons.campaign_rounded,
                            color: AnalyticsOverviewSection._amber,
                            label: l10n.activeBanners,
                            value: AppLocalization.formatNumber(
                              catalog.bannersActive,
                              context: context,
                            ),
                            sublabel: l10n.interactionsLabel(
                              AppLocalization.formatNumber(
                                bannerClicks,
                                context: context,
                              ),
                            ),
                          ),
                        ),
                        _VerticalSeparator(),
                        Expanded(
                          child: _CatalogMiniStat(
                            icon: Icons.bolt_rounded,
                            color: constants.neonBlue,
                            label: l10n.totalEvents,
                            value: AppLocalization.formatNumber(
                              events.totalEvents,
                              context: context,
                            ),
                            sublabel:
                                '${AppLocalization.formatNumber(events.uniqueSessions, context: context)} ${l10n.uniqueSessions}',
                          ),
                        ),
                      ],
                    )
                  : Row(
                      children: [
                        Expanded(
                          child: _CatalogMiniStat(
                            icon: Icons.fastfood_rounded,
                            color: AnalyticsOverviewSection._violet,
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
                        ),
                        _VerticalSeparator(),
                        Expanded(
                          child: _CatalogMiniStat(
                            icon: Icons.campaign_rounded,
                            color: AnalyticsOverviewSection._amber,
                            label: l10n.bannerClicks,
                            value: AppLocalization.formatNumber(
                              bannerClicks,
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
                        ),
                        _VerticalSeparator(),
                        Expanded(
                          child: _CatalogMiniStat(
                            icon: Icons.bolt_rounded,
                            color: constants.neonBlue,
                            label: l10n.totalEvents,
                            value: AppLocalization.formatNumber(
                              events.totalEvents,
                              context: context,
                            ),
                            sublabel:
                                '${AppLocalization.formatNumber(events.uniqueSessions, context: context)} ${l10n.uniqueSessions}',
                          ),
                        ),
                      ],
                    ),
            ),
          ],
        );
      },
    );
  }
}

class _KpiItem {
  const _KpiItem({
    required this.icon,
    required this.color,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final Color color;
  final String label;
  final String value;
}

class _HomeKpiCard extends StatelessWidget {
  const _HomeKpiCard({required this.item});

  final _KpiItem item;

  @override
  Widget build(BuildContext context) {
    final isDark = AppTheme().isDark(context);
    final iconBoxSize = Responsive.w(context, 38, min: 32, max: 44);
    return CustomContainer(
      padding: .all(Responsive.spacing(context, 12)),
      borderRadius: Responsive.radius(context, 16),
      child: Column(
        crossAxisAlignment: .start,
        mainAxisSize: .min,
        children: [
          Container(
            width: iconBoxSize,
            height: iconBoxSize,
            decoration: BoxDecoration(
              color: item.color.withValues(alpha: isDark ? 0.18 : 0.12),
              borderRadius: .circular(Responsive.radius(context, 10)),
            ),
            child: Icon(
              item.icon,
              color: item.color,
              size: Responsive.icon(context, 20),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            item.value,
            maxLines: 1,
            overflow: .ellipsis,
            style: AppText().bold24(context),
          ),
          const SizedBox(height: 2),
          Text(
            item.label,
            maxLines: 1,
            overflow: .ellipsis,
            style: AppText().smallTag(context),
          ),
        ],
      ),
    );
  }
}

class _CatalogMiniStat extends StatelessWidget {
  const _CatalogMiniStat({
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

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: .min,
      children: [
        Icon(icon, color: color, size: 18),
        const SizedBox(height: 6),
        Text(
          value,
          maxLines: 1,
          overflow: .ellipsis,
          style: AppText().bold18(context),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          maxLines: 1,
          overflow: .ellipsis,
          textAlign: .center,
          style: AppText().semiBold14(context).copyWith(fontSize: 12),
        ),
        const SizedBox(height: 2),
        Text(
          sublabel,
          maxLines: 1,
          overflow: .ellipsis,
          textAlign: .center,
          style: AppText().smallTag(context).copyWith(fontSize: 11),
        ),
      ],
    );
  }
}

class _VerticalSeparator extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      height: Responsive.h(context, 52, min: 42, max: 60),
      margin: .symmetric(horizontal: Responsive.spacing(context, 8)),
      color: AppTheme().borderColor(context),
    );
  }
}
