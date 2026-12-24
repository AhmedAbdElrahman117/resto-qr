import 'package:material_ui/material_ui.dart';

class ConstraintItem {
  String title;
  final RegExp regExp;
  final ValueNotifier<bool?> value;

  ConstraintItem({
    required this.title,
    required this.regExp,
  }) : value = ValueNotifier(null);

  void dispose() {
    value.dispose();
  }
}
