import 'z_form_base_binder.dart';

/// Base class for form field binders that support debounced validation.
abstract class ZFormFieldBinder<T> extends ZFormBaseBinder<T> {
  /// Default constructor.
  const ZFormFieldBinder(
    super.fieldKey, {
    required this.initialValue,
    required super.errorPropagationType,
    required this.debounceInMs,
    super.key,
  });

  /// Optional interval in miliseconds to debounce the form validation
  final int? debounceInMs;

  /// Initial value - used only once to initiate the state
  final T? initialValue;
}

/// State associated with a [ZFormFieldBinder].
abstract class ZFormFieldBinderState<T, W extends ZFormFieldBinder<T>> extends ZFormBasedBinderState<T, W> {
  /// Inital value initialized on widget creation and never updated
  T? initialValue;

  /// Current value
  T? currentValue;

  /// Returns `true` if the value has been changed from its [initialValue], otherwise returns `false`
  bool get isValueChanged => initialValue != currentValue;

  @override
  void initState() {
    super.initState();
    initialValue = widget.initialValue;
    currentValue = widget.initialValue;
  }

  @override
  void dispose() {
    removeField();
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final initValueFunction = switch (isValueChanged) {
      true => initDirtyValue,
      false => initValue,
    };

    initValueFunction(currentValue);
  }

  /// Updates the field value and triggers debounced form validation.
  @override
  void setRawValue(T val) {
    currentValue = val;
    super.setRawValue(val);
    rootController.validateForm(debounceInMs: widget.debounceInMs);
  }
}
