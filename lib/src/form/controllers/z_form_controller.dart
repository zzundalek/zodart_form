import 'package:zodart/zodart.dart';

/// ZodArt Form controller
abstract interface class ZFormController<T extends Object> {
  /// Returns the latest cached form validation result.
  ZRes<T> get value;

  /// Submits the form and returns the validation result.
  ZRes<T> submitForm();

  /// Validates the form.
  ///
  /// If [debounceInMs] is provided, validation is delayed by the specified
  /// duration.
  void validateForm({int? debounceInMs});

  /// Returns the number of times the form has been submitted.
  int get submitCount;
}
