import 'package:collection/collection.dart';
import 'package:flutter/material.dart';

import 'z_form_base_binder.dart';

abstract class ZFormDropdownBinder<T, S> extends ZFormBaseBinder<T?> {
  const ZFormDropdownBinder(
    super.fieldKey, {
    required this.values,
    required this.getId,
    required this.getLabel,
    super.propagateErrorOnDirty = false,
    super.key,
  });

  final List<S> values;
  final T Function(S value) getId;
  final String Function(S value) getLabel;

  @override
  State<ZFormDropdownBinder<T, S>> createState();
}

abstract class ZFormDropdownBinderState<T, S, W extends ZFormDropdownBinder<T, S>>
    extends ZFormBasedBinderState<T?, W> {
  T? get selectedValue;
  set selectedValue(T? value);

  @override
  void didUpdateWidget(covariant W oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (!oldWidget.values.equals(widget.values)) {
      final ids = widget.values.map(widget.getId).toList();
      if (!ids.contains(selectedValue)) {
        setRawValue(null);
        setState(() {
          selectedValue = null;
        });
      }
      rootController.validateForm();
    }
  }
}
