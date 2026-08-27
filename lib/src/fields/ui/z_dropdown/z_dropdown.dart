import 'package:flutter/material.dart';

import '../../../form/controllers/form_controller.dart';
import '../../../form/controllers/root_form_controller.dart';
import '../../binders/z_form_dropdown_binder.dart';

class ZDropdown<T extends Enum, S, V> extends ZFormDropdownBinder<S, V> {
  const ZDropdown(
    super.fieldKey, {
    required super.values,
    required super.getId,
    required super.getLabel,
    this.label,
    this.width,
    this.enableSearch = true,
    this.enableFilter = true,
    super.key,
  });

  ZDropdown.typed(
    T fieldKey, {
    required super.values,
    required super.getId,
    required super.getLabel,
    this.label,
    this.width,
    this.enableSearch = true,
    this.enableFilter = true,
    super.key,
  }) : super(fieldKey.name);

  final Widget? label;
  final double? width;
  final bool enableFilter;
  final bool enableSearch;

  DropdownMenuEntry<S> _getDropdownEntry(V value) {
    return DropdownMenuEntry(value: getId(value), label: getLabel(value));
  }

  @override
  State<ZDropdown<T, S, V>> createState() => _ZFormListState();
}

class _ZFormListState<T extends Enum, S, V> extends ZFormDropdownBinderState<S, V, ZDropdown<T, S, V>> {
  @override
  S? selectedValue;

  @override
  void didUpdateWidget(covariant ZDropdown<T, S, V> oldWidget) {
    super.didUpdateWidget(oldWidget);
    selectedValue = controller.getRawValue(widget.fieldKey) as S?;
  }

  @override
  Widget builder(
    BuildContext context,
    RootFormController<Object> rootController,
    FormController formController,
    String? errorMessage,
  ) {
    return DropdownMenu(
      enableFilter: widget.enableFilter,
      enableSearch: widget.enableSearch,
      width: widget.width,
      label: widget.label,
      dropdownMenuEntries: widget.values.map(widget._getDropdownEntry).toList(),
      onSelected: setRawValue,
    );
  }
}
