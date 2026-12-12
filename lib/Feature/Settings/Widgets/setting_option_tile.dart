import 'package:material_ui/material_ui.dart';
import 'package:resto_qr/Core/Utils/app_constants.dart';
import 'package:resto_qr/Core/Utils/app_text.dart';
import 'package:resto_qr/Core/Utils/app_theme.dart';
import 'package:resto_qr/Core/Utils/responsive.dart';

class SettingOptionTile extends StatelessWidget {
  const SettingOptionTile({
    super.key,
    this.onTap,
    required this.title,
    required this.icon,
    this.subtitle,
  });

  final void Function()? onTap;
  final String title;
  final String? subtitle;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final radius = Responsive.tileRadius(context);
    return ListTile(
      onTap: onTap,
      tileColor: AppTheme().fillColor(context),
      contentPadding: Responsive.listTilePadding(context),
      shape: RoundedRectangleBorder(
        borderRadius: .circular(radius),
        side: BorderSide(
          color: AppTheme().borderColor(context),
          width: 2,
        ),
      ),
      leading: Container(
        padding: Responsive.iconBoxPadding(context),
        decoration: BoxDecoration(
          color: AppConstants().neonBlue.withValues(alpha: 0.15),
          borderRadius: .circular(radius),
        ),
        child: Icon(
          icon,
          color: AppConstants().neonBlue,
          size: Responsive.iconLg(context),
        ),
      ),
      title: Text(
        title,
        style: AppText().semiBold14(context),
      ),
      subtitle: subtitle != null
          ? Text(
              subtitle!,
              style: AppText().caption(context),
            )
          : null,
      trailing: Icon(
        Icons.arrow_forward_ios,
        color: AppConstants().neonBlue,
        size: Responsive.trailingIcon(context),
      ),
    );
  }
}
