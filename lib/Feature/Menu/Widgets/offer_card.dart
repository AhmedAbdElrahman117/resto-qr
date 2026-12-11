import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:resto_qr/Core/Utils/app_constants.dart';
import 'package:resto_qr/Core/Utils/app_localiztion.dart';
import 'package:resto_qr/Core/Utils/app_dialogs.dart';
import 'package:resto_qr/Core/Utils/app_extensions.dart';
import 'package:resto_qr/Core/Utils/app_text.dart';
import 'package:resto_qr/Core/Utils/app_theme.dart';
import 'package:resto_qr/Core/Utils/responsive.dart';
import 'package:resto_qr/Core/Widgets/cached_image.dart';
import 'package:resto_qr/Core/Widgets/custom_container.dart';
import 'package:resto_qr/Feature/Menu/Dialogs/offer_control_menu.dart';
import 'package:resto_qr/Feature/Menu/Models/offer_model.dart';
import 'package:resto_qr/Feature/Menu/View%20Model/Offer%20Cubit/offer_cubit.dart';

class OfferCard extends StatelessWidget {
  const OfferCard({super.key, required this.offer});

  final OfferModel offer;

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
            barrierDismissible: false,
            child: BlocProvider.value(
              value: context.read<OfferCubit>(),
              child: OfferControlMenu(offer: offer),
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
                  url: offer.imageUrl,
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
                            offer.name,
                            style: AppText().semiBold16(context),
                            maxLines: 1,
                            overflow: .ellipsis,
                          ),
                        ),

                        const SizedBox(width: 8),

                        CustomContainer(
                          padding: const .symmetric(horizontal: 6, vertical: 2),
                          color: offer.isVisible
                              ? Colors.green.withValues(alpha: 0.15)
                              : Colors.grey.withValues(alpha: 0.15),
                          borderColor: Colors.transparent,
                          borderRadius: 4,
                          child: Text(
                            offer.isVisible
                                ? AppLocalization.of(context).live
                                : AppLocalization.of(context).hidden,
                            style: AppText()
                                .bold14(context)
                                .copyWith(
                                  color: offer.isVisible
                                      ? Colors.green
                                      : Colors.grey,
                                ),
                          ),
                        ),
                      ],
                    ),

                    Text(
                      offer.description,
                      style: AppText().caption(context),
                      maxLines: 2,
                      overflow: .ellipsis,
                    ),

                    const SizedBox(height: 4),

                    if (offer.startsAt != null)
                      expiryDateWidget(
                        context: context,
                        label:
                            '${AppLocalization.of(context).startDate}: ${offer.startsAt!.toDateTimeShort()}',
                      ),

                    if (offer.startsAt != null && offer.endsAt != null)
                      const SizedBox(height: 4),

                    if (offer.endsAt != null)
                      expiryDateWidget(
                        context: context,
                        label: AppLocalization.of(context).expires(
                          offer.endsAt!.toDateTimeShort(),
                        ),
                      ),

                    const SizedBox(height: 4),

                    Wrap(
                      spacing: Responsive.spacing(context, 10),
                      runSpacing: 4,
                      children: offer.items
                          .map(
                            (item) => Text(
                              item.name,
                              style: AppText().caption(context),
                              maxLines: 1,
                              overflow: .ellipsis,
                            ),
                          )
                          .toList(),
                    ),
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

  Widget expiryDateWidget({
    required BuildContext context,
    required String label,
  }) {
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
            label,
            maxLines: 1,
            overflow: .ellipsis,
            style: AppText().regular12(context, Colors.orange),
          ),
        ),
      ],
    );
  }
}
