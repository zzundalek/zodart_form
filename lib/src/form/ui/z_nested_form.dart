import 'package:flutter/widgets.dart';
import 'package:zodart/zodart.dart';

import '../controller_providers/form_controller_inherited.dart';
import '../controller_providers/root_form_controller_inherited.dart';
import '../controllers/form_controller.dart';
import '../controllers/root_form_controller.dart';

class ZNestedForm extends StatefulWidget {
  const ZNestedForm({
    required this.nestedFormKey,
    required this.defaultValues,
    required this.child,
    super.key,
  });

  static ZNestedForm typed<T extends Enum>({
    required Map<T, dynamic> defaultValues,
    required Enum nestedFormKey,
    required Widget child,
    Key? key,
  }) {
    final defaultValuesWithStringKey = {
      for (final MapEntry(:key, :value) in defaultValues.entries) key.name: value,
    };

    return ZNestedForm(
      nestedFormKey: nestedFormKey.name,
      defaultValues: defaultValuesWithStringKey,
      key: key,
      child: child,
    );
  }

  final Map<String, dynamic> defaultValues;
  final String nestedFormKey;
  final Widget child;

  @override
  State<ZNestedForm> createState() => _ZNestedFormState();
}

class _ZNestedFormState extends State<ZNestedForm> {
  late RootFormController rootController;
  late FormController parentController;
  late FormController controller;
  late ZPath fullpath;
  late ZPathItem formId;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final rootInheritedWidget = context.dependOnInheritedWidgetOfExactType<RootFormControllerInherited>();
    // TODO(zzu): Fix the error
    if (rootInheritedWidget == null) {
      throw StateError('Root form has not been found! Make sure that the form is a descendant of a root form.');
    }

    final parentInheritedWidget = context.dependOnInheritedWidgetOfExactType<FormControllerInherited>();
    // TODO(zzu): Fix the error
    if (parentInheritedWidget == null) {
      throw StateError('Parent form has not been found! Make sure that the form has a parent form.');
    }

    rootController = rootInheritedWidget.rootController;
    parentController = parentInheritedWidget.controller;

    formId = ZPathItem.property(widget.nestedFormKey);
    fullpath = parentController.path.appendPathItem(formId);
    controller = FormController(defaultValues: widget.defaultValues, path: fullpath);
    parentController.subscribe(formId, controller);
  }

  @override
  void dispose() {
    parentController.cancelSubscription(formId);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FormControllerInherited(
      controller: controller,
      child: widget.child,
    );
  }
}
