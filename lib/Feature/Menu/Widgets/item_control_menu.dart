import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:resto_qr/Core/Dialogs/general_dialog.dart';
import 'package:resto_qr/Core/Entitlement/entitlement_model.dart';
import 'package:resto_qr/Core/Entitlement/feature_gate.dart';
import 'package:resto_qr/Core/Utils/app_constants.dart';
import 'package:resto_qr/Core/Utils/app_dialogs.dart';
import 'package:resto_qr/Core/Utils/app_localiztion.dart';
import 'package:resto_qr/Core/Utils/app_text.dart';
import 'package:resto_qr/Core/Utils/navigation.dart';
import 'package:resto_qr/Core/Utils/responsive.dart';
import 'package:resto_qr/Core/Widgets/bloc_widget.dart';
import 'package:resto_qr/Core/Widgets/custom_dialog.dart';
import 'package:resto_qr/Core/Widgets/custom_switch_tile.dart';
import 'package:resto_qr/Feature/Menu/Dialogs/add_discount_dialog.dart';
import 'package:resto_qr/Feature/Menu/Models/item_model.dart';
import 'package:resto_qr/Feature/Menu/View%20Model/Item%20Cubit/item_cubit.dart';
import 'package:resto_qr/Feature/Menu/View%20Model/Item%20Cubit/item_states.dart';
import 'package:resto_qr/Feature/Menu/Views/add_item_view.dart';

class ItemControlMenu extends StatelessWidget {
  const ItemControlMenu({
    super.key,
    required this.item,
  });

  final ItemModel item;

  bool _isAnyActionLoading(ItemStates state) =>
      state is ItemToggleLoading ||
      state is ItemDiscountLoading ||
      state is ItemDeleteLoading;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalization.of(context);
    final cubit = context.read<ItemCubit>();

    return BlocListener<ItemCubit, ItemStates>(
      listener: (context, state) {
        if (state is ItemDiscountUpdated || state is ItemDeleted) {
          Navigation().pop(context);
        }
      },
      child: CustomDialog(
        padding: .zero,
        child: Column(
          mainAxisSize: .min,
          children: [
            header(context),

            const Divider(height: 1),

            BlocWidget<ItemCubit, ItemStates>(
              buildWhen: (prev, curr) =>
                  curr is ItemToggleLoading ||
                  curr is ItemToggled ||
                  curr is ItemToggleError,
              listener: (context, state) {
                if (state is ItemToggled) {
                  item.isVisible = state.isActive;
                }
              },
              builder: (context, state) {
                final isLoading = state is ItemToggleLoading;
                return CustomSwitchTile(
                  key: ValueKey(item.isVisible),
                  initialValue: item.isVisible,
                  title: l10n.itemVisibleToCustomers,
                  color: AppConstants().neonBlue,
                  secondry: isLoading
                      ? CircularProgressIndicator.adaptive(
                          backgroundColor: AppConstants().neonBlue,
                        )
                      : const Icon(Icons.visibility_outlined),
                  contentPadding: const .symmetric(
                    horizontal: 24,
                    vertical: 8,
                  ),
                  radius: 0,
                  onToggle: isLoading
                      ? null
                      : (newValue) {
                          cubit.toggleAvailability(
                            item: item,
                            isVisible: newValue,
                          );
                        },
                );
              },
            ),

            const Divider(height: 1),

            BlocWidget<ItemCubit, ItemStates>(
              buildWhen: (prev, curr) =>
                  curr is ItemDiscountLoading ||
                  curr is ItemDiscountUpdated ||
                  curr is ItemDiscountError,
              builder: (context, state) {
                final isLoading =
                    state is ItemDiscountLoading && !state.isRemoving;
                final isDiscountLocked =
                    !context.watchCanUseFeature(AppFeature.itemDiscounts);
                return optionTile(
                  context: context,
                  icon: Icons.discount,
                  title: item.discount == null
                      ? l10n.applyDiscount
                      : l10n.updateDiscount,
                  isLoading: isLoading,
                  isLocked: isDiscountLocked,
                  onTap: () async {
                    if (!context.guardFeature(AppFeature.itemDiscounts)) return;
                    final res = await AppDialogs().showDialog(
                      context: context,
                      child: AddDiscountDialog(
                        currentPrice: item.price,
                        currentDiscount: item.discount,
                        currentExpiry: item.expiresAt,
                      ),
                    );

                    if (res != null) {
                      cubit.updateItemDiscount(
                        item: item.copyWith(
                          discount: () => res['discount'].toString(),
                          expiresAt: () => res['expiresAt'],
                          discountPercent: () => res['discountPercentage'],
                        ),
                      );
                    }
                  },
                );
              },
            ),

            if (item.discount != null) ...[
              const Divider(height: 1),

              BlocWidget<ItemCubit, ItemStates>(
                buildWhen: (prev, curr) =>
                    curr is ItemDiscountLoading ||
                    curr is ItemDiscountUpdated ||
                    curr is ItemDiscountError,
                builder: (context, state) {
                  final isLoading =
                      state is ItemDiscountLoading && state.isRemoving;
                  return optionTile(
                    context: context,
                    icon: Icons.remove,
                    title: l10n.removeDiscountTitle,
                    isLoading: isLoading,
                    onTap: () {
                      AppDialogs().showDialog(
                        context: context,
                        child: GeneralDialog(
                          title: l10n.removeDiscountTitle,
                          message: l10n.removeDiscountConfirmation,
                          confirmButtonIcon: Icons.discount_outlined,
                          onConfirm: (dialogContext) {
                            Navigation().pop(dialogContext);
                            cubit.updateItemDiscount(
                              item: item.copyWith(
                                discount: () => null,
                                expiresAt: () => null,
                                discountPercent: () => null,
                              ),
                              isRemoving: true,
                            );
                          },
                        ),
                      );
                    },
                  );
                },
              ),
            ],

            const Divider(height: 1),

            optionTile(
              context: context,
              icon: Icons.edit_outlined,
              title: l10n.editItemDetails,
              onTap: () {
                Navigation().push(
                  context,
                  BlocProvider.value(
                    value: cubit,
                    child: AddItemView(currentItem: item),
                  ),
                );
              },
            ),

            const Divider(height: 1),

            BlocWidget<ItemCubit, ItemStates>(
              buildWhen: (prev, curr) =>
                  curr is ItemDeleteLoading ||
                  curr is ItemDeleted ||
                  curr is ItemDeleteError,
              builder: (context, state) {
                return optionTile(
                  context: context,
                  icon: Icons.delete_outline,
                  title: l10n.deleteItem,
                  color: AppConstants().errorRed,
                  isLoading: state is ItemDeleteLoading,
                  borderRadius: const BorderRadiusDirectional.only(
                    bottomEnd: .circular(12),
                    bottomStart: .circular(12),
                  ),
                  onTap: () {
                    AppDialogs().showDialog(
                      context: context,
                      child: GeneralDialog(
                        onConfirm: (dialogContext) {
                          Navigation().pop(dialogContext);
                          cubit.deleteItem(item: item);
                        },
                      ),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget optionTile({
    required BuildContext context,
    required IconData icon,
    required String title,
    Color? color,
    BorderRadiusGeometry? borderRadius,
    void Function()? onTap,
    bool isLoading = false,
    bool isLocked = false,
  }) {
    return ListTile(
      contentPadding: Responsive.listTilePadding(context),
      leading: isLoading
          ? SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator.adaptive(
                strokeWidth: 2.5,
                backgroundColor: color ?? AppConstants().neonBlue,
              ),
            )
          : Icon(icon, color: color),
      title: Text(
        title,
        style: AppText().bold16(context).copyWith(color: color),
      ),
      trailing: isLocked
          ? Icon(
              Icons.lock_rounded,
              color: AppConstants().neonBlue,
              size: Responsive.iconMd(context),
            )
          : const Icon(Icons.arrow_forward_ios_rounded),
      shape: RoundedRectangleBorder(
        borderRadius: borderRadius ?? BorderRadius.zero,
      ),
      onTap: isLoading ? null : onTap,
    );
  }

  Widget header(BuildContext context) {
    return Padding(
      padding: const .fromLTRB(24, 20, 16, 16),
      child: Row(
        mainAxisAlignment: .spaceBetween,
        children: [
          Text(
            AppLocalization.of(context).manageItem,
            style: AppText().semiBold20(context),
          ),
          BlocWidget<ItemCubit, ItemStates>(
            builder: (context, state) {
              return IconButton(
                icon: const Icon(Icons.close),
                onPressed: _isAnyActionLoading(state)
                    ? null
                    : () => Navigator.pop(context),
              );
            },
          ),
        ],
      ),
    );
  }
}
