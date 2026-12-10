import 'package:material_ui/material_ui.dart';
import 'package:resto_qr/Core/Utils/app_theme.dart';

class CustomDialog extends StatelessWidget {
  const CustomDialog({
    super.key,
    this.padding = const .all(16),
    this.maxWidth = 400,
    required this.child,
  });

  final EdgeInsetsGeometry padding;
  final double maxWidth;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme();
    final isDark = theme.isDark(context);

    return SafeArea(
      child: Dialog(
        elevation: 18,
        shadowColor: Colors.black.withValues(alpha: isDark ? 0.55 : 0.18),
        clipBehavior: .antiAlias,
        insetPadding: const .symmetric(horizontal: 20, vertical: 24),
        backgroundColor: theme.sheetColor(context),
        shape: RoundedRectangleBorder(
          borderRadius: .circular(24),
          side: BorderSide(
            color: theme.borderColor(context).withValues(alpha: isDark ? 0.75 : 0.9),
            width: 1.2,
          ),
        ),
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: Padding(
            padding: padding,
            child: child,
          ),
        ),
      ),
    );
  }
}
