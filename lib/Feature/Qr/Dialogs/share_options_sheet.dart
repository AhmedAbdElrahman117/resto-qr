import 'package:material_ui/material_ui.dart';
import 'package:resto_qr/Core/Utils/app_localiztion.dart';
import 'package:resto_qr/Core/Utils/responsive.dart';

class ShareOptionsSheet extends StatelessWidget {
  const ShareOptionsSheet({
    super.key,
    this.onShareURL,
    this.onShareImage,
  });

  final VoidCallback? onShareURL;
  final VoidCallback? onShareImage;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalization.of(context);
    return ResponsiveConstrainedBody(
      maxWidth: 560,
      center: false,
      child: Padding(
        padding: .symmetric(
          horizontal: Responsive.horizontalPaddingOf(context),
        ),
        child: Column(
          spacing: Responsive.spacing(context, 4),
          mainAxisSize: .min,
          children: [
            optionTile(
              context: context,
              title: l10n.shareUrl,
              icon: Icons.link_rounded,
              onTap: onShareURL,
            ),

            optionTile(
              context: context,
              title: l10n.shareQrCodeImage,
              icon: Icons.image,
              onTap: onShareImage,
            ),

            SizedBox(height: Responsive.spacing(context, 24)),
          ],
        ),
      ),
    );
  }

  ListTile optionTile({
    required BuildContext context,
    required String title,
    required IconData icon,
    VoidCallback? onTap,
  }) {
    return ListTile(
      contentPadding: .symmetric(
        vertical: Responsive.w(context, 6, min: 4, max: 10),
        horizontal: Responsive.w(context, 12, min: 10, max: 16),
      ),
      leading: Icon(icon, size: Responsive.icon(context, 22, min: 18, max: 26)),
      title: Text(title),
      trailing: Icon(
        Icons.arrow_forward_ios_rounded,
        size: Responsive.icon(context, 16, min: 14, max: 18),
      ),
      shape: RoundedRectangleBorder(
        borderRadius: .circular(Responsive.radius(context, 12)),
      ),
      onTap: onTap,
    );
  }
}
