import 'package:flutter/material.dart';
import 'package:zodart/zodart.dart';

import 'z_form_controller.dart';

class _ZFormControllerScope<T extends Object> extends InheritedWidget {
  const _ZFormControllerScope({
    required super.child,
    required this.zFormController,
    super.key,
  }) : super();

  final ZFormController<T> zFormController;

  @override
  bool updateShouldNotify(_ZFormControllerScope oldWidget) {
    return true;
  }
}

class ZForm<T extends Object, E extends Enum> extends StatefulWidget {
  const ZForm({
    required this.zObject,
    required Map<E, dynamic> defaultValues,
    required this.builder,
    super.key,
  }) : _defaultValues = defaultValues;

  final Map<E, dynamic> _defaultValues;
  final ZObject<T> zObject;
  final Widget Function(BuildContext context, ZFormController zFormController) builder;

  static ZFormController<T> of<T extends Object>(BuildContext context) {
    final inherited = context.dependOnInheritedWidgetOfExactType<_ZFormControllerScope<T>>();

    if (inherited == null) {
      throw FlutterError(
        'ZForm.of() called with a context that does not contain a ZForm.\n'
        'Make sure your widget is a descendant of ZForm.',
      );
    }
    return inherited.zFormController;
  }

  @override
  State<ZForm> createState() => _ZFormState();
}

class _ZFormState<T extends Object, E extends Enum> extends State<ZForm<T, E>> {
  final formKey = GlobalKey<FormState>();
  late final ZFormController zFormController;

  @override
  void initState() {
    super.initState();
    zFormController = ZFormController(
      zObject: widget.zObject,
      defaultValues: widget._defaultValues,
    );
  }

  @override
  void dispose() {
    zFormController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _ZFormControllerScope(
      zFormController: zFormController,
      child: Form(
        key: formKey,
        child: widget.builder(context, zFormController),
      ),
    );
  }
}
