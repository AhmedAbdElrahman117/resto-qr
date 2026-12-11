import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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
import 'package:resto_qr/Feature/Website/Banners/Models/banner_model.dart';
import 'package:resto_qr/Feature/Website/Banners/View%20Model/banner_cubit.dart';
import 'package:resto_qr/Feature/Website/Banners/banner_management_page.dart';
import 'package:skeletonizer/skeletonizer.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const double _maxContentWidth = 960;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalization.of(context);
    final hPad = Responsive.horizontalPadding(MediaQuery.sizeOf(context).width);
    final sectionGap = Responsive.h(context, 28, min: 20, max: 34);
    final bannersHeight = Responsive.w(context, 156, min: 132, max: 184);

    return Scaffold(
      body: SafeArea(
        left: false,
        right: false,
        bottom: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: _maxContentWidth),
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
                        emptyBuilder: (context, state) => SliverFillRemaining(
                          hasScrollBody: false,
                          child: Center(
                            child: Text(
                              l10n.noItemsFound,
                              style: AppText().caption(context),
                            ),
                          ),
                        ),
                        errorBuilder: (context, state) => SliverFillRemaining(
                          hasScrollBody: false,
                          child: Center(
                            child: Text(
                              l10n.errorLoadingTopItems,
                              style: AppText().caption(context),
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
                          var data = state.data as List<ItemModel>;

                          return SliverList.separated(
                            itemCount: data.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: 12),
                            itemBuilder: (context, index) => TopItemTile(
                              rank: AppLocalization.formatNumber(
                                index + 1,
                                context: context,
                              ),
                              item: data[index],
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
                        errorBuilder: (context, state) => SliverFillRemaining(
                          hasScrollBody: false,
                          child: Center(
                            child: Text(
                              l10n.failedToLoadBanners,
                              style: AppText().caption(context),
                            ),
                          ),
                        ),
                        emptyBuilder: (context, state) => SliverFillRemaining(
                          hasScrollBody: false,
                          child: Center(
                            child: Text(
                              l10n.noActiveBanners,
                              style: AppText().caption(context),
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
                        emptyBuilder: (context, state) => SliverFillRemaining(
                          hasScrollBody: false,
                          child: Center(
                            child: Text(
                              l10n.noReviewsYet,
                              style: AppText().caption(context),
                            ),
                          ),
                        ),
                        errorBuilder: (context, state) => SliverFillRemaining(
                          hasScrollBody: false,
                          child: Center(
                            child: Text(
                              l10n.failedToLoadReviews,
                              style: AppText().caption(context),
                            ),
                          ),
                        ),
                        loadingBuilder: (context, state) => Skeletonizer.sliver(
                          enabled: true,
                          child: SliverMainAxisGroup(
                            slivers: [
                              const SliverToBoxAdapter(
                                child: RatingSummaryCard(
                                  summary: RatingSummaryModel.empty(),
                                ),
                              ),
                              const SliverSizedBox(height: 12),
                              SliverList.separated(
                                itemCount: 3,
                                separatorBuilder: (_, _) =>
                                    const SizedBox(height: 12),
                                itemBuilder: (_, _) => const ReviewCard(
                                  review: EmptyReviewModel(),
                                ),
                              ),
                            ],
                          ),
                        ),
                        childBuilder: (context, state) {
                          final data = state.data as HomeReviewsData;
                          return SliverMainAxisGroup(
                            slivers: [
                              SliverToBoxAdapter(
                                child: RatingSummaryCard(
                                  summary: data.summary,
                                ),
                              ),
                              const SliverSizedBox(height: 12),
                              SliverList.separated(
                                itemCount: data.reviews.length,
                                separatorBuilder: (_, _) =>
                                    const SizedBox(height: 12),
                                itemBuilder: (context, index) {
                                  final review = data.reviews[index];
                                  return ReviewCard(
                                    key: ValueKey(review.id),
                                    review: review,
                                  );
                                },
                              ),
                            ],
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
    return Skeletonizer.sliver(
      enabled: true,
      child: SliverList.separated(
        itemCount: 5,
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (context, index) => child,
      ),
    );
  }

  Widget sectionHeader(
    BuildContext context,
    String title,
    void Function() onPressed,
  ) {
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
        _buildShowAllButton(context, onPressed),
      ],
    );
  }

  Widget _buildShowAllButton(BuildContext context, VoidCallback onPressed) {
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
      child: Text(
        AppLocalization.of(context).showAll,
        style: AppText().semiBold14(context, AppConstants().neonBlue),
      ),
    );
  }
}
