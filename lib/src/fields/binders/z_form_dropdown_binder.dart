import 'package:flutter/material.dart';

import '../../form/models/error_propagation_type.dart';
import 'z_form_field_binder.dart';

/// Base class for form binders backed by a Flutter [DropdownMenu].
///
/// [T] is the type of the value stored by the form.
abstract class ZFormDropdownBinder<T> extends ZFormFieldBinder<T> {
  /// Creates a dropdown form binder.
  ///
  /// [dropdownMenuEntries] contains the available options in the dropdown.
  /// [initialSelection] specifies the initially selected value.
  ///
  /// Selected value when non-null, must be always present in [dropdownMenuEntries].
  const ZFormDropdownBinder(
    super.fieldKey, {
    required this.dropdownMenuEntries,
    required T? initialSelection,
    super.errorPropagationType = ErrorPropagationType.dirty,
    super.key,
  }) : super(
         debounceInMs: null,
         initialValue: initialSelection,
       );

  /// The entries available in the dropdown.
  final List<DropdownMenuEntry<T>> dropdownMenuEntries;
}

/// Base state for [ZFormDropdownBinder] widgets.
abstract class ZFormDropdownBinderState<T, W extends ZFormDropdownBinder<T>> extends ZFormFieldBinderState<T?, W> {
  @override
  void initState() {
    super.initState();
    _assertValidSelectedValue();
  }

  @override
  void didUpdateWidget(covariant W oldWidget) {
    super.didUpdateWidget(oldWidget);
    _assertValidSelectedValue();
  }

  void _assertValidSelectedValue() {
    final availableEntries = widget.dropdownMenuEntries;
    final selectedValue = currentValue;
    assert(
      selectedValue == null || availableEntries.any((entry) => entry.value == selectedValue),
      'Selected value $selectedValue must be present in dropdownMenuEntries.',
    );
  }

  @override
  void setRawValue(T? val) {
    // Set touched to true on a value select
    setTouched();
    super.setRawValue(val);
  }
}
