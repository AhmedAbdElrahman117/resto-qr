import 'package:material_ui/material_ui.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:resto_qr/Core/Utils/app_constants.dart';
import 'package:resto_qr/Core/Utils/app_text.dart';

class QrCodeWidget extends StatelessWidget {
  const QrCodeWidget({
    super.key,
    required this.data,
    this.embeddedImage,
    this.size = 216,
  });

  final String data;
  final ImageProvider<Object>? embeddedImage;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const .all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: .circular(16),
      ),
      child: QrImageView(
        data: data,
        version: QrVersions.auto,
        size: size,
        backgroundColor: Colors.white,
        eyeStyle: const QrEyeStyle(
          eyeShape: QrEyeShape.square,
          color: Color(0xFF0F172A),
        ),
        dataModuleStyle: const QrDataModuleStyle(
          dataModuleShape: QrDataModuleShape.square,
          color: Color(0xFF0F172A),
        ),
        constrainErrorBounds: true,
        gapless: true,
        embeddedImageEmitsError: true,
        embeddedImage: embeddedImage,
        errorStateBuilder: (context, error) {
          return Column(
            mainAxisAlignment: .center,
            spacing: 12,
            children: [
              Icon(
                Icons.error_outline_rounded,
                color: AppConstants().errorRed,
                size: 40,
              ),
              Text(
                'Uh oh! Something went wrong...',
                textAlign: .center,
                style: AppText().bold16(
                  context,
                  AppConstants().errorRed,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
