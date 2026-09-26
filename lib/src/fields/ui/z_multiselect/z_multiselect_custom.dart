part of 'z_multiselect.dart';

final class ZMultiselectCustom<T extends Enum, S> extends ZMultiselect<T, S> {
  factory ZMultiselectCustom(
    T fieldKey, {
    required ZMultiselectBuilder<S> builder,
    required Set<S> entries,
    required Set<S>? initialSelection,
    Key? key,
  }) => ZMultiselectCustom.unsafe(
    fieldKey.name,
    builder: builder,
    entries: entries,
    initialSelection: initialSelection,
    key: key,
  );

  ZMultiselectCustom.unsafe(
    super.fieldKey, {
    required this.builder,
    required super.entries,
    required Set<S>? initialSelection,
    super.key,
  }) : super._(initialSelection: initialSelection ?? {});

  final ZMultiselectBuilder<S> builder;

  @override
  State<ZMultiselect<T, S>> createState() => _ZMultiselectCustomState();
}

class _ZMultiselectCustomState<T extends Enum, S> extends ZFormMultiselectBinderState<S, ZMultiselectCustom<T, S>> {
  @override
  Widget builder(
    BuildContext context,
    RootFormController<Object> rootController,
    FormController formController,
    String? errorMessage,
  ) => widget.builder(context, errorMessage, add, remove);
}
