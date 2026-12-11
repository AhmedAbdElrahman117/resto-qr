import 'package:material_ui/material_ui.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:resto_qr/Core/Utils/app_text.dart';
import 'package:resto_qr/Core/Utils/app_localiztion.dart';
import 'package:resto_qr/Core/Utils/app_theme.dart';
import 'package:resto_qr/Core/Utils/responsive.dart';

class OtpTimer extends StatelessWidget {
  const OtpTimer({super.key, required this.seconds});

  final ValueNotifier<int> seconds;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalization.of(context);
    return Container(
      padding: .symmetric(
        horizontal: Responsive.spacing(context, 18),
        vertical: Responsive.spacing(context, 10),
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(Responsive.radius(context, 28)),
        color: AppTheme().fillColor(context),
        border: Border.all(width: 0.5),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          FaIcon(
            FontAwesomeIcons.stopwatch,
            size: Responsive.icon(context, 18),
            color: AppTheme().iconColor(context),
          ),
          SizedBox(width: Responsive.spacing(context, 8)),
          Flexible(
            child: ValueListenableBuilder<int>(
              valueListenable: seconds,
              builder: (context, value, child) {
                final minutes = (value ~/ 60).toString().padLeft(2, '0');
                final secs = (value % 60).toString().padLeft(2, '0');

                return RichText(
                  textAlign: .center,
                  text: TextSpan(
                    text: l10n.resendCodeIn,
                    style: AppText().regular14(context),
                    children: [
                      TextSpan(
                        text: ' $minutes:$secs',
                        style: AppText().bold14(context),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
