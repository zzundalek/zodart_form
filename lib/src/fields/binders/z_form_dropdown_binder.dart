import 'package:collection/collection.dart';
import 'package:flutter/material.dart';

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
  /// If [initialSelection] is not present in [dropdownMenuEntries], the
  /// initial value is set to `null`.
  ZFormDropdownBinder(
    super.fieldKey, {
    required this.dropdownMenuEntries,
    required T? initialSelection,
    super.propagateErrorForUntouched = false,
    super.key,
  }) : super(
         debounceInMs: null,
         initialValue: normalizeValue(initialSelection, dropdownMenuEntries),
       );

  /// The entries available in the dropdown.
  final List<DropdownMenuEntry<T>> dropdownMenuEntries;

  /// Returns [val] if it is present in [dropdownMenuEntries].
  ///
  /// Returns `null` if [val] is `null` or is not present in the available
  /// dropdown entries.
  static T? normalizeValue<T>(
    T? val,
    List<DropdownMenuEntry<T>> dropdownMenuEntries,
  ) {
    if (val == null) {
      return null;
    }

    return dropdownMenuEntries.any((entry) => entry.value == val) ? val : null;
  }
}

/// Base state for [ZFormDropdownBinder] widgets.
///
/// Keeps the form value synchronized with the available dropdown entries.
/// If the available entries change and the current form value is no longer
/// available, the value is cleared and the form is revalidated.
abstract class ZFormDropdownBinderState<T, W extends ZFormDropdownBinder<T>> extends ZFormFieldBinderState<T?, W> {
  @override
  void didUpdateWidget(covariant W oldWidget) {
    super.didUpdateWidget(oldWidget);

    final newEntries = widget.dropdownMenuEntries;
    final oldEntries = oldWidget.dropdownMenuEntries;

    // Reset the selected value if it is no longer available.
    if (!newEntries.equals(oldEntries)) {
      final selectedValue = getRawValue();

      if (!newEntries.any((entry) => entry.value == selectedValue)) {
        initValue(null);
      }

      rootController.validateForm();
    }
  }

  @override
  void setRawValue(T? val) {
    // Set touched to true on a value select
    setTouched();
    super.setRawValue(val);
  }
}
