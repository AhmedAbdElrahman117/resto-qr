import 'package:material_ui/material_ui.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:resto_qr/Core/Utils/app_constants.dart';
import 'package:resto_qr/Core/Utils/app_localiztion.dart';
import 'package:resto_qr/Core/Utils/app_text.dart';
import 'package:resto_qr/Core/Utils/app_theme.dart';
import 'package:resto_qr/Core/Utils/assets.dart';
import 'package:resto_qr/Core/Utils/navigation.dart';
import 'package:resto_qr/Core/Utils/responsive.dart';
import 'package:resto_qr/Core/Utils/toast.dart';
import 'package:resto_qr/Core/Widgets/full_width_button.dart';
import 'package:resto_qr/Core/Widgets/loading_view.dart';
import 'package:resto_qr/Core/Widgets/logo_box.dart';
import 'package:resto_qr/Feature/Auth/View%20Model/Login%20Cubit/login_cubit.dart';
import 'package:resto_qr/Feature/Auth/View%20Model/Login%20Cubit/login_state.dart';
import 'package:resto_qr/Feature/Auth/Widgets/create_account_button.dart';
import 'package:resto_qr/Feature/Auth/Widgets/email_text_field.dart';
import 'package:resto_qr/Feature/Auth/Widgets/forgot_password_button.dart';
import 'package:resto_qr/Feature/Auth/Widgets/password_text_field.dart';
import 'package:resto_qr/Feature/Home/Views/home_view.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> with TickerProviderStateMixin {
  final TextEditingController emailController = .new();
  final TextEditingController passwordController = .new();

  final GlobalKey<FormState> _formKey = GlobalKey();

  final FocusNode emailFocus = .new();
  final FocusNode passwordFocus = .new();

  late final AnimationController _sheetController = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 750),
  );

  late final AnimationController _logoController = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 400),
  );

  @override
  void initState() {
    super.initState();
    _logoController.forward();
    _sheetController.forward();
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    emailFocus.dispose();
    passwordFocus.dispose();
    _sheetController.dispose();
    _logoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalization.of(context);
    return BlocListener<LoginCubit, LoginState>(
      listener: (context, state) {
        if (state is LoginSuccess) {
          if (state.openHome) {
            Navigation().pushReplacement(context, HomeView());
          }
        } else if (state is LoginFailed) {
          Toast().showError(
            title: l10n.loginFailed,
            description: state.message,
          );
        }
      },
      child: Scaffold(
        body: Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppTheme().primaryBackground(context),
                    AppTheme()
                        .primaryBackground(context)
                        .withValues(alpha: 0.86),
                  ],
                ),
              ),
              child: SafeArea(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final horizontalPad = Responsive.horizontalPadding(
                      constraints.maxWidth,
                    );
                    final isShort = Responsive.isShortHeight(
                      constraints.maxHeight,
                    );
                    final logoWidth = Responsive.w(
                      context,
                      isShort ? 34 : 40,
                      min: 30,
                      max: 48,
                    );
                    final logoPadding = Responsive.w(
                      context,
                      isShort ? 16 : 20,
                      min: 14,
                      max: 24,
                    );
                    final sheetRadius = Responsive.radius(context, 28);

                    return CustomScrollView(
                      physics: const ClampingScrollPhysics(),
                      slivers: [
                        SliverFillRemaining(
                          hasScrollBody: false,
                          child: Column(
                            mainAxisAlignment: .spaceBetween,
                            children: [
                              Expanded(
                                child:
                                    Padding(
                                          padding: .fromLTRB(
                                            horizontalPad,
                                            Responsive.h(
                                              context,
                                              24,
                                              min: 14,
                                              max: 34,
                                            ),
                                            horizontalPad,
                                            Responsive.h(
                                              context,
                                              20,
                                              min: 12,
                                              max: 28,
                                            ),
                                          ),
                                          child: Column(
                                            mainAxisAlignment: .center,
                                            children: [
                                              LogoBox(
                                                padding: logoPadding,
                                                radius: Responsive.radius(
                                                  context,
                                                  18,
                                                ),
                                                child: SvgPicture.asset(
                                                  Assets.imagesLoginLogo,
                                                  width: logoWidth,
                                                ),
                                              ),
                                              SizedBox(
                                                height: Responsive.h(
                                                  context,
                                                  18,
                                                  min: 10,
                                                  max: 22,
                                                ),
                                              ),
                                              Text(
                                                'RestoQR',
                                                style: AppText().bold26(
                                                  context,
                                                ),
                                              ),
                                              SizedBox(
                                                height: Responsive.h(
                                                  context,
                                                  6,
                                                  min: 4,
                                                  max: 10,
                                                ),
                                              ),
                                              Text(
                                                l10n.restQrTagline,
                                                textAlign: .center,
                                                style: AppText().regular14(
                                                  context,
                                                ),
                                              ),
                                            ],
                                          ),
                                        )
                                        .animate(
                                          controller: _logoController,
                                          autoPlay: false,
                                        )
                                        .fadeIn(
                                          delay: const Duration(
                                            milliseconds: 250,
                                          ),
                                          duration: _logoController.duration,
                                        ),
                              ),
                              Align(
                                child: ConstrainedBox(
                                  constraints: const BoxConstraints(
                                    maxWidth: 560,
                                  ),
                                  child: Material(
                                    elevation: 24,
                                    color: AppTheme().sheetColor(context),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: .only(
                                        topLeft: .circular(sheetRadius),
                                        topRight: .circular(sheetRadius),
                                      ),
                                      side: .new(
                                        color: AppTheme().borderColor(context),
                                        width: 1.5,
                                      ),
                                    ),
                                    child: Padding(
                                      padding: .fromLTRB(
                                        horizontalPad + 4,
                                        Responsive.h(
                                          context,
                                          14,
                                          min: 10,
                                          max: 18,
                                        ),
                                        horizontalPad + 4,
                                        Responsive.h(
                                          context,
                                          26,
                                          min: 18,
                                          max: 32,
                                        ),
                                      ),
                                      child: Form(
                                        key: _formKey,
                                        child: Column(
                                          mainAxisSize: .min,
                                          children: [
                                            Container(
                                              width: Responsive.w(
                                                context,
                                                42,
                                                min: 34,
                                                max: 50,
                                              ),
                                              height: 4,
                                              decoration: BoxDecoration(
                                                color: AppTheme().borderColor(
                                                  context,
                                                ),
                                                borderRadius: .circular(4),
                                              ),
                                            ),
                                            SizedBox(
                                              height: Responsive.h(
                                                context,
                                                20,
                                                min: 14,
                                                max: 24,
                                              ),
                                            ),
                                            Align(
                                              alignment:
                                                  AlignmentDirectional
                                                      .centerStart,
                                              child: Text(
                                                l10n.welcomeBack,
                                                style: AppText().bold24(
                                                  context,
                                                ),
                                              ),
                                            ),
                                            SizedBox(
                                              height: Responsive.h(
                                                context,
                                                6,
                                                min: 4,
                                                max: 8,
                                              ),
                                            ),
                                            Align(
                                              alignment:
                                                  AlignmentDirectional
                                                      .centerStart,
                                              child: Text(
                                                l10n.signInToContinue,
                                                style: AppText().regular14(
                                                  context,
                                                ),
                                              ),
                                            ),
                                            SizedBox(
                                              height: Responsive.h(
                                                context,
                                                24,
                                                min: 16,
                                                max: 28,
                                              ),
                                            ),
                                            EmailTextField(
                                              controller: emailController,
                                              focusNode: emailFocus,
                                              nextFocus: passwordFocus,
                                            ),
                                            SizedBox(
                                              height: Responsive.h(
                                                context,
                                                16,
                                                min: 12,
                                                max: 20,
                                              ),
                                            ),
                                            PasswordTextField(
                                              controller: passwordController,
                                              focusNode: passwordFocus,
                                              onFieldSubmitted: login,
                                            ),
                                            SizedBox(
                                              height: Responsive.h(
                                                context,
                                                12,
                                                min: 8,
                                                max: 16,
                                              ),
                                            ),
                                            const Align(
                                              alignment:
                                                  AlignmentDirectional
                                                      .centerEnd,
                                              child: ForgotPasswordButton(),
                                            ),
                                            SizedBox(
                                              height: Responsive.h(
                                                context,
                                                20,
                                                min: 14,
                                                max: 24,
                                              ),
                                            ),
                                            FullWidthButton(
                                              labelText: l10n.login,
                                              icon: Icons.login_rounded,
                                              onPressed: login,
                                            ),
                                            SizedBox(
                                              height: Responsive.h(
                                                context,
                                                22,
                                                min: 16,
                                                max: 28,
                                              ),
                                            ),
                                            const CreateAccountButton(),
                                            SizedBox(
                                              height: Responsive.h(
                                                context,
                                                12,
                                                min: 8,
                                                max: 16,
                                              ),
                                            ),
                                            Row(
                                              mainAxisAlignment: .center,
                                              mainAxisSize: .min,
                                              children: [
                                                Icon(
                                                  Icons.verified_user_outlined,
                                                  size: Responsive.icon(
                                                    context,
                                                    16,
                                                  ),
                                                  color: AppConstants()
                                                      .successColor,
                                                ),
                                                SizedBox(
                                                  width: Responsive.spacing(
                                                    context,
                                                    6,
                                                  ),
                                                ),
                                                Flexible(
                                                  child: Text(
                                                    l10n.secureAccountAccess,
                                                    maxLines: 1,
                                                    overflow: .ellipsis,
                                                    style: AppText().smallTag(
                                                      context,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),

            BlocSelector<LoginCubit, LoginState, bool>(
              selector: (state) => state is LoginLoading,
              builder: (context, isLoading) {
                return LoadingView(show: isLoading);
              },
            ),
          ],
        ),
      ),
    );
  }

  void login() {
    if (_formKey.currentState!.validate()) {
      context.read<LoginCubit>().loginWithEmailAndPassword(
        email: emailController.text,
        password: passwordController.text,
      );
    }
  }
}
