import 'package:material_ui/material_ui.dart';
import 'package:resto_qr/Core/Utils/app_localiztion.dart';
import 'package:resto_qr/Core/Utils/app_constants.dart';
import 'package:resto_qr/Core/Utils/app_text.dart';
import 'package:resto_qr/Core/Utils/app_theme.dart';
import 'package:resto_qr/Core/Utils/responsive.dart';
import 'package:resto_qr/Feature/Settings/Models/language_model.dart';

class LanguageOptionTile extends StatelessWidget {
  const LanguageOptionTile({
    super.key,
    required this.groupValue,
    required this.language,
  });

  final LanguageModel language;
  final String groupValue;

  @override
  Widget build(BuildContext context) {
    final flagSize = Responsive.w(context, 38, min: 30, max: 44);
    return RadioListTile(
      value: language.code,
      contentPadding: .symmetric(
        vertical: Responsive.w(context, 6, min: 4, max: 10),
        horizontal: Responsive.w(context, 12, min: 10, max: 16),
      ),
      title: Text(language.name, style: AppText().bold16(context)),
      subtitle: Text(
        isSelected()
            ? AppLocalization.of(context).currentSelection
            : AppLocalization.of(context).language,
        style: AppText()
            .caption(context)
            .copyWith(
              color: isSelected() ? AppConstants().neonBlue : null,
            ),
      ),
      secondary: Image.asset(language.flag, width: flagSize, height: flagSize),
      tileColor: AppTheme().fillColor(context),
      selected: isSelected(),
      selectedTileColor: AppConstants().neonBlue.withValues(alpha: 0.1),
      activeColor: AppConstants().neonBlue,
      shape: RoundedRectangleBorder(
        borderRadius: .circular(Responsive.radius(context, 12)),
        side: BorderSide(
          color: isSelected()
              ? AppConstants().neonBlue
              : AppTheme().borderColor(context),
          width: 2,
        ),
      ),
    );
  }

  bool isSelected() => language.code == groupValue;
}
