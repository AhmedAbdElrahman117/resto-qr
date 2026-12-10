import 'dart:developer';

import 'package:material_ui/material_ui.dart';
import 'package:resto_qr/Core/Dialogs/dialog_cancel_button.dart';
import 'package:resto_qr/Core/Utils/app_constants.dart';
import 'package:resto_qr/Core/Utils/app_localiztion.dart';
import 'package:resto_qr/Core/Utils/app_text.dart';
import 'package:resto_qr/Core/Utils/app_theme.dart';
import 'package:resto_qr/Core/Utils/navigation.dart';
import 'package:resto_qr/Core/Widgets/custom_dialog.dart';
import 'package:url_launcher/url_launcher.dart';

class UpdateDialog extends StatelessWidget {
  const UpdateDialog({
    super.key,
    required this.isMandatory,
    required this.updateUrl,
  });

  final bool isMandatory;
  final String updateUrl;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalization.of(context);
    final theme = AppTheme();
    final isDark = theme.isDark(context);
    final accent = AppConstants().neonBlue;

    return PopScope(
      canPop: !isMandatory,
      child: CustomDialog(
        padding: .zero,
        child: Column(
          mainAxisSize: .min,
          children: [
            Container(
              width: .infinity,
              padding: const .fromLTRB(24, 28, 24, 22),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: .topCenter,
                  end: .bottomCenter,
                  colors: [
                    accent.withValues(alpha: isDark ? 0.16 : 0.08),
                    accent.withValues(alpha: 0.0),
                  ],
                ),
              ),
              child: Column(
                mainAxisSize: .min,
                children: [
                  Container(
                    width: 78,
                    height: 78,
                    alignment: .center,
                    decoration: BoxDecoration(
                      shape: .circle,
                      color: accent.withValues(alpha: isDark ? 0.12 : 0.08),
                    ),
                    child: Container(
                      width: 58,
                      height: 58,
                      alignment: .center,
                      decoration: BoxDecoration(
                        shape: .circle,
                        gradient: LinearGradient(
                          begin: .topLeft,
                          end: .bottomRight,
                          colors: [
                            accent.withValues(alpha: isDark ? 0.28 : 0.18),
                            accent.withValues(alpha: isDark ? 0.14 : 0.09),
                          ],
                        ),
                        border: .all(
                          color: accent.withValues(alpha: isDark ? 0.45 : 0.28),
                          width: 1.2,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: accent.withValues(
                              alpha: isDark ? 0.24 : 0.14,
                            ),
                            blurRadius: 16,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: Icon(
                        Icons.system_update_rounded,
                        size: 28,
                        color: accent,
                      ),
                    ),
                  ),

                  const SizedBox(height: 18),

                  Text(
                    l10n.updateAvailable,
                    style: AppText().bold20(context),
                    textAlign: .center,
                  ),

                  const SizedBox(height: 8),

                  Text(
                    isMandatory
                        ? l10n.mandatoryUpdateDescription
                        : l10n.optionalUpdateDescription,
                    style: AppText()
                        .regular14(context, theme.secondaryText(context))
                        .copyWith(height: 1.55),
                    textAlign: .center,
                  ),
                ],
              ),
            ),

            Divider(
              height: 1,
              color: theme.borderColor(context).withValues(alpha: 0.65),
            ),

            Padding(
              padding: const .fromLTRB(20, 16, 20, 20),
              child: Row(
                spacing: 12,
                children: [
                  if (!isMandatory)
                    Expanded(
                      child: DialogCancelButton(
                        label: l10n.later,
                        onPressed: () => Navigation().pop(context),
                      ),
                    ),

                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () async {
                        try {
                          final Uri url = Uri.https(updateUrl);
                          await launchUrl(
                            url,
                            mode: LaunchMode.externalApplication,
                          );
                        } catch (e) {
                          log(e.toString());
                        }
                      },
                      icon: const Icon(
                        Icons.download_rounded,
                        size: 18,
                        color: Colors.white,
                      ),
                      label: Text(
                        l10n.updateNow,
                        maxLines: 1,
                        overflow: .ellipsis,
                        style: AppText().semiBold14(context, Colors.white),
                      ),
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(0, 48),
                        backgroundColor: accent,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const .symmetric(horizontal: 14, vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: .circular(14),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
