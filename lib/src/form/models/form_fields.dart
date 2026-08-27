import 'form_field_metadata.dart';

extension _FieldMapExt<K, V> on Map<K, V> {
  V getOrThrow(K key) {
    if (!containsKey(key)) {
      throw Exception(
        'Field $key is missing! Start by setting a default value!',
      );
    }

    return this[key] as V;
  }
}

class FormFields {
  factory FormFields.init({
    Map<String, dynamic> defaultValues = const {},
  }) {
    final rawValues = <String, dynamic>{};
    final formFieldsMetadata = <String, FormFieldMetadata<dynamic>>{};

    for (final MapEntry(key: field, :value) in defaultValues.entries) {
      rawValues[field] = value;
      formFieldsMetadata[field] = FormFieldMetadata.init(
        initialValue: value,
      );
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

  final Map<String, dynamic> _rawValues;

  final Map<String, FormFieldMetadata<dynamic>> _formFieldsMetadata;

  Map<String, dynamic> get rawValues => Map.unmodifiable(_rawValues);

  Map<String, FormFieldMetadata<dynamic>> get metadata => Map.unmodifiable(_formFieldsMetadata);

  FormFields setRawValue(String fieldPath, dynamic val) {
    final currentFieldMetadata = _getFieldMetadata(fieldPath);

    return FormFields._(
      rawValues: {
        ..._rawValues,
        fieldPath: val,
      },
      formFieldsMetadata: {
        ..._formFieldsMetadata,
        fieldPath: currentFieldMetadata.updateValue(val: val),
      },
    );
  }

  FormFields setTouched(String fieldPath) {
    final currentFieldMetadata = _getFieldMetadata(fieldPath);

    return FormFields._(
      rawValues: _rawValues,
      formFieldsMetadata: {
        ..._formFieldsMetadata,
        fieldPath: currentFieldMetadata.setTouched(),
      },
    );
  }

  dynamic getRawValue(String fieldPath) => _rawValues.getOrThrow(fieldPath);

  FormFieldMetadata<dynamic> _getFieldMetadata(String fieldPath) => _formFieldsMetadata.getOrThrow(fieldPath);

  bool isTouched(String fieldPath) => _getFieldMetadata(fieldPath).touched;

  bool isDirty(String fieldPath) => _getFieldMetadata(fieldPath).dirty;

  dynamic getInitialValue(String fieldPath) => _getFieldMetadata(fieldPath).initialValue;
}
