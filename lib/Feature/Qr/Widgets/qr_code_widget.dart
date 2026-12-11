import 'package:material_ui/material_ui.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:resto_qr/Core/Utils/app_constants.dart';
import 'package:resto_qr/Core/Utils/app_localiztion.dart';
import 'package:resto_qr/Core/Utils/app_text.dart';
import 'package:resto_qr/Core/Utils/responsive.dart';

class QrCodeWidget extends StatelessWidget {
  const QrCodeWidget({
    super.key,
    required this.data,
    this.embeddedImage,
    this.size,
  });

  final String data;
  final ImageProvider<Object>? embeddedImage;
  final double? size;

  @override
  Widget build(BuildContext context) {
    final qrSize = size ?? Responsive.w(context, 200, min: 155, max: 250);
    final pad = Responsive.w(context, 14, min: 10, max: 18);

    return Container(
      padding: .all(pad),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: .circular(Responsive.radius(context, 16)),
      ),
      child: QrImageView(
        data: data,
        version: QrVersions.auto,
        size: qrSize,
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
            spacing: Responsive.spacing(context, 12),
            children: [
              Icon(
                Icons.error_outline_rounded,
                color: AppConstants().errorRed,
                size: Responsive.icon(context, 40, min: 32, max: 48),
              ),
              Text(
                AppLocalization.of(context).unexpectedErrorDescription,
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
