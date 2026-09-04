import 'z_form_base_binder.dart';

/// Base class for form field binders that support debounced validation.
abstract class ZFormFieldBinder<T> extends ZFormBaseBinder<T> {
  /// Default constructor.
  const ZFormFieldBinder(
    super.fieldKey, {
    required this.initialValue,
    required super.propagateErrorForUntouched,
    required this.debounceInMs,
    super.key,
  });

  /// Optional interval in miliseconds to debounce the form validation
  final int? debounceInMs;

  /// Initial value
  final T? initialValue;
}

/// State associated with a [ZFormFieldBinder].
abstract class ZFormFieldBinderState<T, W extends ZFormFieldBinder<T>> extends ZFormBasedBinderState<T, W> {
  /// Helper property to initialize the widget only once
  bool _initialized = false;

  @override
  void dispose() {
    removeField();
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (!_initialized) {
      _initialized = true;
      initValue(widget.initialValue);
    }
  }

  /// Updates the field value and triggers debounced form validation.
  @override
  void setRawValue(T val) {
    super.setRawValue(val);
    rootController.validateForm(debounceInMs: widget.debounceInMs);
  }
}
