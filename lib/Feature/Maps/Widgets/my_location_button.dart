import 'package:material_ui/material_ui.dart';
import 'package:resto_qr/Core/Utils/app_constants.dart';
import 'package:resto_qr/Core/Utils/app_localiztion.dart';

class MyLocationButton extends StatelessWidget {
  const MyLocationButton({super.key, this.onPressed});

  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: onPressed,
      backgroundColor: AppConstants().neonBlue,
      shape: const CircleBorder(),
      tooltip: AppLocalization.of(context).currentLocation,
      child: const Icon(Icons.my_location),
    );
  }
}
