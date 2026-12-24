import 'package:material_ui/material_ui.dart';
import 'package:resto_qr/Core/Entitlement/entitlement_model.dart';

class ComponentModel {
  final String name;
  final String description;
  final String image;
  final Widget preview;
  final Color? color;
  final AppFeature? requiredFeature;

  const ComponentModel({
    required this.name,
    required this.description,
    required this.image,
    required this.preview,
    this.color,
    this.requiredFeature,
  });
}
