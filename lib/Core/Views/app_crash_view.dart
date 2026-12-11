import 'package:material_ui/material_ui.dart';
import 'package:resto_qr/Core/Utils/app_constants.dart';
import 'package:resto_qr/Core/Utils/app_text.dart';
import 'package:resto_qr/Core/Utils/assets.dart';
import 'package:resto_qr/Core/Utils/navigation.dart';
import 'package:resto_qr/Core/Utils/responsive.dart';
import 'package:resto_qr/Core/Widgets/universal_image.dart';
import 'package:resto_qr/Feature/Splash/splash_view.dart';
import 'package:resto_qr/generated/l10n.dart';

class AppCrashView extends StatelessWidget {
  const AppCrashView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = S.maybeOf(context);
    final imageSize = Responsive.h(context, 230, min: 140, max: 280);

    return Scaffold(
      body: SafeArea(
        child: ResponsiveConstrainedBody(
          maxWidth: 520,
          child: Center(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: .symmetric(
                horizontal: Responsive.horizontalPaddingOf(context),
                vertical: Responsive.spacing(context, 24),
              ),
              child: Column(
                mainAxisAlignment: .center,
                children: [
                  SizedBox(
                    height: imageSize,
                    child: UniversalImage(
                      source: Assets.imagesErrorScreen,
                      fit: BoxFit.contain,
                    ),
                  ),

                  SizedBox(height: Responsive.spacing(context, 32)),

                  Text(
                    l10n?.appCrashTitle ?? 'We\'re sorry, something went wrong',
                    textAlign: .center,
                    style: AppText().bold24(context),
                  ),

                  SizedBox(height: Responsive.spacing(context, 16)),

                  Text(
                    l10n?.appCrashDescription ??
                        'We are having trouble displaying this page. Our engineering team has been notified and is working on it.',
                    textAlign: .center,
                    style: AppText().regular18(context),
                  ),

                  SizedBox(height: Responsive.spacing(context, 32)),

                  ElevatedButton(
                    onPressed: () {
                      Navigation().pushReplacement(context, SplashView());
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppConstants().neonBlue,
                      padding: .symmetric(
                        horizontal: Responsive.w(context, 24, min: 18, max: 32),
                        vertical: Responsive.w(context, 12, min: 10, max: 16),
                      ),
                    ),
                    child: Text(
                      l10n?.restartApp ?? 'Restart App',
                      style: AppText().bold16(context, Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
