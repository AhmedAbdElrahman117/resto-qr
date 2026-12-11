import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:resto_qr/Core/Utils/app_text.dart';
import 'package:resto_qr/Core/Utils/app_theme.dart';
import 'package:resto_qr/Core/Utils/responsive.dart';
import 'package:resto_qr/Feature/Onboarding/Model/onboadring_page_model.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({
    super.key,
    required this.page,
  });

  final OnboadringPageModel page;

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme();

    return LayoutBuilder(
      builder: (context, constraints) {
        final isLandscapeCompact =
            constraints.maxWidth > constraints.maxHeight &&
            constraints.maxHeight < 460;

        if (isLandscapeCompact) {
          return Row(
            children: [
              Expanded(
                flex: 5,
                child: Padding(
                  padding: .all(Responsive.spacing(context, 12)),
                  child: SvgPicture.asset(
                    page.image,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              SizedBox(width: Responsive.spacing(context, 20)),
              Expanded(
                flex: 6,
                child: Center(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: _textBlock(context, theme, alignStart: true),
                  ),
                ),
              ),
            ],
          );
        }

        final imageMaxWidth = Responsive.w(context, 300, min: 190, max: 380);
        final imageMaxHeight = (constraints.maxHeight * 0.54).clamp(
          140.0,
          360.0,
        );
        final gap = Responsive.h(context, 28, min: 14, max: 36);

        return Column(
          mainAxisAlignment: .center,
          children: [
            Expanded(
              child: Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: imageMaxWidth,
                    maxHeight: imageMaxHeight,
                  ),
                  child: SvgPicture.asset(
                    page.image,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
            SizedBox(height: gap),
            ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: Responsive.w(context, 360, min: 260, max: 480),
              ),
              child: _textBlock(context, theme),
            ),
            SizedBox(height: Responsive.h(context, 8, min: 4, max: 12)),
          ],
        );
      },
    );
  }

  Widget _textBlock(
    BuildContext context,
    AppTheme theme, {
    bool alignStart = false,
  }) {
    return Column(
      mainAxisSize: .min,
      crossAxisAlignment: alignStart ? .start : .center,
      children: [
        Text(
          page.title,
          style: AppText().bold24(context),
          textAlign: alignStart ? .start : .center,
        ),
        SizedBox(height: Responsive.h(context, 14, min: 8, max: 20)),
        Text(
          page.description,
          style: AppText()
              .regular16(context, theme.secondaryText(context))
              .copyWith(height: 1.45),
          textAlign: alignStart ? .start : .center,
        ),
      ],
    );
  }
}
