import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:resto_qr/Core/Dialogs/general_dialog.dart';
import 'package:resto_qr/Core/Utils/app_constants.dart';
import 'package:resto_qr/Core/Utils/app_dialogs.dart';
import 'package:resto_qr/Core/Utils/app_localiztion.dart';
import 'package:resto_qr/Core/Utils/app_text.dart';
import 'package:resto_qr/Core/Utils/navigation.dart';
import 'package:resto_qr/Core/Utils/toast.dart';
import 'package:resto_qr/Core/Widgets/full_width_button.dart';
import 'package:resto_qr/Feature/Auth/View%20Model/Login%20Cubit/login_cubit.dart';
import 'package:resto_qr/Feature/Auth/View%20Model/Login%20Cubit/login_state.dart';
import 'package:resto_qr/Feature/Auth/Views/login_view.dart';

class LogoutButton extends StatelessWidget {
  const LogoutButton({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalization.of(context);
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final Color red = AppConstants().errorRed;

    return Center(
      child: FullWidthButton(
        label: Text(
          l10n.signOut,
          style: AppText()
              .bold16(context)
              .copyWith(
                color: isDark ? red.withValues(alpha: 0.9) : red,
              ),
        ),
        backgroundColor: red.withValues(alpha: isDark ? 0.15 : 0.05),
        border: BorderSide(
          color: red.withValues(alpha: isDark ? 0.6 : 0.4),
          width: 1.5,
        ),
        icon: Icons.logout_rounded,
        iconColor: isDark ? red.withValues(alpha: 0.9) : red,
        iconAlignment: .start,
        onPressed: () {
          AppDialogs().showDialog(
            context: context,
            child: BlocConsumer<LoginCubit, LoginState>(
              listener: (dialogCtx, state) {
                if (state is SignOutSuccess) {
                  Navigator.of(dialogCtx, rootNavigator: true)
                      .pushAndRemoveUntil(
                        MaterialPageRoute(builder: (_) => const LoginView()),
                        (route) => false,
                      );
                } else if (state is SignOutFailed) {
                  Navigation().pop(dialogCtx);
                  Toast().showError(
                    title: AppLocalization.of(dialogCtx).error,
                    description: state.message,
                  );
                }
              },
              builder: (dialogCtx, state) {
                return GeneralDialog(
                  confirmButtonLabel: l10n.signOut,
                  title: l10n.signOutConfirmation,
                  message: l10n.signoutDescription,
                  confirmButtonIcon: Icons.logout_rounded,
                  isLoading: state is SignOutLoading,
                  onConfirm: (_) {
                    dialogCtx.read<LoginCubit>().logout();
                  },
                );
              },
            ),
          );
        },
      ),
    );
  }
}
