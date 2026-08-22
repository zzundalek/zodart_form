import 'package:flutter/widgets.dart';

import '../controllers/form_controller.dart';

class FormControllerInherited extends InheritedWidget {
  const FormControllerInherited({required this.controller, required super.child, super.key});

  final FormController controller;

  @override
  bool updateShouldNotify(covariant InheritedWidget oldWidget) {
    return false;
  }
}
