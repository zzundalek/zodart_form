import 'form_field_metadata.dart';

/// Provides utility methods for working with field maps.
extension _FieldMapExt<K, V> on Map<K, V> {
  /// Returns the value associated with [key].
  ///
  /// Throws a [StateError] if the key does not exist in the map.
  V getOrThrow(K key) {
    if (!containsKey(key)) {
      throw StateError(
        'Field $key is missing!',
      );
    }

    return this[key] as V;
  }
}

/// Manages the values and metadata of form fields.
class FormFields {
  // Creates a [FormFields] instance initialized with [defaultValues].
  ///
  /// Each field is initialized with its corresponding value and
  /// [FormFieldMetadata].
  factory FormFields.init({
    Map<String, dynamic> defaultValues = const {},
  }) {
    final rawValues = <String, dynamic>{};
    final formFieldsMetadata = <String, FormFieldMetadata<dynamic>>{};

    for (final MapEntry(key: field, :value) in defaultValues.entries) {
      rawValues[field] = value;
      formFieldsMetadata[field] = FormFieldMetadata.init(value);
    }

    return FormFields._(
      formFieldsMetadata: formFieldsMetadata,
      rawValues: rawValues,
    );
  }

  const FormFields._({
    required Map<String, dynamic> rawValues,
    required Map<String, FormFieldMetadata<dynamic>> formFieldsMetadata,
  }) : _rawValues = rawValues,
       _formFieldsMetadata = formFieldsMetadata;

  /// Stores the current raw values for each field.
  final Map<String, dynamic> _rawValues;

  /// Stores the metadata for each field.
  final Map<String, FormFieldMetadata<dynamic>> _formFieldsMetadata;

  /// Returns an unmodifiable map containing the current raw field values.
  Map<String, dynamic> get rawValues => Map.unmodifiable(_rawValues);

  /// Returns an unmodifiable map containing the metadata for each field.
  Map<String, FormFieldMetadata<dynamic>> get metadata => Map.unmodifiable(_formFieldsMetadata);

  /// Returns a new [FormFields] instance with the value of [fieldPath]
  /// updated to [val].
  ///
  /// The field's metadata is updated accordingly.
  FormFields setRawValue(String fieldPath, dynamic val) {
    final currentFieldMetadata = getFieldMetadata(fieldPath);

    return FormFields._(
      rawValues: {
        ..._rawValues,
        fieldPath: val,
      },
      formFieldsMetadata: {
        ..._formFieldsMetadata,
        fieldPath: currentFieldMetadata.update(val),
      },
    );
  }

  /// Returns a new [FormFields] instance with [fieldPath] initialized
  /// to [val].
  ///
  /// The field's metadata is reset to its initial state.
  FormFields initValue(String fieldPath, dynamic val, {bool dirty = false, bool touched = false}) {
    return FormFields._(
      rawValues: {
        ..._rawValues,
        fieldPath: val,
      },
      formFieldsMetadata: {
        ..._formFieldsMetadata,
        fieldPath: FormFieldMetadata.init(val, dirty: dirty, touched: touched),
      },
    );
  }

  /// Returns a new [FormFields] instance with [fieldPath] marked as touched.
  FormFields setTouched(String fieldPath) {
    final currentFieldMetadata = getFieldMetadata(fieldPath);

    return FormFields._(
      rawValues: _rawValues,
      formFieldsMetadata: {
        ..._formFieldsMetadata,
        fieldPath: currentFieldMetadata.setTouched(),
      },
    );
  }

  /// Returns a new [FormFields] instance with a removed field specified by[fieldPath].
  FormFields removeValue(String fieldPath) {
    return FormFields._(
      rawValues: {..._rawValues}..remove(fieldPath),
      formFieldsMetadata: {..._formFieldsMetadata}..remove(fieldPath),
    );
  }

  /// Returns the raw value associated with [fieldPath].
  ///
  /// Throws a [StateError] if the field does not exist.
  dynamic getRawValue(String fieldPath) => _rawValues.getOrThrow(fieldPath);

  /// Returns the metadata associated with [fieldPath].
  ///
  /// Throws a [StateError] if the field does not exist.
  FormFieldMetadata<dynamic> getFieldMetadata(String fieldPath) => _formFieldsMetadata.getOrThrow(fieldPath);

  /// Returns whether the field at [fieldPath] has been touched.
  bool isTouched(String fieldPath) => getFieldMetadata(fieldPath).touched;

  /// Returns whether the field at [fieldPath] has been modified from
  /// its initial value.
  bool isDirty(String fieldPath) => getFieldMetadata(fieldPath).dirty;
}
