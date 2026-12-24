import 'package:material_ui/material_ui.dart';
import 'package:resto_qr/Core/Utils/app_constants.dart';
import 'package:resto_qr/Core/Utils/app_localiztion.dart';
import 'package:resto_qr/Feature/Auth/Model/constraint_item.dart';

class ConstraintController {
  final TextEditingController passwordController;
  List<ConstraintItem>? constraints;

  ConstraintController({required this.passwordController, this.constraints}) {
    final constants = AppConstants();
    constraints = [
      ConstraintItem(
        title: '',
        regExp: constants.passwordLength,
      ),
      ConstraintItem(
        title: '',
        regExp: constants.hasUppercase,
      ),
      ConstraintItem(
        title: '',
        regExp: constants.hasLowercase,
      ),
      ConstraintItem(
        title: '',
        regExp: constants.hasNumber,
      ),
      ConstraintItem(
        title: '',
        regExp: constants.hasSpecialChar,
      ),
    ];
  }

  void applyLocalizedTitles(BuildContext context) {
    final l10n = AppLocalization.of(context);
    setTitles([
      l10n.atLeastEightCharacters,
      l10n.atLeastOneUppercase,
      l10n.atLeastOneLowercase,
      l10n.atLeastOneNumber,
      l10n.atLeastOneSpecialCharacter,
    ]);
  }

  void setTitles(List<String> titles) {
    final list = constraints;
    if (list == null) return;
    for (var i = 0; i < titles.length && i < list.length; i++) {
      list[i].title = titles[i];
    }
  }

  void dispose() {
    final list = constraints;
    if (list == null) return;
    for (final item in list) {
      item.dispose();
    }
  }

  ConstraintController.custom({
    required this.passwordController,
    required List<ConstraintItem> constraints,
    // ignore: prefer_initializing_formals
  }) : constraints = constraints;

  void checkPassword([String? overrideText]) {
    final String text = overrideText ?? passwordController.text;
    for (var e in constraints!.indexed) {
      setValue(e.$1, e.$2.regExp.hasMatch(text));
    }
  }

  String? validatePassword(BuildContext context, String? value) {
    final l10n = AppLocalization.of(context);
    if (value == null || value.trim().isEmpty) {
      checkPassword('');
      return l10n.passwordRequired;
    }
    checkPassword(value);
    if (!allValid()) {
      return l10n.passwordRequirementsNotMet;
    }
    return null;
  }

  bool setValue(int index, bool value) =>
      constraints!.elementAt(index).value.value = value;

  bool allValid() => constraints!.every(
    (element) => element.value.value ?? false,
  );
}
