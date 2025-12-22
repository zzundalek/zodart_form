extension _FieldMapExt<K, V> on Map<K, V> {
  V getOrThrow(K key) {
    if (!containsKey(key)) {
      throw Exception(
        'Field $key is missing! Start by setting a default value!',
      );
    }

    return this[key]!;
  }
}

class _ZFormFieldMetadata<T> {
  const _ZFormFieldMetadata._({
    required this.initialValue,
    required this.dirty,
    required this.touched,
  });

  const _ZFormFieldMetadata.init({
    required this.initialValue,
  }) : dirty = false,
       touched = false;

  final T initialValue;

  final bool dirty;

  final bool touched;

  _ZFormFieldMetadata<T> updateValue({
    required T val,
  }) {
    return _ZFormFieldMetadata._(
      initialValue: initialValue,
      dirty: val != initialValue,
      touched: touched,
    );
  }

  _ZFormFieldMetadata<T> setTouched() {
    return _ZFormFieldMetadata._(
      initialValue: initialValue,
      dirty: dirty,
      touched: true,
    );
  }
}

class ZFormFields {
  factory ZFormFields.init({
    Map<Enum, dynamic> defaultValues = const {},
  }) {
    final rawValues = <String, dynamic>{};
    final formFieldsMetadata = <String, _ZFormFieldMetadata<dynamic>>{};

    for (final MapEntry(key: field, :value) in defaultValues.entries) {
      rawValues[field.name] = value;
      formFieldsMetadata[field.name] = _ZFormFieldMetadata.init(
        initialValue: value,
      );
    }

    return ZFormFields._(
      formFieldsMetadata: formFieldsMetadata,
      rawValues: rawValues,
    );
  }

  const ZFormFields._({
    required Map<String, dynamic> rawValues,
    required Map<String, _ZFormFieldMetadata<dynamic>> formFieldsMetadata,
  }) : _rawValues = rawValues,
       _formFieldsMetadata = formFieldsMetadata;

  final Map<String, dynamic> _rawValues;

  final Map<String, _ZFormFieldMetadata<dynamic>> _formFieldsMetadata;

  Map<String, dynamic> get rawValues => Map.unmodifiable(_rawValues);

  ZFormFields setRawValue(String fieldPath, dynamic val) {
    final currentFieldMetadata = _getFieldMetadata(fieldPath);

    return ZFormFields._(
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

  ZFormFields setTouched(String fieldPath) {
    final currentFieldMetadata = _getFieldMetadata(fieldPath);

    return ZFormFields._(
      rawValues: _rawValues,
      formFieldsMetadata: {
        ..._formFieldsMetadata,
        fieldPath: currentFieldMetadata.setTouched(),
      },
    );
  }

  dynamic getRawValue(String fieldPath) => _rawValues.getOrThrow(fieldPath);

  _ZFormFieldMetadata<dynamic> _getFieldMetadata(String fieldPath) => _formFieldsMetadata.getOrThrow(fieldPath);

  bool isTouched(String fieldPath) => _getFieldMetadata(fieldPath).touched;

  bool isDirty(String fieldPath) => _getFieldMetadata(fieldPath).dirty;

  dynamic getInitialValue(String fieldPath) => _getFieldMetadata(fieldPath).initialValue;
}
