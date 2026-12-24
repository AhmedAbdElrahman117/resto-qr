import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:resto_qr/Core/Entitlement/entitlement_cubit.dart';
import 'package:resto_qr/Core/Entitlement/entitlement_model.dart';
import 'package:resto_qr/Core/Entitlement/feature_gate.dart';
import 'package:resto_qr/Core/Utils/app_constants.dart';
import 'package:resto_qr/Core/Utils/app_localiztion.dart';
import 'package:resto_qr/Core/Utils/app_text.dart';
import 'package:resto_qr/Core/Utils/navigation.dart';
import 'package:resto_qr/Core/Utils/responsive.dart';
import 'package:resto_qr/Core/Widgets/bloc_widget.dart';
import 'package:resto_qr/Core/Widgets/sliver_sized_box.dart';
import 'package:resto_qr/Feature/Auth/View%20Model/Login%20Cubit/login_cubit.dart';
import 'package:resto_qr/Feature/Home/Models/review_model.dart';
import 'package:resto_qr/Feature/Home/View%20Model/Analytics%20Cubit/analytics_details_cubit.dart';
import 'package:resto_qr/Feature/Home/View%20Model/Customer%20Reviews%20Cubit/customer_reviews_cubit.dart';
import 'package:resto_qr/Feature/Home/View%20Model/Home%20Cubit/home_cubit.dart';
import 'package:resto_qr/Feature/Home/View%20Model/Home%20Cubit/home_state.dart';
import 'package:resto_qr/Feature/Home/View%20Model/Top%20Items%20Cubit/top_items_cubit.dart';
import 'package:resto_qr/Feature/Home/Views/analytics_details_view.dart';
import 'package:resto_qr/Feature/Home/Views/customer_reviews_view.dart';
import 'package:resto_qr/Feature/Home/Views/top_items_view.dart';
import 'package:resto_qr/Feature/Home/Widgets/analytics_overview_section.dart';
import 'package:resto_qr/Feature/Home/Widgets/home_app_bar.dart';
import 'package:resto_qr/Feature/Home/Widgets/rating_summary_card.dart';
import 'package:resto_qr/Feature/Home/Widgets/review_card.dart';
import 'package:resto_qr/Feature/Home/Widgets/top_banners_card.dart';
import 'package:resto_qr/Feature/Home/Widgets/top_item_tile.dart';
import 'package:resto_qr/Feature/Menu/Models/item_model.dart';
import 'package:resto_qr/Feature/Subscription/Widgets/billing_issue_banner.dart';
import 'package:resto_qr/Feature/Website/Banners/Models/banner_model.dart';
import 'package:resto_qr/Feature/Website/Banners/View%20Model/banner_cubit.dart';
import 'package:resto_qr/Feature/Website/Banners/banner_management_page.dart';
import 'package:skeletonizer/skeletonizer.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  static const double _maxContentWidth = 960;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool _promoBannerDismissed = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalization.of(context);
    final hPad = Responsive.horizontalPaddingOf(context);
    final sectionGap = Responsive.h(context, 28, min: 20, max: 34);
    final bannersHeight = Responsive.w(context, 156, min: 132, max: 184);

    return Scaffold(
      body: SafeArea(
        left: false,
        right: false,
        bottom: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: HomePage._maxContentWidth,
            ),
            child: CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                SliverPadding(
                  padding: .fromLTRB(
                    hPad,
                    Responsive.h(context, 18, min: 12, max: 22),
                    hPad,
                    0,
                  ),
                  sliver: SliverToBoxAdapter(
                    child: HomeAppBar(),
                  ),
                ),

                SliverPadding(
                  padding: .symmetric(horizontal: hPad),
                  sliver: SliverToBoxAdapter(
                    child: BlocBuilder<EntitlementCubit, EntitlementState>(
                      builder: (context, entState) {
                        final ent = entState.entitlement;
                        if (ent.hasPaymentIssue) {
                          return Padding(
                            padding: .only(top: Responsive.gapMd(context)),
                            child: BillingIssueBanner(entitlement: ent),
                          );
                        }
                        if (!_promoBannerDismissed &&
                            ent.isFreePromo &&
                            ent.showFreePromoBanner &&
                            ent.freePromoEndsAt != null) {
                          return Padding(
                            padding: .only(top: Responsive.gapMd(context)),
                            child: FreePromoLaunchBanner(
                              entitlement: ent,
                              onDismiss: () {
                                setState(() => _promoBannerDismissed = true);
                              },
                            ),
                          );
                        }
                        return const SizedBox.shrink();
                      },
                    ),
                  ),
                ),

                SliverSizedBox(height: sectionGap),

                SliverPadding(
                  padding: .symmetric(horizontal: hPad),
                  sliver: SliverMainAxisGroup(
                    slivers: [
                      SliverToBoxAdapter(
                        child: sectionHeader(
                          context,
                          l10n.analyticsOverview,
                          () {
                            final user = context.read<LoginCubit>().state.user;
                            final homeCubit = context.read<HomeCubit>();
                            Navigation().push(
                              context,
                              BlocProvider(
                                create: (_) => AnalyticsDetailsCubit(
                                  restaurantId: user.restaurantID!,
                                  menuId: user.menuId!,
                                  initialAnalytics: homeCubit.latestAnalytics,
                                ),
                                child: AnalyticsDetailsView(
                                  restaurantName: user.restaurantName,
                                ),
                              ),
                            );
                          },
                          lockedFeature: AppFeature.analyticsDetails,
                        ),
                      ),

                      const SliverSizedBox(height: 4),

                      SliverToBoxAdapter(
                        child: Text(
                          l10n.analyticsOverviewDescription,
                          style: AppText().caption(context),
                        ),
                      ),

                      const SliverSizedBox(height: 16),

                      const SliverToBoxAdapter(
                        child: AnalyticsOverviewSection(),
                      ),

                      const SliverSizedBox(height: 32),

                      SliverToBoxAdapter(
                        child: sectionHeader(
                          context,
                          l10n.topItems,
                          () => Navigation().push(
                            context,
                            BlocProvider(
                              create: (context) => TopItemsCubit(
                                restaurantId: context
                                    .read<LoginCubit>()
                                    .state
                                    .user
                                    .restaurantID!,
                              ),
                              child: TopItemsView(),
                            ),
                          ),
                        ),
                      ),

                      const SliverSizedBox(height: 4),

                      SliverToBoxAdapter(
                        child: Text(
                          l10n.topItemsDescription,
                          style: AppText().caption(context),
                        ),
                      ),

                      const SliverSizedBox(height: 16),

                      BlocWidget<HomeCubit, HomeState>(
                        isSliver: true,
                        buildWhen: (prev, curr) =>
                            curr is TopItemsLoadingState ||
                            curr is TopItemsLoadedState ||
                            curr is TopItemsErrorState ||
                            curr is TopItemsEmptyState,
                        emptyBuilder: (context, state) => SliverToBoxAdapter(
                          child: Padding(
                            padding: const .symmetric(vertical: 24),
                            child: Center(
                              child: Text(
                                l10n.noItemsFound,
                                style: AppText().caption(context),
                              ),
                            ),
                          ),
                        ),
                        errorBuilder: (context, state) => SliverToBoxAdapter(
                          child: Padding(
                            padding: const .symmetric(vertical: 24),
                            child: Center(
                              child: Text(
                                l10n.errorLoadingTopItems,
                                style: AppText().caption(context),
                              ),
                            ),
                          ),
                        ),
                        loadingBuilder: (context, state) => loadingList(
                          child: TopItemTile(
                            rank: AppLocalization.formatNumber(
                              1,
                              context: context,
                            ),
                            item: EmptyItemModel(),
                          ),
                        ),
                        childBuilder: (context, state) {
                          final data = state.data as List<ItemModel>;

                          return SliverToBoxAdapter(
                            child: Column(
                              spacing: 12,
                              children: [
                                for (var index = 0; index < data.length; index++)
                                  TopItemTile(
                                    key: ValueKey(data[index].id ?? index),
                                    rank: AppLocalization.formatNumber(
                                      index + 1,
                                      context: context,
                                    ),
                                    item: data[index],
                                  ),
                              ],
                            ),
                          );
                        },
                      ),

                      const SliverSizedBox(height: 32),

                      SliverToBoxAdapter(
                        child: sectionHeader(
                          context,
                          l10n.activeBanners,
                          () => Navigation().push(
                            context,
                            BlocProvider(
                              create: (context) => BannerCubit(
                                menuID: context
                                    .read<LoginCubit>()
                                    .state
                                    .user
                                    .menuId!,
                              ),
                              child: BannerManagementPage(),
                            ),
                          ),
                          lockedFeature: AppFeature.promotionalBanners,
                        ),
                      ),

                      const SliverSizedBox(height: 4),

                      SliverToBoxAdapter(
                        child: Text(
                          l10n.activeBannersDescription,
                          style: AppText().caption(context),
                        ),
                      ),

                      const SliverSizedBox(height: 16),

                      BlocWidget<HomeCubit, HomeState>(
                        isSliver: true,
                        buildWhen: (prev, curr) =>
                            curr is BannersLoadingState ||
                            curr is BannersLoadedState ||
                            curr is BannersErrorState ||
                            curr is BannersEmptyState,
                        errorBuilder: (context, state) => SliverToBoxAdapter(
                          child: Padding(
                            padding: const .symmetric(vertical: 24),
                            child: Center(
                              child: Text(
                                l10n.failedToLoadBanners,
                                style: AppText().caption(context),
                              ),
                            ),
                          ),
                        ),
                        emptyBuilder: (context, state) => SliverToBoxAdapter(
                          child: Padding(
                            padding: const .symmetric(vertical: 24),
                            child: Center(
                              child: Text(
                                l10n.noActiveBanners,
                                style: AppText().caption(context),
                              ),
                            ),
                          ),
                        ),
                        loadingBuilder: (context, state) => SliverToBoxAdapter(
                          child: SizedBox(
                            height: bannersHeight,
                            child: ListView.separated(
                              scrollDirection: .horizontal,
                              physics: const BouncingScrollPhysics(),
                              itemCount: 4,
                              separatorBuilder: (context, index) => SizedBox(
                                width: Responsive.spacing(context, 14),
                              ),
                              itemBuilder: (context, index) {
                                return Skeletonizer(
                                  enabled: true,
                                  child: TopBannersCard(
                                    banner: EmptyBannerModel(),
                                    index: index + 1,
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                        childBuilder: (context, state) {
                          var data = state.data as List<BannerModel>;

                          return SliverToBoxAdapter(
                            child: SizedBox(
                              height: bannersHeight,
                              child: ListView.separated(
                                scrollDirection: .horizontal,
                                physics: const BouncingScrollPhysics(),
                                itemCount: data.length,
                                separatorBuilder: (context, index) => SizedBox(
                                  width: Responsive.spacing(context, 14),
                                ),
                                itemBuilder: (context, index) {
                                  return TopBannersCard(
                                    banner: data[index],
                                    index: index + 1,
                                  );
                                },
                              ),
                            ),
                          );
                        },
                      ),

                      const SliverSizedBox(height: 32),

                      SliverToBoxAdapter(
                        child: sectionHeader(
                          context,
                          l10n.ratingsAndReviews,
                          () {
                            final user = context.read<LoginCubit>().state.user;
                            Navigation().push(
                              context,
                              BlocProvider(
                                create: (_) => CustomerReviewsCubit(
                                  restaurantId: user.restaurantID!,
                                ),
                                child: CustomerReviewsView(
                                  restaurantName: user.restaurantName,
                                ),
                              ),
                            );
                          },
                          lockedFeature: AppFeature.customerReviews,
                        ),
                      ),

                      const SliverSizedBox(height: 4),

                      SliverToBoxAdapter(
                        child: Text(
                          l10n.ratingsAndReviewsDescription,
                          style: AppText().caption(context),
                        ),
                      ),

                      const SliverSizedBox(height: 16),

                      BlocWidget<HomeCubit, HomeState>(
                        isSliver: true,
                        buildWhen: (prev, curr) =>
                            curr is ReviewsLoadingState ||
                            curr is ReviewsLoadedState ||
                            curr is ReviewsErrorState ||
                            curr is ReviewsEmptyState,
                        emptyBuilder: (context, state) => SliverToBoxAdapter(
                          child: Padding(
                            padding: const .symmetric(vertical: 24),
                            child: Center(
                              child: Text(
                                l10n.noReviewsYet,
                                style: AppText().caption(context),
                              ),
                            ),
                          ),
                        ),
                        errorBuilder: (context, state) => SliverToBoxAdapter(
                          child: Padding(
                            padding: const .symmetric(vertical: 24),
                            child: Center(
                              child: Text(
                                l10n.failedToLoadReviews,
                                style: AppText().caption(context),
                              ),
                            ),
                          ),
                        ),
                        loadingBuilder: (context, state) => SliverToBoxAdapter(
                          child: Skeletonizer(
                            enabled: true,
                            child: Column(
                              spacing: 12,
                              children: const [
                                RatingSummaryCard(
                                  summary: RatingSummaryModel.empty(),
                                ),
                                ReviewCard(review: EmptyReviewModel()),
                                ReviewCard(review: EmptyReviewModel()),
                                ReviewCard(review: EmptyReviewModel()),
                              ],
                            ),
                          ),
                        ),
                        childBuilder: (context, state) {
                          final data = state.data as HomeReviewsData;
                          return SliverToBoxAdapter(
                            child: Column(
                              spacing: 12,
                              children: [
                                RatingSummaryCard(
                                  summary: data.summary,
                                ),
                                for (final review in data.reviews)
                                  ReviewCard(
                                    key: ValueKey(review.id),
                                    review: review,
                                  ),
                              ],
                            ),
                          );
                        },
                      ),

                      const SliverSizedBox(height: 32),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget loadingList({required Widget child}) {
    return SliverToBoxAdapter(
      child: Skeletonizer(
        enabled: true,
        child: Column(
          spacing: 12,
          children: List.generate(5, (_) => child),
        ),
      ),
    );
  }

  Widget sectionHeader(
    BuildContext context,
    String title,
    void Function() onPressed, {
    AppFeature? lockedFeature,
  }) {
    final isLocked =
        lockedFeature != null && !context.watchCanUseFeature(lockedFeature);
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            maxLines: 1,
            overflow: .ellipsis,
            style: AppText().semiBold18(context),
          ),
        ),
        _buildShowAllButton(
          context,
          () {
            if (lockedFeature != null && !context.guardFeature(lockedFeature)) {
              return;
            }
            onPressed();
          },
          isLocked: isLocked,
        ),
      ],
    );
  }

  Widget _buildShowAllButton(
    BuildContext context,
    VoidCallback onPressed, {
    bool isLocked = false,
  }) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        foregroundColor: AppConstants().neonBlue,
        padding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 6,
        ),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
      child: Row(
        mainAxisSize: .min,
        spacing: 4,
        children: [
          if (isLocked)
            Icon(
              Icons.lock_rounded,
              size: Responsive.icon(context, 14, min: 13, max: 16),
              color: AppConstants().neonBlue,
            ),
          Text(
            AppLocalization.of(context).showAll,
            style: AppText().semiBold14(context, AppConstants().neonBlue),
          ),
        ],
      ),
    );
  }
}
