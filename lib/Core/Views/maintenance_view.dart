import 'package:material_ui/material_ui.dart';
import 'package:resto_qr/Core/Utils/app_text.dart';
import 'package:resto_qr/Core/Utils/assets.dart';
import 'package:resto_qr/Core/Utils/responsive.dart';
import 'package:resto_qr/Core/Widgets/universal_image.dart';
import 'package:resto_qr/generated/l10n.dart';

class MaintenanceView extends StatelessWidget {
  const MaintenanceView({super.key});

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
                crossAxisAlignment: .center,
                children: [
                  SizedBox(
                    height: imageSize,
                    child: UniversalImage(
                      source: Assets.imagesMaintenance,
                      fit: BoxFit.contain,
                    ),
                  ),

                  SizedBox(height: Responsive.spacing(context, 24)),

                  Text(
                    l10n?.appUnderMaintenance ?? 'App Under Maintenance',
                    style: AppText().bold24(context),
                    textAlign: .center,
                  ),

                  SizedBox(height: Responsive.spacing(context, 16)),

                  Text(
                    l10n?.appUnderMaintenanceDescription ??
                        'We are currently upgrading the app to bring you a faster and smoother experience. Thanks for your patience—we will be back up and running very soon!',
                    style: AppText().regular18(context),
                    textAlign: .center,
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
