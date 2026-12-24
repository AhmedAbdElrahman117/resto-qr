import 'package:material_ui/material_ui.dart';
import 'package:resto_qr/Core/Utils/app_constants.dart';
import 'package:resto_qr/Core/Utils/app_text.dart';
import 'package:resto_qr/Core/Utils/app_theme.dart';
import 'package:resto_qr/Core/Utils/responsive.dart';

class InfoBox extends StatelessWidget {
  const InfoBox({super.key, required this.info});

  final String info;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      tileColor: AppTheme().fillColor(context),
      contentPadding: Responsive.listTilePadding(
        context,
        horizontal: 12,
        vertical: 0,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: .circular(Responsive.tileRadius(context)),
        side: BorderSide(
          color: AppTheme().borderColor(context),
          width: 2,
        ),
      ),
      leading: Icon(
        Icons.info_outline_rounded,
        size: Responsive.iconLg(context),
        color: AppConstants().neonBlue,
      ),
      title: Text(
        info,
        style: AppText()
            .regular14(context)
            .copyWith(color: AppConstants().neonBlue),
      ),
    );
  }
}
