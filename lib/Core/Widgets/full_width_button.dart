import 'package:material_ui/material_ui.dart';
import 'package:resto_qr/Core/Utils/app_constants.dart';
import 'package:resto_qr/Core/Utils/app_text.dart';
import 'package:resto_qr/Core/Utils/responsive.dart';

class FullWidthButton extends StatelessWidget {
  const FullWidthButton({
    super.key,
    this.onPressed,
    this.label,
    this.icon,
    this.labelText,
    this.backgroundColor,
    this.border,
    this.iconColor,
    this.iconAlignment,
    this.borderRadius,
  });

  final void Function()? onPressed;
  final Widget? label;
  final String? labelText;
  final IconData? icon;
  final Color? backgroundColor;
  final BorderSide? border;
  final Color? iconColor;
  final IconAlignment? iconAlignment;
  final double? borderRadius;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final buttonWidth = (screenWidth * 0.84).clamp(220.0, 440.0);
    final buttonHeight = Responsive.w(context, 54, min: 46, max: 58);
    final iconSize = Responsive.icon(context, 22);
    final resolvedRadius = borderRadius ?? Responsive.radius(context, 12);

    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: buttonWidth),
      child: SizedBox(
        width: .infinity,
        height: buttonHeight,
        child: ElevatedButton.icon(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: .circular(resolvedRadius),
              side: border ?? BorderSide.none,
            ),
            backgroundColor: backgroundColor ?? AppConstants().neonBlue,
            padding: .symmetric(horizontal: Responsive.spacing(context, 16)),
          ),
          icon: icon != null
              ? Icon(
                  icon,
                  color: iconColor ?? Colors.white,
                  size: iconSize,
                )
              : null,
          iconAlignment: iconAlignment ?? .end,
          label: setLabel(context),
        ),
      ),
    );
  }

  Widget setLabel(BuildContext context) {
    if (label != null) {
      return label!;
    } else if (labelText != null) {
      return Text(
        labelText!,
        maxLines: 1,
        overflow: .ellipsis,
        style: AppText().semiBold16(context, Colors.white),
      );
    } else {
      throw ('Label or LabelText must be set');
    }
  }
}
