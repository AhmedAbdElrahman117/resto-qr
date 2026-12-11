import 'dart:developer';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:resto_qr/Core/Models/user_model.dart';
import 'package:resto_qr/Core/Utils/app_constants.dart';
import 'package:resto_qr/Core/Utils/app_localiztion.dart';
import 'package:resto_qr/Core/Utils/app_text.dart';
import 'package:resto_qr/Core/Utils/app_theme.dart';
import 'package:resto_qr/Core/Utils/navigation.dart';
import 'package:resto_qr/Core/Utils/responsive.dart';
import 'package:resto_qr/Core/Utils/toast.dart';
import 'package:resto_qr/Core/Widgets/full_width_button.dart';
import 'package:resto_qr/Core/Widgets/loading_view.dart';
import 'package:resto_qr/Feature/Auth/Helper/account_info_helper.dart';
import 'package:resto_qr/Feature/Auth/Helper/business_info_helper.dart';
import 'package:resto_qr/Feature/Auth/View%20Model/Login%20Cubit/login_cubit.dart';
import 'package:resto_qr/Feature/Auth/View%20Model/Sign%20Up%20Cubit/sign_up_cubit.dart';
import 'package:resto_qr/Feature/Auth/View%20Model/Sign%20Up%20Cubit/sign_up_state.dart';
import 'package:resto_qr/Feature/Auth/Views/otp_verification_view.dart';
import 'package:resto_qr/Feature/Auth/Views/sign_up_account_info.dart';
import 'package:resto_qr/Feature/Auth/Views/sign_up_business_info.dart';
import 'package:resto_qr/Feature/Auth/Views/sign_up_success_view.dart';

class SignUpView extends StatefulWidget {
  const SignUpView({super.key});

  @override
  State<SignUpView> createState() => _SignUpViewState();
}

class _SignUpViewState extends State<SignUpView> {
  final PageController pageController = .new();

  final AccountInfoHelper infoHelper = .new();
  final BusinessInfoHelper businessHelper = .new();

  final ValueNotifier<int> currentPage = ValueNotifier(0);

  @override
  void dispose() {
    pageController.dispose();
    currentPage.dispose();
    businessHelper.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalization.of(context);
    return BlocListener<SignUpCubit, SignUpState>(
      listener: listener,
      child: Stack(
        children: [
          Scaffold(
            appBar: AppBar(
              leading: backButton(),
              title: ValueListenableBuilder<int>(
                valueListenable: currentPage,
                builder: (_, page, _) => Text(
                  page == 0 ? l10n.accountInfo : l10n.businessInfo,
                ),
              ),
              centerTitle: true,
            ),
            body: ResponsiveConstrainedBody(
              maxWidth: 600,
              child: Column(
                children: [
                  SizedBox(height: Responsive.h(context, 14, min: 8, max: 18)),
                  _stepIndicator(context),
                  SizedBox(height: Responsive.h(context, 8, min: 4, max: 12)),
                  Expanded(
                    child: PageView(
                      physics: const NeverScrollableScrollPhysics(),
                      controller: pageController,
                      onPageChanged: (value) {
                        currentPage.value = value;
                      },
                      children: [
                        SignUpAccountInfo(
                          accountInfoHelper: infoHelper,
                        ),
                        SignUpBusinessInfo(
                          businessInfoHelper: businessHelper,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: Responsive.h(context, 14, min: 10, max: 20)),
                  SafeArea(
                    top: false,
                    child: Padding(
                      padding: .symmetric(
                        horizontal: Responsive.horizontalPadding(
                          MediaQuery.sizeOf(context).width,
                        ),
                      ),
                      child: switchPageButton(context),
                    ),
                  ),
                  SizedBox(height: Responsive.h(context, 14, min: 8, max: 18)),
                ],
              ),
            ),
          ),

          BlocSelector<SignUpCubit, SignUpState, bool>(
            selector: (state) => state is SignUpLoading,
            builder: (context, state) => LoadingView(show: state),
          ),
        ],
      ),
    );
  }

  Widget _stepIndicator(BuildContext context) {
    final l10n = AppLocalization.of(context);
    final hPad = Responsive.horizontalPadding(MediaQuery.sizeOf(context).width);
    return ValueListenableBuilder<int>(
      valueListenable: currentPage,
      builder: (_, page, _) {
        return Padding(
          padding: .symmetric(horizontal: hPad),
          child: Row(
            children: [
              _stepPill(
                context,
                index: 0,
                label: l10n.account,
                active: page >= 0,
                done: page > 0,
              ),
              Expanded(
                child: Padding(
                  padding: .symmetric(horizontal: Responsive.spacing(context, 8)),
                  child: Divider(
                    color: page >= 1
                        ? AppConstants().neonBlue
                        : AppTheme().borderColor(context),
                    thickness: 2,
                  ),
                ),
              ),
              _stepPill(
                context,
                index: 1,
                label: l10n.business,
                active: page >= 1,
                done: false,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _stepPill(
    BuildContext context, {
    required int index,
    required String label,
    required bool active,
    required bool done,
  }) {
    final color = active
        ? AppConstants().neonBlue
        : AppTheme().secondaryText(context);
    final circleSize = Responsive.w(context, 24, min: 20, max: 28);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: circleSize,
          height: circleSize,
          decoration: BoxDecoration(
            color: active
                ? AppConstants().neonBlue
                : AppTheme().fillColor(context),
            shape: BoxShape.circle,
            border: Border.all(
              color: active
                  ? AppConstants().neonBlue
                  : AppTheme().borderColor(context),
            ),
          ),
          child: Center(
            child: done
                ? Icon(
                    Icons.check_rounded,
                    color: Colors.white,
                    size: Responsive.icon(context, 14),
                  )
                : Text(
                    '${index + 1}',
                    style: AppText().regular12(
                      context,
                      active
                          ? Colors.white
                          : AppTheme().secondaryText(context),
                    ).copyWith(fontWeight: .bold),
                  ),
          ),
        ),
        SizedBox(width: Responsive.spacing(context, 6)),
        Text(
          label,
          style: AppText().semiBold14(context).copyWith(color: color),
        ),
      ],
    );
  }

  void listener(BuildContext context, SignUpState state) {
    if (state is SignUpSucces) {
      context.read<LoginCubit>().quickLogin(user: state.user, openHome: false);
      Navigation().pushReplacement(context, SignUpSuccessView());
    } else if (state is SignUpFailed) {
      Toast().showError(
        title: AppLocalization.of(context).signUpFailed,
        description: state.message,
      );
    }
  }

  Widget switchPageButton(BuildContext context) {
    return FullWidthButton(
      icon: Icons.arrow_forward_ios_rounded,
      label: ValueListenableBuilder(
        valueListenable: currentPage,
        builder: (context, value, child) {
          return Text(
            value > 0
                ? AppLocalization.of(context).verifyEmail
                : AppLocalization.of(context).next,
            style: AppText().semiBold16(context, Colors.white),
          );
        },
      ),
      onPressed: () async {
        if (currentPage.value == 0) {
          checkFirstPage();
        } else if (currentPage.value == 1) {
          await checkSecondPage(context);
        }
      },
    );
  }

  Future<void> checkSecondPage(BuildContext context) async {
    if (businessHelper.validateFields()) {
      var done = await Navigation().push(
        context,
        OtpVerificationView(
          email: infoHelper.emailController.text,
          onError: (message) {
            log(message);
          },
        ),
      );
      if (done == true) {
        // ignore: use_build_context_synchronously
        await context.read<SignUpCubit>().signUp(
          user: createModel(),
          password: infoHelper.passwordController.text,
          imagePath: businessHelper.image,
        );
      }
    }
  }

  void checkFirstPage() {
    infoHelper.constraintController.checkPassword();
    if (infoHelper.validateFields()) {
      pageController.nextPage(
        duration: .new(milliseconds: 250),
        curve: Curves.linear,
      );
    }
  }

  Widget backButton() {
    return ValueListenableBuilder(
      valueListenable: currentPage,
      builder: (context, value, child) => BackButton(
        onPressed: value > 0
            ? () {
                pageController.previousPage(
                  duration: .new(milliseconds: 250),
                  curve: Curves.linear,
                );
              }
            : null,
      ),
    );
  }

  UserModel createModel() {
    return .new(
      email: infoHelper.emailController.text,
      userName: infoHelper.nameController.text,
      phone: infoHelper.phoneController.text,
      restaurantName: businessHelper.nameController.text,
      restaurantAddress: businessHelper.addressController.text,
      restaurantdescription: businessHelper.descriptionController.text,
      createdAt: DateTime.now(),
      lat: businessHelper.selectedPlace!.lat,
      lng: businessHelper.selectedPlace!.lng,
      opensAt: businessHelper.opensAtTimetz,
      closesAt: businessHelper.closesAtTimetz,
    );
  }
}
