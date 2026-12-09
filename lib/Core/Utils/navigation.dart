import 'package:material_ui/material_ui.dart';

class Navigation {
  Navigation._();

  static Navigation? _instance;

  factory Navigation() => _instance ??= Navigation._();

  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  Future<dynamic> push(BuildContext context, Widget to) {
    return Navigator.of(context).push(
      MaterialPageRoute(builder: (context) => to),
    );
  }

  void pop(BuildContext context, [dynamic result]) {
    return Navigator.of(context).pop(result);
  }

  dynamic pushReplacement(BuildContext context, Widget to) {
    return Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => to),
    );
  }
}
