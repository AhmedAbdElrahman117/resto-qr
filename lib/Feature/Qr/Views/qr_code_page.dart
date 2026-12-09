import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:resto_qr/Core/Utils/app_constants.dart';
import 'package:resto_qr/Core/Utils/app_dialogs.dart';
import 'package:resto_qr/Core/Utils/app_localiztion.dart';
import 'package:resto_qr/Core/Utils/app_text.dart';
import 'package:resto_qr/Core/Utils/app_theme.dart';
import 'package:resto_qr/Core/Utils/native_toast.dart';
import 'package:resto_qr/Core/Utils/toast.dart';
import 'package:resto_qr/Core/Widgets/bloc_widget.dart';
import 'package:resto_qr/Core/Widgets/custom_container.dart';
import 'package:resto_qr/Core/Widgets/info_box.dart';
import 'package:resto_qr/Core/Widgets/sliver_sized_box.dart';
import 'package:resto_qr/Feature/Auth/View%20Model/Login%20Cubit/login_cubit.dart';
import 'package:resto_qr/Feature/Qr/Dialogs/share_options_sheet.dart';
import 'package:resto_qr/Feature/Qr/View%20Model/QR%20Code%20Cubit/qr_code_cubit.dart';
import 'package:resto_qr/Feature/Qr/View%20Model/QR%20Code%20Cubit/qr_code_state.dart';
import 'package:resto_qr/Feature/Qr/Widgets/qr_code_widget.dart';

class QrCodePage extends StatefulWidget {
  const QrCodePage({super.key});

  @override
  State<QrCodePage> createState() => _QrCodePageState();
}

class _QrCodePageState extends State<QrCodePage> {
  final GlobalKey _qrKey = GlobalKey();
  final ValueNotifier<bool> _copied = .new(false);
  Timer? _copiedResetTimer;

  late final String menuUrl;

  @override
  void initState() {
    menuUrl = context.read<QrCodeCubit>().menuUrl;
    super.initState();
  }

  @override
  void dispose() {
    _copiedResetTimer?.cancel();
    _copied.dispose();
    super.dispose();
  }

  Future<void> _copyMenuUrl() async {
    await Clipboard.setData(.new(text: menuUrl));
    if (!mounted) return;
    _copied.value = true;
    _copiedResetTimer?.cancel();
    _copiedResetTimer = Timer(const .new(seconds: 2), () {
      if (mounted) _copied.value = false;
    });
    NativeToast().show(
      message: AppLocalization.of(context).menuUrlCopied,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalization.of(context);
    final restaurantName = context
        .read<LoginCubit>()
        .state
        .user
        .restaurantName
        .trim();

    return BlocListener<QrCodeCubit, QrCodeState>(
      listener: _listener,
      child: Scaffold(
        body: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverAppBar(
              title: Text(l10n.qrCode),
              centerTitle: true,
              floating: true,
              snap: true,
            ),

            const SliverSizedBox(height: 16),

            SliverPadding(
              padding: const .symmetric(horizontal: 16),
              sliver: SliverMainAxisGroup(
                slivers: [
                  SliverToBoxAdapter(
                    child: _QrShowcaseCard(
                      qrKey: _qrKey,
                      menuUrl: menuUrl,
                      restaurantName: restaurantName,
                      copied: _copied,
                      onCopyUrl: _copyMenuUrl,
                    ),
                  ),

                  const SliverSizedBox(height: 24),

                  SliverToBoxAdapter(
                    child: Text(
                      l10n.actions,
                      style: AppText().semiBold18(context),
                    ),
                  ),

                  const SliverSizedBox(height: 4),

                  SliverToBoxAdapter(
                    child: Text(
                      l10n.qrCodeActionsDescription,
                      style: AppText().caption(context),
                    ),
                  ),

                  const SliverSizedBox(height: 16),

                  SliverToBoxAdapter(
                    child: BlocWidget<QrCodeCubit, QrCodeState>(
                      builder: (context, state) {
                        final isLoading = state is QrCodeLoading;
                        return Column(
                          spacing: 12,
                          children: [
                            _PrimarySaveButton(
                              label: l10n.saveToGallery,
                              isLoading: isLoading,
                              onPressed: isLoading
                                  ? null
                                  : () {
                                      context
                                          .read<QrCodeCubit>()
                                          .saveQrCodeToGallery(qrKey: _qrKey);
                                    },
                            ),
                            Row(
                              spacing: 10,
                              children: [
                                Expanded(
                                  child: _QuickActionTile(
                                    label: l10n.open,
                                    icon: Icons.open_in_new_rounded,
                                    onTap: () {
                                      context
                                          .read<QrCodeCubit>()
                                          .openQrCodeInBrowser(target: menuUrl);
                                    },
                                  ),
                                ),
                                Expanded(
                                  child: _QuickActionTile(
                                    label: l10n.share,
                                    icon: Icons.share_rounded,
                                    enabled: !isLoading,
                                    onTap: isLoading
                                        ? null
                                        : () {
                                            AppSheets().showSheet(
                                              context: context,
                                              child: ShareOptionsSheet(
                                                onShareURL: () {
                                                  context
                                                      .read<QrCodeCubit>()
                                                      .shareQrCodeURL();
                                                },
                                                onShareImage: () {
                                                  context
                                                      .read<QrCodeCubit>()
                                                      .shareQrCodeImage(
                                                        qrKey: _qrKey,
                                                      );
                                                },
                                              ),
                                            );
                                          },
                                  ),
                                ),
                                Expanded(
                                  child: _QuickActionTile(
                                    label: l10n.print,
                                    icon: Icons.print_rounded,
                                    enabled: !isLoading,
                                    onTap: isLoading
                                        ? null
                                        : () {
                                            context
                                                .read<QrCodeCubit>()
                                                .printQrCode(qrKey: _qrKey);
                                          },
                                  ),
                                ),
                              ],
                            ),
                          ],
                        );
                      },
                    ),
                  ),

                  const SliverSizedBox(height: 20),

                  SliverToBoxAdapter(
                    child: InfoBox(
                      info: l10n.qrCodeInfo,
                    ),
                  ),

                  const SliverSizedBox(height: 32),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _listener(BuildContext context, state) {
    final l10n = AppLocalization.of(context);
    if (state is QrCodeSaveSuccess) {
      Toast().showSuccess(
        title: l10n.saveToGallery,
        description: l10n.savedToGalleryDescription,
      );
    } else if (state is QrCodeSaveError) {
      //TODO: Add error description for save error
      Toast().showError(
        title: l10n.error,
        description: '',
      );
    } else if (state is QrCodePrintError) {
      Toast().showError(
        title: l10n.printFailed,
        description: l10n.qrPrintErrorDescription,
      );
    } else if (state is QrCodeShareError) {
      Toast().showError(
        title: l10n.shareFailed,
        description: l10n.qrShareErrorDescription,
      );
    } else if (state is QrCodeOpenInBrowserError) {
      Toast().showError(
        title: l10n.failedToOpenInBrowser,
        description: l10n.openQrCodeInBrowserError,
      );
    }
  }
}

class _QrShowcaseCard extends StatelessWidget {
  const _QrShowcaseCard({
    required this.qrKey,
    required this.menuUrl,
    required this.restaurantName,
    required this.copied,
    required this.onCopyUrl,
  });

  final GlobalKey qrKey;
  final String menuUrl;
  final String restaurantName;
  final ValueNotifier<bool> copied;
  final VoidCallback onCopyUrl;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalization.of(context);
    final theme = AppTheme();
    final constants = AppConstants();
    final isDark = theme.isDark(context);

    return CustomContainer(
      padding: const .all(20),
      borderRadius: 20,
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: constants.neonBlue.withValues(
                    alpha: isDark ? 0.18 : 0.12,
                  ),
                  borderRadius: .circular(10),
                ),
                child: Icon(
                  Icons.qr_code_2_rounded,
                  color: constants.neonBlue,
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  restaurantName.isNotEmpty ? restaurantName : l10n.myMenu,
                  maxLines: 1,
                  overflow: .ellipsis,
                  style: AppText().bold18(context),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const .symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: constants.successColor.withValues(
                    alpha: isDark ? 0.18 : 0.12,
                  ),
                  borderRadius: .circular(20),
                ),
                child: Row(
                  mainAxisSize: .min,
                  spacing: 5,
                  children: [
                    Container(
                      width: 7,
                      height: 7,
                      decoration: BoxDecoration(
                        color: constants.successColor,
                        shape: .circle,
                      ),
                    ),
                    Text(
                      l10n.live,
                      style: AppText()
                          .semiBold14(
                            context,
                            constants.successColor,
                          )
                          .copyWith(fontSize: 12),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 22),

          Container(
            padding: const .all(14),
            decoration: BoxDecoration(
              borderRadius: .circular(22),
              gradient: LinearGradient(
                begin: .topLeft,
                end: .bottomRight,
                colors: [
                  constants.neonBlue.withValues(alpha: isDark ? 0.22 : 0.14),
                  constants.neonBlue.withValues(alpha: isDark ? 0.06 : 0.04),
                ],
              ),
              border: .all(
                color: constants.neonBlue.withValues(alpha: 0.28),
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: constants.neonBlue.withValues(
                    alpha: isDark ? 0.14 : 0.1,
                  ),
                  blurRadius: 24,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: RepaintBoundary(
              key: qrKey,
              child: QrCodeWidget(data: menuUrl),
            ),
          ),

          const SizedBox(height: 20),

          Material(
            color: theme.primaryBackground(context),
            shape: RoundedRectangleBorder(
              borderRadius: .circular(12),
              side: BorderSide(
                color: theme.borderColor(context),
                width: 1.2,
              ),
            ),
            child: InkWell(
              borderRadius: .circular(12),
              onTap: onCopyUrl,
              child: Padding(
                padding: const .symmetric(horizontal: 12, vertical: 10),
                child: Row(
                  spacing: 10,
                  children: [
                    Icon(
                      Icons.link_rounded,
                      size: 18,
                      color: constants.neonBlue,
                    ),
                    Expanded(
                      child: Text(
                        menuUrl,
                        maxLines: 1,
                        overflow: .ellipsis,
                        style: AppText().semiBold14(
                          context,
                          theme.primaryText(context),
                        ),
                      ),
                    ),
                    ValueListenableBuilder<bool>(
                      valueListenable: copied,
                      builder: (context, isCopied, _) {
                        final badgeColor = isCopied
                            ? constants.successColor
                            : constants.neonBlue;
                        return AnimatedContainer(
                          duration: const .new(milliseconds: 180),
                          padding: const .all(6),
                          decoration: BoxDecoration(
                            color: badgeColor.withValues(alpha: 0.14),
                            borderRadius: .circular(8),
                          ),
                          child: Icon(
                            isCopied ? Icons.check_rounded : Icons.copy_rounded,
                            size: 16,
                            color: badgeColor,
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PrimarySaveButton extends StatelessWidget {
  const _PrimarySaveButton({
    required this.label,
    required this.isLoading,
    required this.onPressed,
  });

  final String label;
  final bool isLoading;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final constants = AppConstants();
    return SizedBox(
      width: .infinity,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: isLoading
            ? const SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              )
            : const Icon(Icons.download_rounded, size: 20),
        label: Text(
          label,
          style: AppText().semiBold16(context, Colors.white),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: constants.neonBlue,
          disabledBackgroundColor: constants.neonBlue.withValues(alpha: 0.6),
          foregroundColor: Colors.white,
          disabledForegroundColor: Colors.white,
          elevation: 0,
          padding: const .symmetric(vertical: 15, horizontal: 20),
          shape: RoundedRectangleBorder(
            borderRadius: .circular(14),
          ),
        ),
      ),
    );
  }
}

class _QuickActionTile extends StatelessWidget {
  const _QuickActionTile({
    required this.label,
    required this.icon,
    required this.onTap,
    this.enabled = true,
  });

  final String label;
  final IconData icon;
  final VoidCallback? onTap;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme();
    final constants = AppConstants();
    final isDark = theme.isDark(context);

    return Opacity(
      opacity: enabled ? 1 : 0.55,
      child: Material(
        color: theme.fillColor(context),
        shape: RoundedRectangleBorder(
          borderRadius: .circular(14),
          side: BorderSide(
            color: theme.borderColor(context),
            width: 1.5,
          ),
        ),
        child: InkWell(
          borderRadius: .circular(14),
          onTap: enabled ? onTap : null,
          child: Padding(
            padding: const .symmetric(vertical: 14, horizontal: 8),
            child: Column(
              mainAxisSize: .min,
              spacing: 8,
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: constants.neonBlue.withValues(
                      alpha: isDark ? 0.18 : 0.12,
                    ),
                    borderRadius: .circular(12),
                  ),
                  child: Icon(
                    icon,
                    size: 20,
                    color: constants.neonBlue,
                  ),
                ),
                Text(
                  label,
                  maxLines: 1,
                  overflow: .ellipsis,
                  style: AppText().semiBold14(context),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
