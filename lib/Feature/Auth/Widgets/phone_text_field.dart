import 'package:material_ui/material_ui.dart';
import 'package:flutter_intl_phone_field/flutter_intl_phone_field.dart';
import 'package:resto_qr/Core/Utils/app_constants.dart';
import 'package:resto_qr/Core/Utils/app_localiztion.dart';
import 'package:resto_qr/Core/Utils/app_text.dart';
import 'package:resto_qr/Core/Utils/app_theme.dart';
import 'package:resto_qr/Core/Utils/responsive.dart';

class PhoneTextField extends StatelessWidget {
  const PhoneTextField({
    super.key,
    required this.controller,
    this.focusNode,
    this.nextFocus,
    this.onFieldSubmitted,
    this.onChanged,
  });

  final TextEditingController controller;

  final FocusNode? focusNode;
  final FocusNode? nextFocus;

  // if you finished the form and want to perform an action
  final void Function()? onFieldSubmitted;
  final void Function(PhoneNumber number)? onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalization.of(context);
    return IntlPhoneField(
      controller: controller,
      dialogType: DialogType.showModalBottomSheet,
      buildCounter:
          (
            context, {
            required currentLength,
            required isFocused,
            required maxLength,
          }) => null,
      pickerDialogStyle: dialogDecoration(context),
      initialCountryCode: 'EG',
      dropdownTextStyle: AppText().regular14(context),
      focusNode: focusNode,
      decoration: fieldDecoration(context),
      style: AppText().regular16(context),
      onSubmitted: (value) {
        if (nextFocus != null && focusNode != null) {
          focusNode!.unfocus();
          nextFocus!.requestFocus();
        }
        if (onFieldSubmitted != null) {
          onFieldSubmitted!.call();
        }
      },
      onChanged: onChanged,
      validator: (value) {
        if (value == null || value.number.trim().isEmpty) {
          return l10n.phoneRequired;
        } else if (!value.isValidNumber()) {
          return l10n.invalidNumber;
        }
        return null;
      },
    );
  }

  PickerDialogStyle dialogDecoration(BuildContext context) {
    final pad = Responsive.spacing(context, 16);
    return PickerDialogStyle(
      padding: .all(pad),
      searchFieldPadding: .only(
        top: Responsive.spacing(context, 18),
        left: pad,
        right: pad,
      ),
      searchFieldCursorColor: AppConstants().neonBlue,
      backgroundColor: AppTheme().primaryBackground(context),
      countryCodeStyle: AppText().caption(context),
      countryNameStyle: AppText().bold14(context),
      searchFieldInputDecoration: searchCountryDecoration(context),
    );
  }

  InputDecoration fieldDecoration(BuildContext context) {
    final l10n = AppLocalization.of(context);
    final radius = Responsive.radius(context, 8);
    final hintStyle = AppText().regular14(
      context,
      AppTheme().secondaryText(context),
    );
    return InputDecoration(
      filled: true,
      fillColor: AppTheme().fillColor(context),
      border: OutlineInputBorder(
        borderRadius: .circular(radius),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: .circular(radius),
        borderSide: BorderSide(color: AppConstants().errorRed),
      ),
      disabledBorder: OutlineInputBorder(
        borderRadius: .circular(radius),
      ),
      labelText: l10n.phoneNumber,
      prefixIcon: Icon(Icons.phone, size: Responsive.icon(context, 20)),
      prefixIconColor: const Color(0xFF64748B),
      hintText: l10n.enterYourPhoneNumber,
      hintStyle: hintStyle,
      labelStyle: hintStyle,
    );
  }

  InputDecoration searchCountryDecoration(BuildContext context) {
    final l10n = AppLocalization.of(context);
    final radius = Responsive.radius(context, 8);
    final hintStyle = AppText().regular14(
      context,
      AppTheme().secondaryText(context),
    );
    return InputDecoration(
      filled: true,
      fillColor: AppTheme().fillColor(context),
      border: OutlineInputBorder(
        borderRadius: .circular(radius),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: .circular(radius),
        borderSide: BorderSide(color: AppConstants().errorRed),
      ),
      disabledBorder: OutlineInputBorder(
        borderRadius: .circular(radius),
      ),
      labelText: l10n.searchCountry,
      prefixIcon: Icon(Icons.search, size: Responsive.icon(context, 20)),
      prefixIconColor: const Color(0xFF64748B),
      hintText: l10n.enterCountryNameOrCode,
      hintStyle: hintStyle,
      labelStyle: hintStyle,
    );
  }
}
