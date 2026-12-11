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
    final radius = Responsive.radius(context, 12);
    return ListTile(
      onTap: onTap,
      tileColor: AppTheme().fillColor(context),
      contentPadding: .symmetric(
        vertical: Responsive.w(context, 8, min: 6, max: 12),
        horizontal: Responsive.w(context, 14, min: 10, max: 18),
      ),
      shape: RoundedRectangleBorder(
        borderRadius: .circular(radius),
        side: BorderSide(
          color: AppTheme().borderColor(context),
          width: 2,
        ),
      ),
      leading: Container(
        padding: .all(Responsive.w(context, 11, min: 8, max: 14)),
        decoration: BoxDecoration(
          color: AppConstants().neonBlue.withValues(alpha: 0.15),
          borderRadius: .circular(radius),
        ),
        child: Icon(
          icon,
          color: AppConstants().neonBlue,
          size: Responsive.icon(context, 22, min: 18, max: 26),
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
        size: Responsive.icon(context, 18, min: 15, max: 22),
      ),
    );
  }
}
