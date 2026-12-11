import 'package:material_ui/material_ui.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:resto_qr/Core/Utils/app_constants.dart';
import 'package:resto_qr/Core/Utils/responsive.dart';

class LoadingWidget extends StatelessWidget {
  const LoadingWidget({super.key, this.size});

  final double? size;

  @override
  Widget build(BuildContext context) {
    return LoadingAnimationWidget.waveDots(
      color: AppConstants().neonBlue,
      size: size ?? Responsive.w(context, 46, min: 34, max: 58),
    );
  }
}
