import 'package:material_ui/material_ui.dart';
import 'package:resto_qr/Feature/Maps/Model/place_model.dart';

class BusinessInfoHelper {
  final TextEditingController nameController = .new();
  final TextEditingController addressController = .new();
  final TextEditingController descriptionController = .new();
  final TextEditingController locationController = .new();

  final ValueNotifier<TimeOfDay?> openTime = .new(null);
  final ValueNotifier<TimeOfDay?> closeTime = .new(null);

  String? image;

  final FocusNode nameFocus = .new();
  final FocusNode addressFocus = .new();
  final FocusNode descriptionFocus = .new();

  final GlobalKey<FormState> businessInfo = .new();

  PlaceModel? selectedPlace;

  String? get opensAtTimetz => toTimetz(openTime.value);
  String? get closesAtTimetz => toTimetz(closeTime.value);

  bool validateFields() =>
      businessInfo.currentState != null &&
      businessInfo.currentState!.validate();

  /// Formats a [TimeOfDay] in 12-hour format (e.g. `09:00 AM`, `11:30 PM`).
  static String formatTime12Hour(TimeOfDay time) {
    final hour12 = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
    final hh = hour12 < 10 ? '0$hour12' : '$hour12';
    final mm = time.minute < 10 ? '0${time.minute}' : '${time.minute}';
    final period = time.period == DayPeriod.am ? 'AM' : 'PM';
    return '$hh:$mm $period';
  }

  /// Converts a [TimeOfDay] into PostgreSQL `timetz` format (`HH:mm:00+HH:mm`).
  static String? toTimetz(TimeOfDay? time) {
    if (time == null) return null;
    final hh = time.hour < 10 ? '0${time.hour}' : '${time.hour}';
    final mm = time.minute < 10 ? '0${time.minute}' : '${time.minute}';
    final offset = DateTime.now().timeZoneOffset;
    final sign = offset.isNegative ? '-' : '+';
    final absMinutes = offset.inMinutes.abs();
    final offH = absMinutes ~/ 60;
    final offM = absMinutes % 60;
    final oh = offH < 10 ? '0$offH' : '$offH';
    final om = offM < 10 ? '0$offM' : '$offM';
    return '$hh:$mm:00$sign$oh:$om';
  }

  void dispose() {
    nameController.dispose();
    addressController.dispose();
    descriptionController.dispose();
    locationController.dispose();
    openTime.dispose();
    closeTime.dispose();
    nameFocus.dispose();
    addressFocus.dispose();
    descriptionFocus.dispose();
  }
}
