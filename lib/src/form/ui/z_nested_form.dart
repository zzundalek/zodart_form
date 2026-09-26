// TODO(zzu): check this file
import 'package:flutter/widgets.dart';
import 'package:zodart/zodart.dart';

import '../controller_providers/form_controller_inherited.dart';
import '../controller_providers/root_form_controller_inherited.dart';
import '../controllers/form_controller.dart';
import '../controllers/root_form_controller.dart';

class ZNestedForm<T extends Enum> extends StatefulWidget {
  const ZNestedForm({
    required this.nestedFormKey,
    required this.child,
    super.key,
  });

  final T nestedFormKey;
  final Widget child;

  @override
  State<ZNestedForm<T>> createState() => _ZNestedFormState();
}

class _ZNestedFormState<T extends Enum> extends State<ZNestedForm<T>> {
  late RootFormController rootController;
  late FormController parentController;
  late FormController controller;
  late ZPath fullpath;
  late ZPathItem formId;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    rootController = RootFormControllerInherited.of(context);
    parentController = FormControllerInherited.of(context);

    formId = ZPathItem.property(widget.nestedFormKey.name);
    fullpath = parentController.path.appendPathItem(formId);
    controller = FormController(path: fullpath);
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
