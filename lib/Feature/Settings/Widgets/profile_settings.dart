import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:resto_qr/Core/Utils/app_constants.dart';
import 'package:resto_qr/Core/Utils/app_localiztion.dart';
import 'package:resto_qr/Core/Utils/app_text.dart';
import 'package:resto_qr/Core/Utils/app_theme.dart';
import 'package:resto_qr/Core/Utils/navigation.dart';
import 'package:resto_qr/Core/Utils/responsive.dart';
import 'package:resto_qr/Core/Utils/toast.dart';
import 'package:resto_qr/Core/Widgets/custom_container.dart';
import 'package:resto_qr/Core/Widgets/custom_text_field.dart';
import 'package:resto_qr/Core/Widgets/full_width_button.dart';
import 'package:resto_qr/Core/Widgets/loading_scaffold.dart';
import 'package:resto_qr/Core/Widgets/sliver_sized_box.dart';
import 'package:resto_qr/Feature/Auth/View%20Model/Login%20Cubit/login_cubit.dart';
import 'package:resto_qr/Feature/Auth/Views/change_password_view.dart';
import 'package:resto_qr/Feature/Auth/Views/otp_verification_view.dart';
import 'package:resto_qr/Feature/Auth/Widgets/phone_text_field.dart';
import 'package:resto_qr/Feature/Auth/Widgets/pick_image_button.dart';
import 'package:resto_qr/Feature/Home/Views/home_view.dart';
import 'package:resto_qr/Feature/Settings/View%20Model/Profile%20Settings%20Cubit/profile_cubit.dart';
import 'package:resto_qr/Feature/Settings/View%20Model/Profile%20Settings%20Cubit/profile_states.dart';

class ProfileSettings extends StatefulWidget {
  const ProfileSettings({super.key});

  @override
  State<ProfileSettings> createState() => _ProfileSettingsState();
}

class _ProfileSettingsState extends State<ProfileSettings> {
  static const double _maxContentWidth = 720;

  late TextEditingController _userNameController;
  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _phoneController;

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final ValueNotifier<bool> _isButtonEnabled = ValueNotifier<bool>(false);

  late String _initialUserName;
  late String _initialName;
  late String _initialPhone;

  bool _isPhoneValid = true;

  String? image;

  @override
  void initState() {
    super.initState();
    _initFields();
  }

  void _initFields() {
    final user = context.read<LoginCubit>().state.user;

    _initialUserName = user.userName;
    _initialName = user.restaurantName;
    _initialPhone = user.phone;

    _userNameController = TextEditingController(text: _initialUserName)
      ..addListener(_validateChanges);
    _nameController = TextEditingController(text: _initialName)
      ..addListener(_validateChanges);
    _emailController = TextEditingController(text: user.email);
    _phoneController = TextEditingController(text: _initialPhone)
      ..addListener(_validateChanges);
  }

  void _onProfileUpdated() {
    final user = context.read<LoginCubit>().state.user;

    setState(() {
      _initialUserName = user.userName;
      _initialName = user.restaurantName;
      _initialPhone = user.phone;

      if (_userNameController.text != _initialUserName) {
        _userNameController.text = _initialUserName;
      }
      if (_nameController.text != _initialName) {
        _nameController.text = _initialName;
      }
      if (_emailController.text != user.email) {
        _emailController.text = user.email;
      }
      if (_phoneController.text != _initialPhone) {
        _phoneController.text = _initialPhone;
      }

      image = null;
    });

    _validateChanges();
  }

  @override
  void dispose() {
    _userNameController.dispose();
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _isButtonEnabled.dispose();
    super.dispose();
  }

  void _validateChanges() {
    final bool hasChanged =
        _userNameController.text.trim() != _initialUserName ||
        _nameController.text.trim() != _initialName ||
        _phoneController.text.trim() != _initialPhone ||
        image != null;

    final bool isValid =
        _userNameController.text.trim().isNotEmpty &&
        _nameController.text.trim().isNotEmpty &&
        _phoneController.text.trim().isNotEmpty &&
        _isPhoneValid;

    _isButtonEnabled.value = hasChanged && isValid;
  }

  Future<void> _startChangePasswordFlow() async {
    final email = context.read<LoginCubit>().state.user.email.trim();
    if (email.isEmpty) return;

    final verified = await Navigation().push(
      context,
      OtpVerificationView(email: email),
    );

    if (verified != true || !mounted) return;

    await Navigation().push(
      context,
      ChangePasswordView(
        email: email,
        onPasswordChanged: (changeCtx) {
          final l10n = AppLocalization.of(changeCtx);
          Toast().showSuccess(
            title: l10n.passwordChanged,
            description: l10n.passwordChangedDescription,
          );
          Navigator.of(changeCtx, rootNavigator: true).pushAndRemoveUntil(
            MaterialPageRoute(builder: (_) => const HomeView()),
            (route) => false,
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalization.of(context);
    final user = context.read<LoginCubit>().state.user;

    final hPad = Responsive.horizontalPaddingOf(context);

    return LoadingScaffold<ProfileCubit, ProfileStates>(
      body: BlocListener<ProfileCubit, ProfileStates>(
        listener: _listener,
        child: Form(
          key: _formKey,
          child: ResponsiveConstrainedBody(
            maxWidth: _maxContentWidth,
            child: CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                SliverAppBar(
                  title: Text(l10n.profileSettings),
                  centerTitle: true,
                  floating: true,
                  snap: true,
                ),

                SliverPadding(
                  padding: .symmetric(horizontal: hPad),
                  sliver: SliverMainAxisGroup(
                    slivers: [
                      SliverSizedBox(height: Responsive.spacing(context, 16)),

                      // Branded Logo Header Card
                      SliverToBoxAdapter(
                        child: CustomContainer(
                          padding: .all(
                            Responsive.w(context, 20, min: 14, max: 24),
                          ),
                          borderRadius: Responsive.radius(context, 20),
                            child: Column(
                              children: [
                                PickImageButton(
                                  key: ValueKey(user.restaurantLogoURL),
                                  initialValue:
                                      user.restaurantLogoURL != null &&
                                          user.restaurantLogoURL!.isNotEmpty
                                      ? [user.restaurantLogoURL!]
                                      : const [],
                                  title: l10n.updateLogo,
                                  onImageSelected: (imagePath) {
                                    image = imagePath;
                                    _validateChanges();
                                  },
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  user.restaurantName,
                                  textAlign: .center,
                                  maxLines: 1,
                                  overflow: .ellipsis,
                                  style: AppText().bold18(context),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  l10n.updateLogoDescription,
                                  textAlign: .center,
                                  style: AppText().smallTag(context),
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SliverSizedBox(height: 24),

                        // Business Details Section
                        SliverToBoxAdapter(
                          child: Text(
                            l10n.businessDetails,
                            style: AppText().semiBold18(context),
                          ),
                        ),

                        const SliverSizedBox(height: 4),

                        SliverToBoxAdapter(
                          child: Text(
                            l10n.businessDetailsDescription,
                            style: AppText().caption(context),
                          ),
                        ),

                        const SliverSizedBox(height: 14),

                        SliverToBoxAdapter(
                          child: CustomContainer(
                            padding: const .all(16),
                            borderRadius: 16,
                            child: Column(
                              spacing: 16,
                              children: [
                                CustomTextField(
                                  controller: _userNameController,
                                  prefixIcon: Icons.person_outline_rounded,
                                  labelText: l10n.username,
                                  hintText: l10n.usernameHint,
                                  validator: (value) {
                                    if (value == null || value.trim().isEmpty) {
                                      return l10n.usernameRequired;
                                    }
                                    return null;
                                  },
                                ),
                                CustomTextField(
                                  controller: _nameController,
                                  prefixIcon: Icons.storefront_rounded,
                                  labelText: l10n.restaurantName,
                                  hintText: l10n.restaurantNameHint,
                                  validator: (value) {
                                    if (value == null || value.trim().isEmpty) {
                                      return l10n.restaurantNameRequired;
                                    }
                                    return null;
                                  },
                                ),
                                CustomTextField(
                                  controller: _emailController,
                                  prefixIcon: Icons.email_outlined,
                                  suffix: Icon(
                                    Icons.lock_outline_rounded,
                                    size: 18,
                                    color: AppTheme().secondaryText(context),
                                  ),
                                  enabled: false,
                                  labelText: l10n.businessEmail,
                                  hintText: '',
                                ),
                                PhoneTextField(
                                  controller: _phoneController,
                                  onChanged: (number) {
                                    try {
                                      _isPhoneValid = number.isValidNumber();
                                    } catch (_) {
                                      _isPhoneValid = false;
                                    }
                                    _validateChanges();
                                  },
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SliverSizedBox(height: 16),

                        SliverToBoxAdapter(
                          child: ValueListenableBuilder<bool>(
                            valueListenable: _isButtonEnabled,
                            builder: (context, isEnabled, _) {
                              return FullWidthButton(
                                labelText: l10n.saveChanges,
                                icon: Icons.save_rounded,
                                onPressed: isEnabled
                                    ? () {
                                        if (_formKey.currentState!.validate()) {
                                          final currentUser = context
                                              .read<LoginCubit>()
                                              .state
                                              .user;
                                          context
                                              .read<ProfileCubit>()
                                              .updateProfile(
                                                userId: currentUser.id!,
                                                userName: _userNameController
                                                    .text
                                                    .trim(),
                                                restaurantName: _nameController
                                                    .text
                                                    .trim(),
                                                phoneNumber: _phoneController
                                                    .text
                                                    .trim(),
                                                imagePath: image,
                                                oldImagePath:
                                                    currentUser
                                                        .restaurantLogoURL ??
                                                    '',
                                              );
                                        }
                                      }
                                    : null,
                              );
                            },
                          ),
                        ),

                        const SliverSizedBox(height: 28),

                        // Account Security & Change Password Section
                        SliverToBoxAdapter(
                          child: Text(
                            l10n.accountSecurity,
                            style: AppText().semiBold18(context),
                          ),
                        ),

                        const SliverSizedBox(height: 12),

                        SliverToBoxAdapter(
                          child: _ChangePasswordCard(
                            onTap: _startChangePasswordFlow,
                          ),
                        ),

                      SliverSizedBox(height: Responsive.spacing(context, 36)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _listener(BuildContext context, state) {
    if (state is ProfileLoadedState) {
      context.read<LoginCubit>().quickLogin(
        user: state.data,
        openHome: false,
      );
      _onProfileUpdated();

      Toast().showSuccess(
        title: AppLocalization.of(context).profileUpdated,
        description: AppLocalization.of(context).profileUpdatedDescription,
      );
    } else if (state is ProfileErrorState) {
      Toast().showError(
        title: AppLocalization.of(context).error,
        description: state.message,
      );
    }
  }
}

class _ChangePasswordCard extends StatelessWidget {
  const _ChangePasswordCard({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalization.of(context);
    final theme = AppTheme();
    final constants = AppConstants();
    final isDark = theme.isDark(context);

    final iconBox = Responsive.w(context, 44, min: 36, max: 50);
    final radius = Responsive.radius(context, 16);

    return Material(
      color: theme.fillColor(context),
      shape: RoundedRectangleBorder(
        borderRadius: .circular(radius),
        side: BorderSide(
          color: theme.borderColor(context),
          width: 1.5,
        ),
      ),
      child: InkWell(
        borderRadius: .circular(radius),
        onTap: onTap,
        child: Padding(
          padding: .all(Responsive.w(context, 16, min: 12, max: 20)),
          child: Row(
            children: [
              Container(
                width: iconBox,
                height: iconBox,
                decoration: BoxDecoration(
                  color: constants.neonBlue.withValues(
                    alpha: isDark ? 0.18 : 0.12,
                  ),
                  borderRadius: .circular(Responsive.radius(context, 12)),
                ),
                child: Icon(
                  Icons.lock_reset_rounded,
                  color: constants.neonBlue,
                  size: Responsive.icon(context, 22, min: 18, max: 26),
                ),
              ),
              SizedBox(width: Responsive.spacing(context, 14)),
              Expanded(
                child: Column(
                  crossAxisAlignment: .start,
                  mainAxisSize: .min,
                  children: [
                    Text(
                      l10n.changePassword,
                      style: AppText().semiBold16(context),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      l10n.changePasswordSubtitle,
                      style: AppText().smallTag(context),
                    ),
                  ],
                ),
              ),
              SizedBox(width: Responsive.spacing(context, 8)),
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: Responsive.icon(context, 16, min: 14, max: 18),
                color: constants.neonBlue,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
