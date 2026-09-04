/// Stores metadata describing the state of a form field.
class FormFieldMetadata<T> {
  /// Creates metadata with the given [initialValue], [dirty], and [touched] states.
  const FormFieldMetadata._({
    required this.initialValue,
    required this.dirty,
    required this.touched,
  });

  /// Creates metadata for a newly initialized form field.
  ///
  /// The field starts as not dirty and not touched.
  const FormFieldMetadata.init(this.initialValue) : dirty = false, touched = false;

  /// The initial value of the form field.
  final T initialValue;

  /// Whether the current value differs from the initial value.
  final bool dirty;

  /// Whether the form field has been interacted with.
  final bool touched;

  /// Returns metadata with the dirty state updated based on [val].
  FormFieldMetadata<T> update(T val) {
    return FormFieldMetadata._(
      initialValue: initialValue,
      dirty: val != initialValue,
      touched: touched,
    );
  }

  /// Marks the form field as touched.
  FormFieldMetadata<T> setTouched() {
    return FormFieldMetadata._(
      initialValue: initialValue,
      dirty: dirty,
      touched: true,
    );
  }
}
