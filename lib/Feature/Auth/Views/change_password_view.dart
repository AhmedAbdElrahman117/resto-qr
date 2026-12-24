import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:resto_qr/Core/Utils/app_text.dart';
import 'package:resto_qr/Core/Utils/app_localiztion.dart';
import 'package:resto_qr/Core/Utils/responsive.dart';
import 'package:resto_qr/Core/Utils/toast.dart';
import 'package:resto_qr/Core/Widgets/full_width_button.dart';
import 'package:resto_qr/Core/Widgets/loading_view.dart';
import 'package:resto_qr/Feature/Auth/Helper/constraint_controller.dart';
import 'package:resto_qr/Feature/Auth/View%20Model/Forgot%20Password%20Cubit/forgot_password_cubit.dart';
import 'package:resto_qr/Feature/Auth/View%20Model/Forgot%20Password%20Cubit/forgot_password_state.dart';
import 'package:resto_qr/Feature/Auth/Widgets/confirm_password_text_field.dart';
import 'package:resto_qr/Feature/Auth/Widgets/password_constraint_card.dart';
import 'package:resto_qr/Feature/Auth/Widgets/password_text_field.dart';

class ChangePasswordView extends StatefulWidget {
  const ChangePasswordView({
    super.key,
    this.cubit,
    required this.email,
    this.onPasswordChanged,
  });

  final String email;
  final ForgotPasswordCubit? cubit;
  final void Function(BuildContext context)? onPasswordChanged;

  @override
  State<ChangePasswordView> createState() => _ChangePasswordViewState();
}

class _ChangePasswordViewState extends State<ChangePasswordView> {
  final GlobalKey<FormState> _formKey = .new();

  final TextEditingController passwordController = .new();

  final TextEditingController confirmPasswordController = .new();

  final FocusNode passwordFocus = .new();

  final FocusNode confirmPasswordFocus = .new();

  final ValueNotifier<bool> isValid = ValueNotifier(false);

  late final ConstraintController constraintController = .new(
    passwordController: passwordController,
  );

  late final ForgotPasswordCubit _cubit;
  late final bool _ownsCubit;

  @override
  void initState() {
    super.initState();
    _ownsCubit = widget.cubit == null;
    _cubit = widget.cubit ?? ForgotPasswordCubit();
  }

  @override
  void dispose() {
    passwordController.dispose();
    confirmPasswordController.dispose();
    passwordFocus.dispose();
    confirmPasswordFocus.dispose();
    isValid.dispose();
    constraintController.dispose();
    if (_ownsCubit) {
      _cubit.close();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalization.of(context);
    constraintController.applyLocalizedTitles(context);

    Widget content = Stack(
      children: [
        Scaffold(
          appBar: AppBar(),
          body: SafeArea(
            child: Form(
              key: _formKey,
              child: ResponsiveConstrainedBody(
                maxWidth: 520,
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: Responsive.pagePadding(context, vertical: 20),
                  child: Column(
                    mainAxisSize: .min,
                    children: [
                      Text(
                        l10n.changePassword,
                        style: AppText().bold28(context),
                        textAlign: .center,
                      ),
                      SizedBox(
                        height: Responsive.vGap(context, base: 12),
                      ),
                      Text(
                        l10n.changePasswordDescription,
                        style: AppText().regular16(context),
                        textAlign: .center,
                      ),
                      SizedBox(
                        height: Responsive.h(context, 32, min: 20, max: 40),
                      ),
                      PasswordTextField(
                        controller: passwordController,
                        focusNode: passwordFocus,
                        nextFocus: confirmPasswordFocus,
                        onChanged: (value) {
                          constraintController.checkPassword(value);
                        },
                        validator: (value) => constraintController
                            .validatePassword(context, value),
                      ),
                      SizedBox(
                        height: Responsive.h(context, 22, min: 14, max: 28),
                      ),
                      ConfirmPasswordTextField(
                        controller: confirmPasswordController,
                        passwordController: passwordController,
                        focusNode: confirmPasswordFocus,
                        onFieldSubmitted: () {
                          change();
                        },
                      ),
                      SizedBox(
                        height: Responsive.h(context, 24, min: 16, max: 32),
                      ),
                      passwordConstraints(),
                      SizedBox(
                        height: Responsive.h(context, 32, min: 22, max: 42),
                      ),
                      FullWidthButton(
                        icon: Icons.arrow_forward,
                        labelText: l10n.change,
                        onPressed: () {
                          change();
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),

        BlocSelector<ForgotPasswordCubit, ForgotPasswordState, bool>(
          selector: (state) {
            return state is ForgotPasswordLoading;
          },
          builder: (context, state) {
            return LoadingView(show: state);
          },
        ),
      ],
    );

    if (widget.onPasswordChanged != null) {
      content = BlocListener<ForgotPasswordCubit, ForgotPasswordState>(
        listener: (context, state) {
          if (state is PasswordChangeFailed) {
            Toast().showError(
              title: AppLocalization.of(context).error,
              description: state.message,
            );
          } else if (state is PasswordChangeSuccess) {
            widget.onPasswordChanged!(context);
          }
        },
        child: content,
      );
    }

    return BlocProvider.value(
      value: _cubit,
      child: content,
    );
  }

  void change() {
    constraintController.checkPassword();
    if (_formKey.currentState!.validate() && constraintController.allValid()) {
      _cubit.changePassword(
        email: widget.email,
        password: passwordController.text,
      );
    }
  }

  Widget passwordConstraints() {
    return SizedBox(
      width: double.infinity,
      child: Column(
        crossAxisAlignment: .start,
        spacing: Responsive.gapMd(context),
        children: constraintController.constraints!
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
