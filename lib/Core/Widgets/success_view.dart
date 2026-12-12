import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:resto_qr/Core/Utils/app_text.dart';
import 'package:resto_qr/Core/Utils/responsive.dart';
import 'package:resto_qr/Core/Widgets/full_width_button.dart';

class SuccessView extends StatelessWidget {
  const SuccessView({
    super.key,
    required this.title,
    required this.message,
    this.showButton = false,
    this.buttonTitle,
    this.buttonIcon,
    this.onButtonPressed,
    required this.image,
  });

  final String image;
  final String title;
  final String message;
  final bool showButton;
  final String? buttonTitle;
  final IconData? buttonIcon;
  final void Function()? onButtonPressed;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final hPad = Responsive.horizontalPadding(constraints.maxWidth);
          final imageMaxWidth = Responsive.w(context, 250, min: 170, max: 320);
          final imageMaxHeight = (constraints.maxHeight * 0.36).clamp(
            130.0,
            280.0,
          );

          return SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: ResponsiveConstrainedBody(
                maxWidth: Responsive.compactMaxWidth,
                padding: .symmetric(horizontal: hPad, vertical: 20),
                child: Column(
                  mainAxisAlignment: .center,
                  mainAxisSize: .min,
                  children: [
                    ConstrainedBox(
                      constraints: BoxConstraints(
                        maxWidth: imageMaxWidth,
                        maxHeight: imageMaxHeight,
                      ),
                      child: checkImageType(),
                    ),
                    SizedBox(
                      height: Responsive.h(context, 32, min: 20, max: 44),
                    ),
                    Text(
                      title,
                      style: AppText().bold28(context),
                      textAlign: .center,
                    ),
                    SizedBox(
                      height: Responsive.h(context, 12, min: 8, max: 16),
                    ),
                    Text(
                      message,
                      style: AppText().regular16(context).copyWith(height: 1.45),
                      textAlign: .center,
                    ),
                    SizedBox(
                      height: Responsive.h(context, 40, min: 24, max: 54),
                    ),
                    if (showButton)
                      FullWidthButton(
                        icon: buttonIcon,
                        labelText: buttonTitle,
                        onPressed: onButtonPressed,
                      ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget checkImageType() {
    return image.endsWith('svg')
        ? SvgPicture.asset(image, fit: BoxFit.contain)
        : Image.asset(image, fit: BoxFit.contain);
  }
}
