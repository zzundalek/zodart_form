import 'z_form_base_binder.dart';

abstract class ZFormFieldBinder<T> extends ZFormBaseBinder<T> {
  const ZFormFieldBinder(
    super.fieldKey, {
    required super.propagateErrorOnDirty,
    required this.debounceInMs,
    super.key,
  });
  final int debounceInMs;
}

abstract class ZFormFieldBinderState<T, W extends ZFormFieldBinder<T>> extends ZFormBasedBinderState<T, W> {
  @override
  void setRawValue(T val) {
    super.setRawValue(val);
    rootController.validateForm(debounceInMs: widget.debounceInMs);
  }
}
