import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:resto_qr/Core/Models/user_model.dart';
import 'package:resto_qr/Core/Utils/app_text.dart';
import 'package:resto_qr/Core/Utils/app_localiztion.dart';
import 'package:resto_qr/Core/Utils/responsive.dart';
import 'package:resto_qr/Core/Widgets/sliver_sized_box.dart';
import 'package:resto_qr/Feature/Auth/View%20Model/Login%20Cubit/login_cubit.dart';
import 'package:resto_qr/Feature/Auth/View%20Model/Login%20Cubit/login_state.dart';
import 'package:resto_qr/Feature/Settings/Widgets/account_setting_options.dart';
import 'package:resto_qr/Feature/Settings/Widgets/logout_button.dart';
import 'package:resto_qr/Feature/Settings/Widgets/profile_info.dart';
import 'package:resto_qr/Feature/Settings/Widgets/version_number.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalization.of(context);
    final hPad = Responsive.horizontalPaddingOf(context);

    return Scaffold(
      body: ResponsiveConstrainedBody(
        maxWidth: 720,
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverAppBar(
              title: Text(l10n.profile),
              centerTitle: true,
              floating: true,
              snap: true,
            ),

            SliverSizedBox(height: Responsive.spacing(context, 16)),

            SliverPadding(
              padding: .symmetric(horizontal: hPad),
              sliver: SliverMainAxisGroup(
                slivers: [
                  SliverToBoxAdapter(
                    child: BlocSelector<LoginCubit, LoginState, UserModel?>(
                      selector: (state) {
                        return state is LoginSuccess ? state.user : null;
                      },
                      builder: (context, state) {
                        return ProfileInfo(info: state ?? EmptyUser());
                      },
                    ),
                  ),

                  SliverSizedBox(height: Responsive.spacing(context, 28)),

                  SliverToBoxAdapter(
                    child: Text(
                      l10n.accountSettings,
                      style: AppText().semiBold16(context),
                    ),
                  ),

                  const SliverSizedBox(height: 4),

                  SliverToBoxAdapter(
                    child: Text(
                      l10n.accountSettingsDescription,
                      style: AppText().caption(context),
                    ),
                  ),

                  SliverSizedBox(height: Responsive.spacing(context, 16)),

                  const AccountSettingOptions(),

                  SliverSizedBox(height: Responsive.spacing(context, 36)),

                  const SliverToBoxAdapter(child: LogoutButton()),

                  SliverSizedBox(height: Responsive.spacing(context, 20)),

                  const SliverToBoxAdapter(child: VersionNumber()),

                  SliverSizedBox(height: Responsive.spacing(context, 32)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
