import 'package:material_ui/material_ui.dart';
import 'package:resto_qr/Core/Dialogs/dialog_cancel_button.dart';
import 'package:resto_qr/Core/Utils/app_constants.dart';
import 'package:resto_qr/Core/Utils/app_localiztion.dart';
import 'package:resto_qr/Core/Utils/app_text.dart';
import 'package:resto_qr/Core/Utils/app_theme.dart';
import 'package:resto_qr/Core/Widgets/custom_dialog.dart';

class GeneralDialog extends StatelessWidget {
  const GeneralDialog({
    super.key,
    required this.onConfirm,
    this.title,
    this.message,
    this.icon,
    this.confirmButtonLabel,
    this.confirmButtonIcon,
    this.accentColor,
    this.isLoading = false,
    this.showCloseButton = true,
  });

  final void Function(BuildContext dialogContext) onConfirm;
  final String? title;
  final String? message;
  final IconData? icon;
  final String? confirmButtonLabel;
  final IconData? confirmButtonIcon;
  final Color? accentColor;
  final bool isLoading;
  final bool showCloseButton;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalization.of(context);
    final theme = AppTheme();
    final isDark = theme.isDark(context);
    final accent = accentColor ?? AppConstants().errorRed;
    final resolvedIcon = icon ?? confirmButtonIcon ?? Icons.delete_outline_rounded;

    return PopScope(
      canPop: !isLoading,
      child: CustomDialog(
        padding: .zero,
        child: Column(
          mainAxisSize: .min,
          children: [
            // Soft tinted top wash + layered icon emblem + optional close button
            Container(
              width: .infinity,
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
              child: Stack(
                alignment: .topCenter,
                children: [
                  SizedBox(
                    width: .infinity,
                    child: Padding(
                      padding: const .fromLTRB(24, 28, 24, 22),
                      child: Column(
                        mainAxisSize: .min,
                        crossAxisAlignment: .center,
                        children: [
                          // Layered glowing circular emblem
                          Container(
                            width: 78,
                            height: 78,
                            alignment: .center,
                            decoration: BoxDecoration(
                              shape: .circle,
                              color: accent.withValues(
                                alpha: isDark ? 0.12 : 0.08,
                              ),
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
                                    accent.withValues(
                                      alpha: isDark ? 0.28 : 0.18,
                                    ),
                                    accent.withValues(
                                      alpha: isDark ? 0.14 : 0.09,
                                    ),
                                  ],
                                ),
                                border: .all(
                                  color: accent.withValues(
                                    alpha: isDark ? 0.45 : 0.28,
                                  ),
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
                                resolvedIcon,
                                size: 28,
                                color: accent,
                              ),
                            ),
                          ),

                          const SizedBox(height: 18),

                          Text(
                            title ?? l10n.deleteItem,
                            style: AppText().bold20(context),
                            textAlign: .center,
                          ),

                          const SizedBox(height: 8),

                          Text(
                            message ?? l10n.deleteItemConfirmation,
                            style: AppText()
                                .regular14(
                                  context,
                                  theme.secondaryText(context),
                                )
                                .copyWith(height: 1.55),
                            textAlign: .center,
                          ),
                        ],
                      ),
                    ),
                  ),

                  if (showCloseButton)
                    PositionedDirectional(
                      top: 12,
                      end: 12,
                      child: Material(
                        color: theme
                            .primaryBackground(context)
                            .withValues(alpha: isDark ? 0.6 : 0.85),
                        shape: CircleBorder(
                          side: BorderSide(
                            color: theme
                                .borderColor(context)
                                .withValues(alpha: 0.7),
                          ),
                        ),
                        clipBehavior: .antiAlias,
                        child: InkWell(
                          onTap: isLoading
                              ? null
                              : () => Navigator.of(context).pop(),
                          child: SizedBox(
                            width: 32,
                            height: 32,
                            child: Icon(
                              Icons.close_rounded,
                              size: 18,
                              color: theme.secondaryText(context),
                            ),
                          ),
                        ),
                      ),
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
                  Expanded(
                    child: DialogCancelButton(disabled: isLoading),
                  ),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: isLoading ? null : () => onConfirm(context),
                      icon: isLoading
                          ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : Icon(
                              confirmButtonIcon ?? resolvedIcon,
                              size: 18,
                              color: Colors.white,
                            ),
                      label: Text(
                        confirmButtonLabel ?? l10n.delete,
                        maxLines: 1,
                        overflow: .ellipsis,
                        style: AppText().semiBold14(context, Colors.white),
                      ),
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(0, 48),
                        backgroundColor: accent,
                        disabledBackgroundColor: accent.withValues(alpha: 0.6),
                        foregroundColor: Colors.white,
                        disabledForegroundColor: Colors.white,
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
