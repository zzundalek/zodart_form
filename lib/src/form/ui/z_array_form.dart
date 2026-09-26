// TODO(zzu): check this file
import 'package:flutter/widgets.dart';
import 'package:zodart/zodart.dart';

import '../controller_providers/form_controller_inherited.dart';
import '../controller_providers/root_form_controller_inherited.dart';
import '../controllers/array_form_controller.dart';
import '../controllers/form_controller.dart';
import '../controllers/root_form_controller.dart';

typedef ZArrayFormItemBuilder<T> = Widget Function(void Function() remove, int index, T? value);
typedef ZArrayFormAddItemBuilder<T> = Widget Function(void Function([T?]) add);

class ZArrayForm<T extends Enum, S> extends StatefulWidget {
  const ZArrayForm({
    required this.arrayFormKey,
    required this.addBuilder,
    required this.initialValues,
    required this.builder,
    super.key,
  });

  final T arrayFormKey;
  final List<S> initialValues;
  final ZArrayFormItemBuilder<S> builder;
  final ZArrayFormAddItemBuilder<S> addBuilder;

  @override
  State<ZArrayForm<T, S>> createState() => _ZArrayFormState();
}

class _ZArrayFormState<T extends Enum, S> extends State<ZArrayForm<T, S>> {
  late RootFormController rootController;
  late FormController parentController;
  late ArrayFormController<S> controller;
  late ZPath fullpath;
  late ZPathItem formId;

  List<FormController> get childControllers => controller.childFormControllers;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    rootController = RootFormControllerInherited.of(context);
    parentController = FormControllerInherited.of(context);

    formId = ZPathItem.property(widget.arrayFormKey.name);
    fullpath = parentController.path.appendPathItem(formId);
    controller = ArrayFormController(
      path: fullpath,
      initalValues: widget.initialValues,
    );
    parentController.subscribe(formId, controller);
  }

  @override
  void dispose() {
    parentController.cancelSubscription(formId);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Column(
    children: [
      widget.addBuilder(
        ([value]) {
          setState(() {
            controller.add(value);
          });
        },
      ),
      ...childControllers.indexed.map((item) {
        final (index, childController) = item;

        return FormControllerInherited(
          key: Key('${childController.hashCode}'),
          controller: childController,
          child: widget.builder(
            () {
              setState(() {
                controller.remove(index);
                rootController.validateForm();
              });
            },
            index,
            controller.initialValues[index],
          ),
        );
      }),
    ],
  );
}
