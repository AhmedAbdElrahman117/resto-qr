import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/svg.dart';
import 'package:resto_qr/Core/Utils/app_text.dart';
import 'package:resto_qr/Core/Utils/app_theme.dart';
import 'package:resto_qr/Core/Utils/responsive.dart';

class SocialMediaButton extends StatelessWidget {
  const SocialMediaButton({
    super.key,
    this.onPressed,
    required this.label,
    required this.image,
  });

  final void Function()? onPressed;
  final String label;
  final String image;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      label: Text(
        label,
        maxLines: 1,
        overflow: .ellipsis,
        style: AppText().semiBold14(context),
      ),
      icon: SvgPicture.asset(
        image,
        width: Responsive.w(context, 28, min: 22, max: 36),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: AppTheme().fillColor(context),
        padding: .symmetric(
          horizontal: Responsive.spacing(context, 22),
          vertical: Responsive.spacing(context, 12),
        ),
        shape: RoundedRectangleBorder(
          borderRadius: .circular(Responsive.radius(context, 8)),
          side: BorderSide(color: AppTheme().borderColor(context)),
        ),
      ),
    );
  }
}
