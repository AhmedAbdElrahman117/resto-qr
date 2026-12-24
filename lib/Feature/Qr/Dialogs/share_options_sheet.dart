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
          spacing: Responsive.gapXs(context),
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

            SizedBox(height: Responsive.sectionGap(context)),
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
      contentPadding: Responsive.listTilePadding(
        context,
        horizontal: 12,
        vertical: 0,
      ),
      leading: Icon(icon, size: Responsive.iconLg(context)),
      title: Text(title),
      trailing: Icon(
        Icons.arrow_forward_ios_rounded,
        size: Responsive.trailingIcon(context),
      ),
      shape: RoundedRectangleBorder(
        borderRadius: .circular(Responsive.tileRadius(context)),
      ),
      onTap: onTap,
    );
  }
}
