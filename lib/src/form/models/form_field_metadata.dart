class FormFieldMetadata<T> {
  const FormFieldMetadata._({
    required this.initialValue,
    required this.dirty,
    required this.touched,
  });

  const FormFieldMetadata.init({
    required this.initialValue,
  }) : dirty = false,
       touched = false;

  final T initialValue;

  final bool dirty;

  final bool touched;

  FormFieldMetadata<T> updateValue({
    required T val,
  }) {
    return FormFieldMetadata._(
      initialValue: initialValue,
      dirty: val != initialValue,
      touched: touched,
    );
  }

  FormFieldMetadata<T> setTouched() {
    return FormFieldMetadata._(
      initialValue: initialValue,
      dirty: dirty,
      touched: true,
    );
  }
}
