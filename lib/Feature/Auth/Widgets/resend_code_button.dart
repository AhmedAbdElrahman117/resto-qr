import 'package:material_ui/material_ui.dart';
import 'package:resto_qr/Core/Utils/app_constants.dart';
import 'package:resto_qr/Core/Utils/app_localiztion.dart';
import 'package:resto_qr/Core/Utils/app_text.dart';
import 'package:resto_qr/Core/Utils/responsive.dart';

class ResendCodeButton extends StatelessWidget {
  const ResendCodeButton({super.key, required this.seconds, this.onTap});

  final ValueNotifier<int> seconds;

  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: seconds,
      builder: (context, value, child) {
        return InkWell(
          onTap: value > 0 ? null : onTap,
          borderRadius: .circular(Responsive.radius(context, 8)),
          child: Padding(
            padding: .all(Responsive.spacing(context, 10)),
            child: Text(
              AppLocalization.of(context).resendCode,
              style: AppText()
                  .caption(context)
                  .copyWith(
                    fontWeight: .w600,
                    color: value > 0 ? null : AppConstants().neonBlue,
                  ),
            ),
          ),
        );
      },
    );
  }
}
