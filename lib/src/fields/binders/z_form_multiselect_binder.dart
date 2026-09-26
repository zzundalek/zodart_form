import 'z_form_field_binder.dart';

abstract class ZFormMultiselectBinder<T> extends ZFormFieldBinder<List<T>> {
  ZFormMultiselectBinder(
    super.fieldKey, {
    required this.entries,
    required Set<T>? initialSelection,
    required super.errorPropagationType,
    super.key,
  }) : super(
         debounceInMs: null,
         initialValue: initialSelection?.toList(),
       );

  /// Available entries.
  final Set<T> entries;
}

abstract class ZFormMultiselectBinderState<T, W extends ZFormMultiselectBinder<T>>
    extends ZFormFieldBinderState<List<T>?, W> {
  @override
  void didUpdateWidget(covariant W oldWidget) {
    super.didUpdateWidget(oldWidget);
    _assertValidSelectedValue();
  }

  @override
  void initState() {
    super.initState();
    _assertValidSelectedValue();
  }

  @override
  void setRawValue(List<T>? val) {
    // Set touched to true on a value select
    setTouched();
    super.setRawValue(val);
  }

  void _assertValidSelectedValue() {
    final availableEntries = widget.entries;
    final selectedValue = currentValue;
    assert(
      selectedValue == null || availableEntries.containsAll(selectedValue),
      'Selected values $selectedValue must be present in entries.',
    );
  }

  void add(T val) {
    final currentValue = getRawValue() ?? [];
    setRawValue([...currentValue, val]);
  }

  void remove(T val) {
    final currentValue = getRawValue() ?? [];
    setRawValue(currentValue.where((item) => item != val).toList());
  }
}
