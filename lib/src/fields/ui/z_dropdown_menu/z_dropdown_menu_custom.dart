part of 'z_dropdown_menu.dart';

/// A dropdown menu that delegates its visual representation to a custom
/// [ZDropdownMenuBuilder].
///
/// Use [ZDropdownMenu.custom] to create a typed custom dropdown menu. The form
/// continues to manage the field value and validation state while the builder
/// controls how the dropdown is rendered.
final class ZDropdownMenuCustom<T extends Enum, S> extends ZDropdownMenu<T, S> {
  /// Creates a custom dropdown menu bound to the typed [fieldKey].
  ///
  /// The [builder] is responsible for rendering the dropdown menu and must
  /// use the provided callback to propagate selection changes to the form.
  ///
  /// The [dropdownMenuEntries] define the available options presented by the
  /// dropdown menu.
  factory ZDropdownMenuCustom(
    T fieldKey, {
    required ZDropdownMenuBuilder<S> builder,
    required List<DropdownMenuEntry<S>> dropdownMenuEntries,
    required S? initialSelection,
    Key? key,
  }) => ZDropdownMenuCustom.unsafe(
    fieldKey.name,
    builder: builder,
    dropdownMenuEntries: dropdownMenuEntries,
    initialSelection: initialSelection,
    key: key,
  );

  /// Creates a custom dropdown menu using an untyped string [fieldKey].
  ///
  /// This constructor is intended as an escape hatch for cases where a typed
  /// field key is not available. The caller is responsible for providing a
  /// valid field key.
  ZDropdownMenuCustom.unsafe(
    super.fieldKey, {
    required this.builder,
    required super.dropdownMenuEntries,
    required super.initialSelection,
    super.key,
  }) : super._();

  /// Builds the custom dropdown menu.
  ///
  /// The builder receives the current validation error and a callback for
  /// propagating selection changes to the form.
  final ZDropdownMenuBuilder<S> builder;

  @override
  State<ZDropdownMenu<T, S>> createState() => _ZDropdownMenuCustomState();
}

class _ZDropdownMenuCustomState<T extends Enum, S> extends ZFormDropdownBinderState<S, ZDropdownMenuCustom<T, S>> {
  @override
  Widget builder(
    BuildContext context,
    RootFormController<Object> rootController,
    FormController formController,
    String? errorMessage,
  ) => widget.builder(context, errorMessage, setRawValue);
}
