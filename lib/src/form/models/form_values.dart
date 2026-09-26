import 'package:zodart/zodart.dart';

import 'form_field_metadata.dart';

/// A materialized snapshot of form values and their associated field metadata.
///
/// The concrete type determines the structure of the raw form values.
sealed class FormValues {
  const FormValues({required this.metadata});

  /// The metadata for all fields contained in this form hierarchy,
  /// keyed by their paths.
  final Map<ZPath, FormFieldMetadata<dynamic>> metadata;
}

/// Form values represented as a single object.
///
/// The raw values are stored as a map from field names to their values.
class FormValuesObject extends FormValues {
  /// Returns a new instance of [FormValuesObject]
  const FormValuesObject({
    required this.rawValue,
    required super.metadata,
  });

  /// The raw values of the form, keyed by field name.
  final Map<String, dynamic> rawValue;
}

/// Form values represented as an array of objects.
///
/// Each item in the array is represented as a map from field names
/// to their raw values.
class FormValuesArray extends FormValues {
  /// Returns a new instance of [FormValuesArray]
  const FormValuesArray({
    required this.rawValue,
    required super.metadata,
  });

  /// The raw values of the array items, with each item represented
  /// as a map from field name to its value.
  final List<Map<String, dynamic>> rawValue;
}
