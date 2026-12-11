import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:resto_qr/Core/Utils/app_constants.dart';
import 'package:resto_qr/Core/Utils/app_localiztion.dart';
import 'package:resto_qr/Core/Utils/app_text.dart';
import 'package:resto_qr/Core/Utils/app_theme.dart';
import 'package:resto_qr/Core/Utils/assets.dart';
import 'package:resto_qr/Core/Utils/responsive.dart';
import 'package:resto_qr/Core/Widgets/empty_state_widget.dart';
import 'package:resto_qr/Core/Widgets/sliver_sized_box.dart';
import 'package:resto_qr/Feature/Home/Models/review_model.dart';
import 'package:resto_qr/Feature/Home/Repo/reviews_repo.dart';
import 'package:resto_qr/Feature/Home/View%20Model/Customer%20Reviews%20Cubit/customer_reviews_cubit.dart';
import 'package:resto_qr/Feature/Home/View%20Model/Customer%20Reviews%20Cubit/customer_reviews_state.dart';
import 'package:resto_qr/Feature/Home/Widgets/rating_distribution_card.dart';
import 'package:resto_qr/Feature/Home/Widgets/review_card.dart';
import 'package:skeletonizer/skeletonizer.dart';

class CustomerReviewsView extends StatefulWidget {
  const CustomerReviewsView({
    super.key,
    required this.restaurantName,
  });

  final String restaurantName;

  @override
  State<CustomerReviewsView> createState() => _CustomerReviewsViewState();
}

class _CustomerReviewsViewState extends State<CustomerReviewsView> {
  final ScrollController _scrollController = .new();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final cubit = context.read<CustomerReviewsCubit>();
    final state = cubit.state;
    if (state.isLoading ||
        state.isLoadingMore ||
        !state.hasMore ||
        state.reviews.length < ReviewsRepo.pageSize) {
      return;
    }
    final position = _scrollController.position;
    if (position.maxScrollExtent <= 0) return;
    if (position.pixels >= position.maxScrollExtent * 0.7) {
      cubit.loadMore();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalization.of(context);
    final hPad = Responsive.horizontalPadding(MediaQuery.sizeOf(context).width);
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: Column(
          crossAxisAlignment: .start,
          mainAxisSize: .min,
          children: [
            Text(
              l10n.customerReviews,
              maxLines: 1,
              overflow: .ellipsis,
              style: AppText().bold18(context),
            ),
            if (widget.restaurantName.trim().isNotEmpty)
              Text(
                widget.restaurantName,
                maxLines: 1,
                overflow: .ellipsis,
                style: AppText().smallTag(context),
              ),
          ],
        ),
      ),
      body: ResponsiveConstrainedBody(
        maxWidth: 760,
        child: CustomScrollView(
          controller: _scrollController,
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
          slivers: [
            SliverSizedBox(height: Responsive.h(context, 16, min: 12, max: 20)),

            SliverPadding(
              padding: .symmetric(horizontal: hPad),
              sliver: SliverToBoxAdapter(
                child:
                    BlocBuilder<CustomerReviewsCubit, CustomerReviewsState>(
                      buildWhen: (prev, curr) =>
                          prev.summary != curr.summary ||
                          prev.isSummaryLoading != curr.isSummaryLoading,
                      builder: (context, state) {
                        return Skeletonizer(
                          enabled: state.isSummaryLoading,
                          child: RatingDistributionCard(
                            summary: state.isSummaryLoading
                                ? const RatingSummaryModel.empty()
                                : state.summary,
                          ),
                        );
                      },
                    ),
              ),
            ),

            SliverSizedBox(height: Responsive.h(context, 16, min: 12, max: 20)),

            SliverToBoxAdapter(
              child: BlocBuilder<CustomerReviewsCubit, CustomerReviewsState>(
                buildWhen: (prev, curr) =>
                    prev.selectedStar != curr.selectedStar ||
                    prev.isSummaryLoading != curr.isSummaryLoading,
                builder: (context, state) {
                  return Skeletonizer(
                    enabled: state.isSummaryLoading,
                    child: _StarFilterPills(
                      selectedStar: state.selectedStar,
                      onSelected: state.isSummaryLoading
                          ? (_) {}
                          : (star) => context
                              .read<CustomerReviewsCubit>()
                              .selectStarFilter(star),
                    ),
                  );
                },
              ),
            ),

            SliverSizedBox(height: Responsive.h(context, 16, min: 12, max: 20)),

            SliverPadding(
              padding: .symmetric(horizontal: hPad),
            sliver: BlocBuilder<CustomerReviewsCubit, CustomerReviewsState>(
              buildWhen: (prev, curr) =>
                  prev.reviews != curr.reviews ||
                  prev.isLoading != curr.isLoading ||
                  prev.errorMessage != curr.errorMessage ||
                  prev.selectedStar != curr.selectedStar,
              builder: (context, state) {
                if (state.isLoading) {
                  return Skeletonizer.sliver(
                    enabled: true,
                    child: SliverList.separated(
                      itemCount: 6,
                      separatorBuilder: (_, _) => const SizedBox(height: 12),
                      itemBuilder: (_, _) =>
                          const ReviewCard(review: EmptyReviewModel()),
                    ),
                  );
                }

                if (state.errorMessage != null && state.reviews.isEmpty) {
                  return SliverFillRemaining(
                    hasScrollBody: false,
                    child: EmptyStateWidget(
                      title: l10n.error,
                      message: state.errorMessage!,
                      image: Assets.imagesError,
                    ),
                  );
                }

                if (state.reviews.isEmpty) {
                  return SliverFillRemaining(
                    hasScrollBody: false,
                    child: EmptyStateWidget(
                      title: l10n.noReviewsYet,
                      message: state.selectedStar != null
                          ? l10n.noReviewsForFilter
                          : l10n.ratingsAndReviewsDescription,
                    ),
                  );
                }

                return SliverList.separated(
                  itemCount: state.reviews.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final review = state.reviews[index];
                    return ReviewCard(
                      key: ValueKey(review.id),
                      review: review,
                    );
                  },
                );
              },
            ),
          ),

          SliverToBoxAdapter(
            child: BlocSelector<CustomerReviewsCubit, CustomerReviewsState, bool>(
              selector: (state) => state.isLoadingMore,
              builder: (context, isLoadingMore) {
                if (!isLoadingMore) {
                  return const SizedBox(height: 32);
                }
                return Padding(
                  padding: const .symmetric(vertical: 20),
                  child: Center(
                    child: SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.5,
                        color: AppConstants().neonBlue,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          ],
        ),
      ),
    );
  }
}

class _StarFilterPills extends StatelessWidget {
  const _StarFilterPills({
    required this.selectedStar,
    required this.onSelected,
  });

  final int? selectedStar;
  final ValueChanged<int?> onSelected;

  static const List<int?> _options = [null, 5, 4, 3, 2, 1];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalization.of(context);
    final theme = AppTheme();
    final neonBlue = AppConstants().neonBlue;
    final hPad = Responsive.horizontalPadding(MediaQuery.sizeOf(context).width);

    return SizedBox(
      height: Responsive.w(context, 38, min: 34, max: 44),
      child: ListView.separated(
        scrollDirection: .horizontal,
        physics: const BouncingScrollPhysics(),
        padding: .symmetric(horizontal: hPad),
        itemCount: _options.length,
        separatorBuilder: (_, _) => SizedBox(
          width: Responsive.spacing(context, 8),
        ),
        itemBuilder: (context, index) {
          final star = _options[index];
          final isSelected = selectedStar == star;
          final fgColor = isSelected ? Colors.white : theme.primaryText(context);

          return InkWell(
            onTap: () => onSelected(star),
            borderRadius: .circular(20),
            child: AnimatedContainer(
              duration: const .new(milliseconds: 180),
              padding: .symmetric(
                horizontal: Responsive.spacing(context, 14),
                vertical: Responsive.spacing(context, 7),
              ),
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
                children: [
                  Text(
                    star == null
                        ? l10n.all
                        : AppLocalization.formatNumber(star, context: context),
                    style: AppText().semiBold14(context, fgColor),
                  ),
                  if (star != null) ...[
                    const SizedBox(width: 4),
                    Icon(
                      Icons.star_rounded,
                      size: 15,
                      color: fgColor,
                    ),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
