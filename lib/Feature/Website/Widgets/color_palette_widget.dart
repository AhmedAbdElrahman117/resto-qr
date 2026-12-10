import 'package:flex_color_picker/flex_color_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:resto_qr/Core/Utils/app_constants.dart';
import 'package:resto_qr/Core/Utils/app_text.dart';
import 'package:resto_qr/Core/Utils/app_theme.dart';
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

    return CustomContainer(
      padding: const .symmetric(horizontal: 12, vertical: 16),
      borderRadius: 16,
      child: ValueListenableBuilder<Color>(
        valueListenable: primaryColor,
        builder: (context, selectedColor, _) {
          return ColorPicker(
            color: selectedColor,
            onColorChanged: (Color color) {
              primaryColor.value = color;
            },
            padding: const .all(4),
            width: 38,
            height: 38,
            borderRadius: 10,
            spacing: 8,
            runSpacing: 8,
            wheelDiameter: 200,
            wheelWidth: 18,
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
