import 'package:material_ui/material_ui.dart';
import 'package:resto_qr/Core/Utils/app_constants.dart';
import 'package:resto_qr/Core/Utils/app_theme.dart';
import 'package:resto_qr/Core/Utils/responsive.dart';
import 'package:resto_qr/Core/Widgets/custom_switch_tile.dart';

class NotificationToggle extends StatelessWidget {
  const NotificationToggle({
    super.key,
    required this.title,
    required this.subtitle,
    required this.initialValue,
    required this.onToggle,
    required this.icon,
  });

  final String title;
  final String subtitle;
  final bool initialValue;
  final IconData icon;
  final Function(bool value) onToggle;

  @override
  Widget build(BuildContext context) {
    return CustomSwitchTile(
      title: title,
      subtitle: subtitle,
      initialValue: initialValue,
      color: AppConstants().neonBlue,
      secondry: Container(
        padding: .all(Responsive.w(context, 11, min: 8, max: 14)),
        decoration: BoxDecoration(
          color: AppConstants().neonBlue.withValues(alpha: 0.15),
          borderRadius: .circular(Responsive.radius(context, 12)),
        ),
        child: Icon(
          icon,
          color: AppConstants().neonBlue,
          size: Responsive.icon(context, 22, min: 18, max: 26),
        ),
      ),
      border: BorderSide(color: AppTheme().borderColor(context), width: 2),
      backgroundColor: AppTheme().fillColor(context),
      onToggle: onToggle,
    );
  }
}
