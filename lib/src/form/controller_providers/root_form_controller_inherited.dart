import 'package:flutter/widgets.dart';

import '../controllers/form_controller.dart';
import '../controllers/root_form_controller.dart';

class RootFormControllerInherited extends InheritedWidget {
  const RootFormControllerInherited({
    required this.rootController,
    required this.childController,
    required super.child,
    super.key,
  });

  final RootFormController rootController;
  final FormController childController;

  @override
  bool updateShouldNotify(covariant InheritedWidget oldWidget) {
    return false;
  }
}
