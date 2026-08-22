import 'package:collection/collection.dart';
import 'package:flutter/material.dart';

import 'z_form_base_binder.dart';

abstract class ZFormListBinder<T, S> extends ZFormBaseBinder<List<T>> {
  const ZFormListBinder(
    super.fieldKey, {
    required this.getId,
    required this.values,
    super.key,
  }) : super(propagateErrorOnDirty: true);

  final List<S> values;
  final T Function(S value) getId;

  @override
  State<ZFormListBinder<T, S>> createState();
}

abstract class ZFormListBinderState<T, S, W extends ZFormListBinder<T, S>> extends ZFormBasedBinderState<List<T>, W> {
  @override
  void didUpdateWidget(covariant W oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!oldWidget.values.equals(widget.values)) {
      final ids = widget.values.map(widget.getId).toList();
      setRawValue(ids);
      rootController.validateForm();
    }
  }
}
