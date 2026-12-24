import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:resto_qr/Core/Entitlement/entitlement_model.dart';
import 'package:resto_qr/Core/Entitlement/feature_gate.dart';
import 'package:resto_qr/Core/Utils/app_constants.dart';
import 'package:resto_qr/Core/Utils/app_localiztion.dart';
import 'package:resto_qr/Core/Utils/app_text.dart';
import 'package:resto_qr/Core/Utils/assets.dart';
import 'package:resto_qr/Core/Utils/navigation.dart';
import 'package:resto_qr/Core/Utils/responsive.dart';
import 'package:resto_qr/Core/Utils/toast.dart';
import 'package:resto_qr/Core/Widgets/bloc_widget.dart';
import 'package:resto_qr/Core/Widgets/counter_widget.dart';
// import 'package:resto_qr/Core/Widgets/custom_text_field.dart';
import 'package:resto_qr/Core/Widgets/empty_state_widget.dart';
import 'package:resto_qr/Core/Widgets/sliver_sized_box.dart';
import 'package:resto_qr/Feature/Menu/Models/item_model.dart';
import 'package:resto_qr/Feature/Menu/View%20Model/Item%20Cubit/item_cubit.dart';
import 'package:resto_qr/Feature/Menu/View%20Model/Item%20Cubit/item_states.dart';
import 'package:resto_qr/Feature/Menu/Views/add_item_view.dart';
import 'package:resto_qr/Feature/Menu/Widgets/item_card.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ItemsView extends StatelessWidget {
  const ItemsView({super.key, required this.categoryName});

  final String categoryName;

  // Convert First to stateful widget
  // final TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalization.of(context);
    final hPad = Responsive.horizontalPaddingOf(context);
    return BlocListener<ItemCubit, ItemStates>(
      listener: _listener,
      child: Scaffold(
        body: ResponsiveConstrainedBody(
          maxWidth: 760,
          child: CustomScrollView(
            slivers: [
              SliverAppBar(
                title: Text(categoryName),
                centerTitle: true,
                floating: true,
                snap: true,
              ),

              SliverSizedBox(
                height: Responsive.vGap(context),
              ),

              SliverPadding(
                padding: .symmetric(horizontal: hPad),
              sliver: SliverMainAxisGroup(
                slivers: [
                  // SliverToBoxAdapter(child: _searchField()),

                  // const SliverSizedBox(height: 24),
                  SliverToBoxAdapter(
                    child: Row(
                      children: [
                        Text(
                          l10n.categoryItems,
                          style: AppText().semiBold18(context),
                        ),

                        const Spacer(),

                        BlocWidget<ItemCubit, ItemStates>(
                          buildWhen: (prev, curr) =>
                              curr is ItemsError ||
                              curr is ItemsEmpty ||
                              curr is ItemsLoading ||
                              curr is ItemsLoaded,

                          builder: (context, state) {
                            int count = state is ItemsLoaded
                                ? state.data.length
                                : 0;

                            return Skeletonizer(
                              enabled: state is ItemsLoading,
                              enableSwitchAnimation: true,
                              child: CounterWidget(count: count),
                            );
                          },
                        ),
                      ],
                    ),
                  ),

                  const SliverSizedBox(height: 6),

                  SliverToBoxAdapter(
                    child: Text(
                      l10n.itemInstructions,
                      style: AppText().caption(context),
                    ),
                  ),

                  const SliverSizedBox(height: 16),

                  BlocWidget<ItemCubit, ItemStates>(
                    isSliver: true,
                    buildWhen: (prev, curr) =>
                        curr is ItemsError ||
                        curr is ItemsEmpty ||
                        curr is ItemsLoading ||
                        curr is ItemsLoaded,

                    builder: (context, state) {
                      if (state is ItemsEmpty) {
                        return SliverFillRemaining(
                          hasScrollBody: false,
                          child: EmptyStateWidget(
                            title: l10n.noItems,
                            message: l10n.noItemsInCategory,
                          ),
                        );
                      } else if (state is ItemsError) {
                        return SliverFillRemaining(
                          hasScrollBody: false,
                          child: EmptyStateWidget(
                            title: l10n.error,
                            message: state.errorMessage,
                            image: Assets.imagesError,
                          ),
                        );
                      } else {
                        var data = state is ItemsLoading
                            ? List.generate(
                                4,
                                (index) => EmptyItemModel(),
                              )
                            : (state as ItemsLoaded).data;

                        return SliverMainAxisGroup(
                          slivers: [
                            Skeletonizer.sliver(
                              enabled: state is ItemsLoading,
                              child: SliverList.separated(
                                itemCount: data.length,
                                separatorBuilder: (_, _) =>
                                    const SizedBox(height: 16),
                                itemBuilder: (_, index) =>
                                    ItemCard(item: data[index]),
                              ),
                            ),

                            const SliverSizedBox(height: 32),
                          ],
                        );
                      }
                    },
                  ),
                ],
              ),
            ),
            ],
          ),
        ),
        floatingActionButton: addItemButton(context),
      ),
    );
  }

  void _listener(BuildContext context, ItemStates state) {
    final l10n = AppLocalization.of(context);
    if (state is ItemAdded) {
      Toast().showSuccess(
        title: l10n.itemAdded,
        description: l10n.itemAddedDescription,
      );
    } else if (state is ItemUpdated ||
        state is ItemDiscountUpdated ||
        state is ItemToggled) {
      Toast().showSuccess(
        title: l10n.itemUpdated,
        description: l10n.itemUpdatedDescription,
      );
    } else if (state is ItemDeleted) {
      Toast().showSuccess(
        title: l10n.itemDeleted,
        description: l10n.itemDeletedDescription,
      );
    } else if (state is ItemsError) {
      Toast().showError(
        title: l10n.error,
        description: state.errorMessage,
      );
    } else if (state is ItemAddError) {
      Toast().showError(
        title: l10n.error,
        description: state.errorMessage,
      );
    } else if (state is ItemUpdateError) {
      Toast().showError(
        title: l10n.error,
        description: state.errorMessage,
      );
    } else if (state is ItemDiscountError) {
      Toast().showError(
        title: l10n.error,
        description: state.errorMessage,
      );
    } else if (state is ItemDeleteError) {
      Toast().showError(
        title: l10n.error,
        description: state.errorMessage,
      );
    } else if (state is ItemToggleError) {
      Toast().showError(
        title: l10n.error,
        description: state.errorMessage,
      );
    }
  }

  Widget addItemButton(BuildContext context) {
    return FloatingActionButton(
      onPressed: () {
        final cubit = context.read<ItemCubit>();
        if (!context.guardLimit(
          PlanLimitKey.maxItems,
          currentCount: cubit.currentCount,
        )) {
          return;
        }
        Navigation().push(
          context,
          BlocProvider.value(
            value: cubit,
            child: AddItemView(),
          ),
        );
      },
      backgroundColor: AppConstants().neonBlue,
      shape: const CircleBorder(),
      child: const Icon(Icons.add, color: Colors.white),
    );
  }
}
