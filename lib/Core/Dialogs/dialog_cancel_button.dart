import 'package:material_ui/material_ui.dart';
import 'package:resto_qr/Core/Utils/app_localiztion.dart';
import 'package:resto_qr/Core/Utils/app_text.dart';
import 'package:resto_qr/Core/Utils/app_theme.dart';

class DialogCancelButton extends StatelessWidget {
  const DialogCancelButton({
    super.key,
    this.onPressed,
    this.label,
    this.disabled = false,
  });

  final void Function()? onPressed;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme();
    return OutlinedButton(
      onPressed: disabled
          ? null
          : (onPressed ?? () => Navigator.of(context).pop()),
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(0, 48),
        backgroundColor: theme.primaryBackground(context),
        foregroundColor: theme.primaryText(context),
        side: BorderSide(
          color: theme.borderColor(context),
          width: 1.2,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: .circular(14),
        ),
        padding: const .symmetric(horizontal: 16, vertical: 12),
      ),
      child: Text(
        label ?? AppLocalization.of(context).cancel,
        maxLines: 1,
        overflow: .ellipsis,
        style: AppText().semiBold14(context),
      ),
    );
  }
}
