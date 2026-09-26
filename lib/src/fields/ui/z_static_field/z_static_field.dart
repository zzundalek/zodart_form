import 'package:flutter/material.dart';

import '../../../form/form.dart';
import '../../binders/z_form_field_binder.dart';

typedef ErrorWidgetBuilder = Widget Function(String errorMessage);

class ZStaticField<T extends Enum, S> extends ZFormFieldBinder<S> {
  ZStaticField(
    T fieldKey, {
    required S value,
    this.errorWidgetBuilder,
    super.errorPropagationType = .always,
    super.key,
  }) : super(
         fieldKey.name,
         initialValue: value,
         debounceInMs: null,
       );

  final ErrorWidgetBuilder? errorWidgetBuilder;

  @override
  State<ZStaticField<T, S>> createState() => _ZStaticFieldState();
}

class _ZStaticFieldState<T extends Enum, S> extends ZFormFieldBinderState<S, ZStaticField<T, S>> {
  @override
  void didUpdateWidget(covariant ZStaticField<T, S> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialValue != oldWidget.initialValue) {
      initValue(widget.initialValue);
      rootController.validateForm();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    rootController.validateForm(); // TODO (zzu): should this be run for all widget types?
  }

  @override
  Widget builder(
    BuildContext context,
    RootFormController<Object> rootController,
    FormController formController,
    String? errorMessage,
  ) {
    if (errorMessage == null) {
      return const SizedBox.shrink();
    }

    final errorWidgetBuilder = widget.errorWidgetBuilder;

    return errorWidgetBuilder != null
        ? errorWidgetBuilder(errorMessage)
        : Text(
            errorMessage,
            style: TextStyle(color: Theme.of(context).colorScheme.error),
          );
  }
}
