part of 'z_text_field.dart';

/// A text field that delegates its visual representation to a custom
/// [ZTextFieldBuilder].
///
/// Use [ZTextField.custom] to create a typed custom text field. The form
/// continues to manage the field value, focus, and validation state while the
/// builder controls how the input is rendered.
final class ZTextFieldCustom<T extends Enum> extends ZTextField<T> {
  /// Creates a custom text field bound to the typed [fieldKey].
  ///
  /// The [builder] is responsible for rendering the input widget and must
  /// call the provided `onChanged` callback whenever its value changes.
  factory ZTextFieldCustom(
    T fieldKey, {
    required ZTextFieldBuilder builder,
    required bool? propagateErrorForUntouched,
    required int? debounceInMs,
    required String? initialValue,
    Key? key,
  }) => ZTextFieldCustom.unsafe(
    fieldKey.name,
    builder: builder,
    propagateErrorForUntouched: propagateErrorForUntouched,
    debounceInMs: debounceInMs,
    initialValue: initialValue,
    key: key,
  );

  /// Creates a custom text field using an untyped string [fieldKey].
  ///
  /// This constructor is intended as an escape hatch for cases where a typed
  /// field key is not available. The caller is responsible for providing a
  /// valid field key.
  const ZTextFieldCustom.unsafe(
    super.fieldKey, {
    required this.builder,
    required super.propagateErrorForUntouched,
    required super.debounceInMs,
    required super.initialValue,
    super.key,
  }) : super._();

  /// Builds the custom input widget.
  ///
  /// The builder receives the current validation error and a callback for
  /// propagating value changes to the form. The managed [TextEditingController]
  /// and [FocusNode] are provided when needed by the custom input widget.
  final ZTextFieldBuilder builder;

  @override
  State<ZTextFieldCustom<T>> createState() => _ZTextFieldSimpleCustom();
}

class _ZTextFieldSimpleCustom<T extends Enum> extends ZFormTextFieldBinderState<T, ZTextFieldCustom<T>> {
  @override
  Widget builder(
    BuildContext context,
    RootFormController<Object> rootController,
    FormController formController,
    String? errorMessage,
  ) => widget.builder(
    context,
    errorMessage,
    setRawValue,
    textEditingController: textEditingController,
    focusNode: focusNode,
  );
}
