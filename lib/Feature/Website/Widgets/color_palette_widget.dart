import 'package:flex_color_picker/flex_color_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:resto_qr/Core/Utils/app_constants.dart';
import 'package:resto_qr/Core/Utils/app_text.dart';
import 'package:resto_qr/Core/Utils/app_theme.dart';
import 'package:resto_qr/Core/Utils/responsive.dart';
import 'package:resto_qr/Core/Widgets/custom_container.dart';

class ColorPaletteWidget extends StatelessWidget {
  const ColorPaletteWidget({
    super.key,
    required this.primaryColor,
  });

  final ValueNotifier<Color> primaryColor;

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme();
    final neonBlue = AppConstants().neonBlue;
    final swatchSize = Responsive.w(context, 38, min: 30, max: 44);
    final wheelSize = Responsive.w(context, 196, min: 150, max: 240);

    return CustomContainer(
      padding: .symmetric(
        horizontal: Responsive.w(context, 12, min: 8, max: 16),
        vertical: Responsive.w(context, 16, min: 12, max: 20),
      ),
      borderRadius: Responsive.radius(context, 16),
      child: ValueListenableBuilder<Color>(
        valueListenable: primaryColor,
        builder: (context, selectedColor, _) {
          return ColorPicker(
            color: selectedColor,
            onColorChanged: (Color color) {
              primaryColor.value = color;
            },
            padding: const .all(4),
            width: swatchSize,
            height: swatchSize,
            borderRadius: Responsive.radius(context, 10),
            spacing: Responsive.spacing(context, 8),
            runSpacing: Responsive.spacing(context, 8),
            wheelDiameter: wheelSize,
            wheelWidth: Responsive.w(context, 18, min: 14, max: 22),
            wheelHasBorder: true,
            enableShadesSelection: true,
            showColorCode: true,
            colorCodeHasColor: true,
            colorCodeReadOnly: false,
            colorCodeTextStyle: AppText().semiBold14(context),
            selectedPickerTypeColor: neonBlue,
            borderColor: theme.borderColor(context),
            hasBorder: true,
            pickersEnabled: const <ColorPickerType, bool>{
              ColorPickerType.both: false,
              ColorPickerType.primary: true,
              ColorPickerType.accent: false,
              ColorPickerType.bw: false,
              ColorPickerType.custom: false,
              ColorPickerType.wheel: true,
            },
          );
        },
      ),
    );
  }
}
