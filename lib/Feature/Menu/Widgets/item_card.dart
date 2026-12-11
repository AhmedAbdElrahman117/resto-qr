import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:resto_qr/Core/Utils/app_constants.dart';
import 'package:resto_qr/Core/Utils/app_localiztion.dart';
import 'package:resto_qr/Core/Utils/app_dialogs.dart';
import 'package:resto_qr/Core/Utils/app_text.dart';
import 'package:resto_qr/Core/Utils/app_theme.dart';
import 'package:resto_qr/Core/Utils/app_extensions.dart';
import 'package:resto_qr/Core/Utils/responsive.dart';
import 'package:resto_qr/Core/Widgets/cached_image.dart';
import 'package:resto_qr/Core/Widgets/custom_container.dart';
import 'package:resto_qr/Feature/Menu/Models/item_model.dart';
import 'package:resto_qr/Feature/Menu/View%20Model/Item%20Cubit/item_cubit.dart';
import 'package:resto_qr/Feature/Menu/Widgets/item_control_menu.dart';

class ItemCard extends StatelessWidget {
  const ItemCard({super.key, required this.item});

  final ItemModel item;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppTheme().fillColor(context),
      shape: RoundedRectangleBorder(
        borderRadius: .circular(12),
        side: BorderSide(color: AppTheme().borderColor(context), width: 2),
      ),
      child: InkWell(
        borderRadius: .circular(12),
        onTap: () {
          AppDialogs().showDialog(
            context: context,
            child: BlocProvider.value(
              value: context.read<ItemCubit>(),
              child: ItemControlMenu(item: item),
            ),
          );
        },
        child: Padding(
          padding: .all(Responsive.spacing(context, 12)),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: .circular(Responsive.radius(context, 10)),
                child: CachedImage(
                  width: Responsive.w(context, 82, min: 64, max: 96),
                  height: Responsive.w(context, 82, min: 64, max: 96),
                  fit: .cover,
                  url: item.imageURL.first,
                ),
              ),

              SizedBox(width: Responsive.spacing(context, 14)),

              Expanded(
                child: Column(
                  crossAxisAlignment: .start,
                  spacing: 4,
                  children: [
                    Row(
                      crossAxisAlignment: .start,
                      children: [
                        Expanded(
                          child: Text(
                            item.name,
                            style: AppText().semiBold16(context),
                            maxLines: 1,
                            overflow: .ellipsis,
                          ),
                        ),

                        const SizedBox(width: 8),

                        CustomContainer(
                          padding: const .symmetric(horizontal: 6, vertical: 2),
                          color: item.isVisible
                              ? Colors.green.withValues(alpha: 0.15)
                              : Colors.grey.withValues(alpha: 0.15),
                          borderColor: Colors.transparent,
                          borderRadius: 4,
                          child: Text(
                            item.isVisible
                                ? AppLocalization.of(context).live
                                : AppLocalization.of(context).hidden,
                            style: AppText()
                                .bold14(context)
                                .copyWith(
                                  color: item.isVisible
                                      ? Colors.green
                                      : Colors.grey,
                                ),
                          ),
                        ),
                      ],
                    ),

                    Text(
                      item.description,
                      style: AppText().caption(context),
                      maxLines: 2,
                      overflow: .ellipsis,
                    ),

                    if (item.expiresAt != null) expiryDateWidget(context),

                    const SizedBox(height: 4),

                    discountWidget(context),
                  ],
                ),
              ),

              Icon(
                Icons.arrow_forward_ios_rounded,
                size: Responsive.icon(context, 18),
                color: AppConstants().neonBlue,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget discountWidget(BuildContext context) {
    return Wrap(
      crossAxisAlignment: .center,
      spacing: Responsive.spacing(context, 8),
      runSpacing: 4,
      children: [
        CustomContainer(
          padding: .symmetric(
            horizontal: Responsive.spacing(context, 8),
            vertical: 3,
          ),
          color: AppConstants().neonBlue.withValues(alpha: 0.12),
          borderColor: AppConstants().neonBlue.withValues(alpha: 0.12),
          borderRadius: 20,
          child: Text(
            (item.discount != null && item.discount!.isNotEmpty)
                ? '\$ ${AppLocalization.formatNumber(num.parse(item.discount!), context: context)}'
                : '\$ ${AppLocalization.formatNumber(num.parse(item.price), context: context)}',
            style: AppText().semiBold14(context, AppConstants().neonBlue),
          ),
        ),

        if (item.discount != null && item.discount!.isNotEmpty)
          Text(
            '\$${item.price}',
            style: AppText()
                .caption(context)
                .copyWith(decoration: .lineThrough),
          ),
      ],
    );
  }

  Widget expiryDateWidget(BuildContext context) {
    return Row(
      children: [
        Icon(
          Icons.timer_outlined,
          size: Responsive.icon(context, 14),
          color: Colors.orange,
        ),

        const SizedBox(width: 4),

        Expanded(
          child: Text(
            AppLocalization.of(context).expires(
              item.expiresAt!.toDateTimeShort(),
            ),
            maxLines: 1,
            overflow: .ellipsis,
            style: AppText().regular12(context, Colors.orange),
          ),
        ),
      ],
    );
  }
}
