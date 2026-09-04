import 'package:flutter/widgets.dart';

import '../controllers/form_controller.dart';
import '../controllers/root_form_controller.dart';

/// An inherited widget that provides access to a [RootFormController] and its
/// associated [FormController] within the widget tree.
///
/// The [rootController] represents the root form controller, while the
/// [childController] represents the controller associated with the current
/// child form.
class RootFormControllerInherited extends InheritedWidget {
  /// Creates a [RootFormControllerInherited].
  ///
  /// The [rootController] and [childController] are made available to
  /// descendants through the widget tree.
  const RootFormControllerInherited({
    required this.rootController,
    required this.childController,
    required super.child,
    super.key,
  });

  /// The root controller associated with the form hierarchy.
  final RootFormController rootController;

  /// The controller associated with the child form.
  final FormController childController;

  /// Returns the nearest [RootFormController] from the widget tree.
  ///
  /// Throws a [StateError] if no [RootFormControllerInherited] is found
  /// in the widget tree.
  static RootFormController of(BuildContext context) {
    final widget = context.dependOnInheritedWidgetOfExactType<RootFormControllerInherited>();
    if (widget == null) {
      throw StateError(
        'RootFormController has not been found! Make sure that the caller is a descendant of a root form.',
      );
    }
    return widget.rootController;
  }

  /// Indicates whether dependents should be notified when this widget updates.
  ///
  /// This widget always returns `false` because changes to the controllers
  /// themselves do not require dependents to rebuild through this inherited
  /// widget.
  @override
  bool updateShouldNotify(covariant InheritedWidget oldWidget) {
    return false;
  }
}
