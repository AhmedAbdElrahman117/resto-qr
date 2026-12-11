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
      contentPadding: .symmetric(
        horizontal: Responsive.w(context, 14, min: 10, max: 18),
        vertical: Responsive.w(context, 4, min: 2, max: 8),
      ),
      shape: RoundedRectangleBorder(
        borderRadius: .circular(Responsive.radius(context, 12)),
        side: BorderSide(
          color: AppTheme().borderColor(context),
          width: 2,
        ),
      ),
      leading: Icon(
        Icons.info_outline_rounded,
        size: Responsive.icon(context, 22, min: 18, max: 26),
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
