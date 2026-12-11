import 'package:material_ui/material_ui.dart';
import 'package:resto_qr/Core/Utils/app_text.dart';
import 'package:resto_qr/Core/Utils/app_localiztion.dart';
import 'package:resto_qr/Core/Utils/responsive.dart';
import 'package:resto_qr/Core/Widgets/custom_text_field.dart';
import 'package:resto_qr/Feature/Auth/Helper/account_info_helper.dart';
import 'package:resto_qr/Feature/Auth/Widgets/confirm_password_text_field.dart';
import 'package:resto_qr/Feature/Auth/Widgets/email_text_field.dart';
import 'package:resto_qr/Feature/Auth/Widgets/password_constraint_card.dart';
import 'package:resto_qr/Feature/Auth/Widgets/password_text_field.dart';
import 'package:resto_qr/Feature/Auth/Widgets/phone_text_field.dart';

class SignUpAccountInfo extends StatelessWidget {
  const SignUpAccountInfo({
    super.key,
    required this.accountInfoHelper,
  });

  final AccountInfoHelper accountInfoHelper;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalization.of(context);
    final hPad = Responsive.horizontalPadding(MediaQuery.sizeOf(context).width);
    final fieldGap = Responsive.h(context, 12, min: 10, max: 16);
    accountInfoHelper.constraintController.applyLocalizedTitles(context);
    return Form(
      key: accountInfoHelper.accountInfo,
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: .fromLTRB(
          hPad,
          Responsive.h(context, 20, min: 12, max: 24),
          hPad,
          Responsive.h(context, 32, min: 20, max: 40),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.accountInfo,
              style: AppText().bold24(context),
            ),
            SizedBox(height: Responsive.h(context, 6, min: 4, max: 10)),
            Text(
              l10n.createLoginCredentials,
              style: AppText().regular14(context),
            ),
            SizedBox(height: Responsive.h(context, 28, min: 18, max: 36)),

            userNameField(context),
            SizedBox(height: fieldGap),
            EmailTextField(
              controller: accountInfoHelper.emailController,
              focusNode: accountInfoHelper.emailFocus,
              nextFocus: accountInfoHelper.phoneFocus,
            ),
            SizedBox(height: fieldGap),
            PhoneTextField(
              controller: accountInfoHelper.phoneController,
              focusNode: accountInfoHelper.phoneFocus,
              nextFocus: accountInfoHelper.passwordFocus,
            ),
            SizedBox(height: fieldGap),
            PasswordTextField(
              controller: accountInfoHelper.passwordController,
              focusNode: accountInfoHelper.passwordFocus,
              nextFocus: accountInfoHelper.confirmPasswordFocus,
              onChanged: (value) {
                accountInfoHelper.constraintController.checkPassword(value);
              },
              validator: (value) => accountInfoHelper.constraintController
                  .validatePassword(context, value),
            ),
            SizedBox(height: fieldGap),
            ConfirmPasswordTextField(
              controller: accountInfoHelper.confirmPasswordController,
              passwordController: accountInfoHelper.passwordController,
              focusNode: accountInfoHelper.confirmPasswordFocus,
            ),
            SizedBox(height: Responsive.h(context, 16, min: 12, max: 20)),
            passwordConstraints(context),
          ],
        ),
      ),
    );
  }

  CustomTextField userNameField(BuildContext context) {
    final l10n = AppLocalization.of(context);
    return CustomTextField(
      controller: accountInfoHelper.nameController,
      focusNode: accountInfoHelper.nameFocus,
      nextFocus: accountInfoHelper.emailFocus,
      labelText: l10n.userName,
      hintText: l10n.enterYourFullName,
      prefixIcon: Icons.person_rounded,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return l10n.pleaseEnterYourName;
        }
        return null;
      },
    );
  }

  Widget passwordConstraints(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Column(
        crossAxisAlignment: .start,
        spacing: Responsive.spacing(context, 12),
        children: accountInfoHelper.constraintController.constraints!
            .map(
              (e) => ValueListenableBuilder(
                valueListenable: e.value,
                builder: (context, value, child) {
                  return PasswordConstraintCard(
                    constraint: value,
                    text: e.title,
                  );
                },
              ),
            )
            .toList(),
      ),
    );
  }
}
