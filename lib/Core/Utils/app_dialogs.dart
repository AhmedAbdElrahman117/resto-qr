import 'package:material_ui/material_ui.dart';
import 'package:resto_qr/Core/Utils/app_theme.dart';

class AppDialogs {
  AppDialogs._();

  static AppDialogs? _instance;

  factory AppDialogs() => _instance ??= AppDialogs._();

  Future<T?> showDialog<T>({
    required BuildContext context,
    bool barrierDismissible = true,
    required Widget child,
  }) async {
    return await showGeneralDialog<T>(
      context: context,
      barrierDismissible: barrierDismissible,
      barrierLabel: '',
      barrierColor: Colors.black.withValues(alpha: 0.62),
      transitionDuration: const .new(milliseconds: 240),
      transitionBuilder: (context, animation, secondaryAnimation, child) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
          reverseCurve: Curves.easeInCubic,
        );
        return FadeTransition(
          opacity: curved,
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.93, end: 1.0).animate(curved),
            child: child,
          ),
        );
      },
      pageBuilder: (context, animation, secondaryAnimation) => child,
    );
  }
}

class AppSheets {
  AppSheets._();

  static AppSheets? _instance;

  factory AppSheets() => _instance ??= AppSheets._();

  Future<T?> showSheet<T>({
    required BuildContext context,
    bool barrierDismissible = true,
    required Widget child,
  }) async {
    return await showModalBottomSheet<T>(
      context: context,
      backgroundColor: AppTheme().primaryBackground(context, false),
      barrierColor: Colors.black.withValues(alpha: 0.8),
      shape: const RoundedRectangleBorder(
        borderRadius: .vertical(top: .circular(16)),
      ),
      showDragHandle: true,
      useSafeArea: true,
      barrierLabel: '',
      isDismissible: barrierDismissible,
      builder: (context) => child,
    );
  }
}
