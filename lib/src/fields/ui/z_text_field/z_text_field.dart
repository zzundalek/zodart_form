import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../form/controllers/form_controller.dart';
import '../../../form/controllers/root_form_controller.dart';
import '../../../form/models/error_propagation_type.dart';
import '../../binders/z_form_text_field_binder.dart';

part 'z_text_field_simple.dart';
part 'z_text_field_custom.dart';

/// Builds the widget used to render a custom [ZTextField].
///
/// The [errorMessage] is the validation error currently exposed by the form
/// lifecycle. The [onChanged] callback must be called whenever the custom
/// input's value changes.
///
/// The optional [textEditingController] and [focusNode] are managed by
/// [ZTextField] and can be attached to the custom input widget when supported.
typedef ZTextFieldBuilder =
    Widget Function(
      BuildContext context,
      String? errorMessage,
      void Function(String) onChanged, {
      TextEditingController? textEditingController,
      FocusNode? focusNode,
    });

/// Base class for typed text fields bound to a ZodArt form field.
///
/// A [ZTextField] connects a typed enum field key to the form controller and
/// manages value propagation, focus, and validation state.
///
/// Use [ZTextField.new] for a standard Flutter [TextField], or
/// [ZTextField.custom] when a custom input widget or rendering is required.
///
/// The [T] type represents the generated enum containing the schema's field
/// keys.
sealed class ZTextField<T extends Enum> extends ZFormTextFieldBinder<T> {
  /// Creates a standard text field bound to the typed [fieldKey].
  ///
  /// This is the recommended constructor for common text input use cases.
  /// It exposes the configuration options provided by Flutter's [TextField]
  /// while keeping value, focus, and validation state managed by the form.
  ///
  /// **Important:** `decoration.errorText` is managed internally and cannot be
  /// provided through this constructor.
  ///
  /// For rare cases requiring more granular control, use the
  /// [ZTextField.custom] constructor instead.
  factory ZTextField(
    // Binder properties
    T fieldKey, {
    String? initialValue,
    int? debounceInMs,
    ErrorPropagationType? errorPropagationType,
    // TextField properties
    InputDecoration? decoration,
    TextInputType? keyboardType,
    TextInputAction? textInputAction,
    TextCapitalization? textCapitalization,
    TextStyle? style,
    StrutStyle? strutStyle,
    TextAlign? textAlign,
    TextAlignVertical? textAlignVertical,
    TextDirection? textDirection,
    bool? readOnly,
    bool? showCursor,
    bool? autofocus,
    bool? obscureText,
    bool? autocorrect,
    SmartDashesType? smartDashesType,
    SmartQuotesType? smartQuotesType,
    bool? enableSuggestions,
    int? maxLines,
    int? minLines,
    bool? expands,
    int? maxLength,
    MaxLengthEnforcement? maxLengthEnforcement,
    VoidCallback? onEditingComplete,
    ValueChanged<String>? onSubmitted,
    List<TextInputFormatter>? inputFormatters,
    bool? enabled,
    Brightness? keyboardAppearance,
    EdgeInsets? scrollPadding,
    Iterable<String>? autofillHints,
    bool? stylusHandwritingEnabled,
    bool? enableIMEPersonalizedLearning,
    bool? enableInlinePrediction,
    SpellCheckConfiguration? spellCheckConfiguration,
    TextMagnifierConfiguration? magnifierConfiguration,
    List<Locale>? hintLocales,
    // Other properties
    Key? key,
  }) => ZTextFieldSimple(
    // Binder properties
    fieldKey,
    initialValue: initialValue,
    errorPropagationType: errorPropagationType,
    debounceInMs: debounceInMs,
    // TextField properties
    decoration: decoration,
    keyboardType: keyboardType,
    textInputAction: textInputAction,
    textCapitalization: textCapitalization,
    style: style,
    strutStyle: strutStyle,
    textAlign: textAlign,
    textAlignVertical: textAlignVertical,
    textDirection: textDirection,
    readOnly: readOnly,
    showCursor: showCursor,
    autofocus: autofocus,
    obscureText: obscureText,
    autocorrect: autocorrect,
    smartDashesType: smartDashesType,
    smartQuotesType: smartQuotesType,
    enableSuggestions: enableSuggestions,
    maxLines: maxLines,
    minLines: minLines,
    expands: expands,
    maxLength: maxLength,
    maxLengthEnforcement: maxLengthEnforcement,
    onEditingComplete: onEditingComplete,
    onSubmitted: onSubmitted,
    inputFormatters: inputFormatters,
    enabled: enabled,
    keyboardAppearance: keyboardAppearance,
    scrollPadding: scrollPadding,
    autofillHints: autofillHints,
    stylusHandwritingEnabled: stylusHandwritingEnabled,
    enableIMEPersonalizedLearning: enableIMEPersonalizedLearning,
    enableInlinePrediction: enableInlinePrediction,
    spellCheckConfiguration: spellCheckConfiguration,
    magnifierConfiguration: magnifierConfiguration,
    hintLocales: hintLocales,
    // Other properties
    key: key,
  );

  const ZTextField._(
    super.fieldKey, {
    required super.initialValue,
    required ErrorPropagationType? errorPropagationType,
    required int? debounceInMs,
    super.key,
  }) : super(
         errorPropagationType: errorPropagationType ?? .touched,
         debounceInMs: debounceInMs ?? defaultDebounceDelay,
       );

  /// Creates a text field with a custom widget builder bound to the typed
  /// [fieldKey].
  ///
  /// Use this constructor when [ZTextField.new] does not provide enough
  /// control over the input widget or its appearance.
  ///
  /// The [builder] receives the current validation `errorMessage` and an
  /// `onChanged` callback that must be called when the input value changes.
  /// A managed [TextEditingController] and [FocusNode] are also provided when
  /// supported by the custom input widget.
  factory ZTextField.custom(
    T fieldKey, {
    required ZTextFieldBuilder builder,
    String? initialValue,
    int? debounceInMs,
    ErrorPropagationType? errorPropagationType,
    Key? key,
  }) => ZTextFieldCustom(
    fieldKey,
    builder: builder,
    initialValue: initialValue,
    errorPropagationType: errorPropagationType,
    debounceInMs: debounceInMs,
    key: key,
  );

  /// Creates a custom text field using an untyped string [fieldKey].
  ///
  /// This is the escape hatch for cases where a typed enum field key is not
  /// available. Unlike [ZTextField.custom], the field key is not checked by the
  /// Dart type system, so callers are responsible for providing a valid field
  /// key.
  factory ZTextField.customUnsafe(
    String fieldKey, {
    required ZTextFieldBuilder builder,
    String? initialValue,
    int? debounceInMs,
    ErrorPropagationType? errorPropagationType,
    Key? key,
  }) => ZTextFieldCustom.unsafe(
    fieldKey,
    builder: builder,
    initialValue: initialValue,
    errorPropagationType: errorPropagationType,
    debounceInMs: debounceInMs,
    key: key,
  );

  /// Default debounce delay used when custom value is not provided
  static const defaultDebounceDelay = 300;
}
