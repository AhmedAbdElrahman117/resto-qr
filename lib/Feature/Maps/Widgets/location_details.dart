import 'package:material_ui/material_ui.dart';
import 'package:resto_qr/Core/Utils/app_constants.dart';
import 'package:resto_qr/Core/Utils/app_localiztion.dart';
import 'package:resto_qr/Core/Utils/app_text.dart';
import 'package:resto_qr/Core/Utils/app_theme.dart';
import 'package:resto_qr/Core/Utils/responsive.dart';
import 'package:resto_qr/Feature/Maps/Model/place_model.dart';

class LocationDetails extends StatelessWidget {
  const LocationDetails({super.key, required this.place, this.onSelect});

  final PlaceModel place;
  final void Function()? onSelect;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalization.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          place.name,
          style: AppText().bold24(context),
        ),
        SizedBox(height: Responsive.spacing(context, 10)),
        Text(
          place.address,
          style: AppText().regular18(context),
        ),
        SizedBox(height: Responsive.spacing(context, 14)),
        ElevatedButton.icon(
          onPressed: onSelect,
          label: Text(
            l10n.select,
            style: AppText().regular16(context),
          ),
          icon: Icon(
            Icons.check,
            size: Responsive.icon(context, 20, min: 17, max: 24),
            color: AppTheme().primaryText(context),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppConstants().neonBlue,
            padding: .symmetric(
              horizontal: Responsive.w(context, 18, min: 14, max: 22),
              vertical: Responsive.w(context, 10, min: 8, max: 14),
            ),
          ),
        ),
      ],
    );
  }
}
