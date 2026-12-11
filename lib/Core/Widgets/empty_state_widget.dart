import 'package:material_ui/material_ui.dart';
import 'package:resto_qr/Core/Utils/app_text.dart';
import 'package:resto_qr/Core/Utils/assets.dart';
import 'package:resto_qr/Core/Utils/responsive.dart';
import 'package:resto_qr/Core/Widgets/universal_image.dart';

class EmptyStateWidget extends StatelessWidget {
  const EmptyStateWidget({
    super.key,
    required this.title,
    required this.message,
    this.image,
  });

  final String? image;
  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    final imageSize = Responsive.w(context, 150, min: 110, max: 190);
    return Padding(
      padding: .symmetric(
        horizontal: Responsive.horizontalPaddingOf(context),
      ),
      child: Column(
        mainAxisAlignment: .center,
        mainAxisSize: .min,
        children: [
          UniversalImage(
            source: image ?? Assets.imagesNoData,
            height: imageSize,
            width: imageSize,
          ),

          SizedBox(height: Responsive.spacing(context, 24)),

          Text(
            title,
            textAlign: .center,
            style: AppText().semiBold24(context),
          ),

          const SizedBox(height: 6),

          Text(
            message,
            style: AppText().caption(context).copyWith(
              fontSize: Responsive.w(context, 16, min: 14, max: 18),
            ),
            textAlign: .center,
          ),
        ],
      ),
    );
  }
}
