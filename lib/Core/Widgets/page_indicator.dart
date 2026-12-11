import 'package:material_ui/material_ui.dart';
import 'package:resto_qr/Core/Utils/app_constants.dart';
import 'package:resto_qr/Core/Utils/app_theme.dart';
import 'package:resto_qr/Core/Utils/responsive.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class PageIndicator extends StatelessWidget {
  const PageIndicator({
    super.key,
    required this.pageController,
    required this.pageCount,
  });

  final PageController pageController;
  final int pageCount;

  @override
  Widget build(BuildContext context) {
    final dotSize = Responsive.w(context, 10, min: 8, max: 12);
    final dotSpacing = Responsive.w(context, 12, min: 8, max: 16);

    return SmoothPageIndicator(
      controller: pageController,
      count: pageCount,
      effect: ExpandingDotsEffect(
        activeDotColor: AppConstants().neonBlue,
        dotColor: AppTheme().secondaryText(context),
        dotHeight: dotSize,
        dotWidth: dotSize,
        spacing: dotSpacing,
      ),
    );
  }
}
