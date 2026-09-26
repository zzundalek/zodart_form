import 'package:flutter/material.dart';

import '../../../form/controllers/form_controller.dart';
import '../../../form/controllers/root_form_controller.dart';
import '../../binders/z_form_multiselect_binder.dart';

part 'z_multiselect_custom.dart';

typedef ZMultiselectBuilder<T> =
    Widget Function(
      BuildContext context,
      String? errorMessage,
      void Function(T) onAdded,
      void Function(T) onRemoved,
    );

sealed class ZMultiselect<T extends Enum, S> extends ZFormMultiselectBinder<S> {
  ZMultiselect._(
    super.fieldKey, {
    required super.entries,
    required super.initialSelection,
    required super.key,
  }) : super(errorPropagationType: .touched);
  // }) : super(propagateErrorForUntouched: false);

  factory ZMultiselect.custom(
    T fieldKey, {
    required ZMultiselectBuilder<S> builder,
    required Set<S> entries,
    Set<S>? initialSelection,
    Key? key,
  }) => ZMultiselectCustom(
    fieldKey,
    entries: entries,
    builder: builder,
    initialSelection: initialSelection,
    key: key,
  );

  factory ZMultiselect.customUnsafe(
    String fieldKey, {
    required ZMultiselectBuilder<S> builder,
    required Set<S> entries,
    Set<S>? initialSelection,
    Key? key,
  }) => ZMultiselectCustom.unsafe(
    fieldKey,
    entries: entries,
    builder: builder,
    initialSelection: initialSelection,
    key: key,
  );
}
