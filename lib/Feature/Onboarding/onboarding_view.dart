import 'package:material_ui/material_ui.dart';
import 'package:resto_qr/Core/Utils/assets.dart';
import 'package:resto_qr/Core/Utils/app_localiztion.dart';
import 'package:resto_qr/Core/Utils/responsive.dart';
import 'package:resto_qr/Core/Widgets/page_indicator.dart';
import 'package:resto_qr/Feature/Onboarding/Model/onboadring_page_model.dart';
import 'package:resto_qr/Feature/Onboarding/Widgets/onboarding_page.dart';
import 'package:resto_qr/Feature/Onboarding/Widgets/page_switch_button.dart';

class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  final PageController _pageController = PageController();
  final ValueNotifier<bool> isLastPage = ValueNotifier(false);

  List<OnboadringPageModel> _buildPages(BuildContext context) {
    final l10n = AppLocalization.of(context);
    return [
      OnboadringPageModel(
        image: Assets.imagesOnboarding1,
        title: l10n.registerRestaurant,
        description: l10n.registerRestaurantDescription,
      ),
      OnboadringPageModel(
        image: Assets.imagesOnboarding2,
        title: l10n.buildYourMenu,
        description: l10n.buildYourMenuDescription,
      ),
      OnboadringPageModel(
        image: Assets.imagesOnboarding3,
        title: l10n.generateQrCodes,
        description: l10n.generateQrCodesDescription,
      ),
      OnboadringPageModel(
        image: Assets.imagesOnboarding4,
        title: l10n.dataDrivenDecisions,
        description: l10n.dataDrivenDecisionsDescription,
      ),
      OnboadringPageModel(
        image: Assets.imagesOnboarding5,
        title: l10n.manageMultipleBranches,
        description: l10n.manageMultipleBranchesDescription,
      ),
    ];
  }

  @override
  void dispose() {
    _pageController.dispose();
    isLastPage.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pages = _buildPages(context);
    final pageCount = pages.length;

    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final horizontalPad = Responsive.horizontalPadding(
              constraints.maxWidth,
            );
            final sectionGap = Responsive.h(context, 20, min: 12, max: 28);
            final bottomPad = Responsive.h(context, 16, min: 10, max: 24);

            return ResponsiveConstrainedBody(
              maxWidth: 640,
              child: Padding(
                padding: .fromLTRB(
                  horizontalPad,
                  Responsive.h(context, 12, min: 8, max: 20),
                  horizontalPad,
                  bottomPad,
                ),
                child: Column(
                  children: [
                    Expanded(
                      child: PageView.builder(
                        controller: _pageController,
                        onPageChanged: (value) {
                          isLastPage.value = value == pageCount - 1;
                        },
                        itemCount: pageCount,
                        itemBuilder: (context, index) =>
                            OnboardingPage(page: pages[index]),
                      ),
                    ),
                    SizedBox(height: sectionGap),
                    PageIndicator(
                      pageController: _pageController,
                      pageCount: pageCount,
                    ),
                    SizedBox(height: sectionGap),
                    PageSwitchButton(
                      pageController: _pageController,
                      isLastPage: isLastPage,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
