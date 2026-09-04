import 'package:flutter/widgets.dart';

import '../controllers/form_controller.dart';

/// An inherited widget that makes a [FormController] available to descendant
/// widgets in the widget tree.
class FormControllerInherited extends InheritedWidget {
  /// Creates a [FormControllerInherited] with the given [controller].
  const FormControllerInherited({
    required this.controller,
    required super.child,
    super.key,
  });

  /// The form controller provided to descendant widgets.
  final FormController controller;

  /// Returns the nearest [FormController] from the widget tree.
  ///
  /// Throws a [StateError] if no [FormControllerInherited] is found
  /// in the widget tree.
  static FormController of(BuildContext context) {
    final widget = context.dependOnInheritedWidgetOfExactType<FormControllerInherited>();
    if (widget == null) {
      throw StateError('FormConroller has not been found! Make sure that the caller is a descendant of a form.');
    }
    return widget.controller;
  }

  /// Indicates whether dependent widgets should be notified when this widget
  /// is updated.
  ///
  /// Always returns `false` because changes to the controller are not expected
  /// to require dependent widgets to rebuild through this inherited widget.
  @override
  bool updateShouldNotify(covariant InheritedWidget oldWidget) {
    return false;
  }
}
