// Mostly forwarding Flutter TextField parameters
// ignore_for_file: public_member_api_docs

part of 'z_text_field.dart';

/// Standard text field bound to the typed [fieldKey].
///
/// This is the recommended way for common text input use cases.
/// It exposes the configuration options provided by Flutter's [TextField]
/// while keeping value, focus, and validation state managed by the form.
///
/// **Important:** `decoration.errorText` is managed internally and cannot be
/// provided through the constructor.
///
/// For rare cases requiring more granular control, use the
/// [ZTextFieldCustom] class instead.
final class ZTextFieldSimple<T extends Enum> extends ZTextField<T> {
  ZTextFieldSimple(
    T fieldKey, {
    required super.propagateErrorForUntouched,
    required int? debounceInMs,
    // TextField properties
    required InputDecoration? decoration,
    required this.keyboardType,
    required this.textInputAction,
    required TextCapitalization? textCapitalization,
    required this.style,
    required this.strutStyle,
    required TextAlign? textAlign,
    required this.textAlignVertical,
    required this.textDirection,
    required bool? readOnly,
    required this.showCursor,
    required bool? autofocus,
    required bool? obscureText,
    required this.autocorrect,
    required this.smartDashesType,
    required this.smartQuotesType,
    required bool? enableSuggestions,
    required int? maxLines,
    required this.minLines,
    required bool? expands,
    required this.maxLength,
    required this.maxLengthEnforcement,
    required this.onEditingComplete,
    required this.onSubmitted,
    required this.inputFormatters,
    required this.enabled,
    required this.keyboardAppearance,
    required EdgeInsets? scrollPadding,
    required Iterable<String>? autofillHints,
    required bool? stylusHandwritingEnabled,
    required bool? enableIMEPersonalizedLearning,
    required this.enableInlinePrediction,
    required this.spellCheckConfiguration,
    required this.magnifierConfiguration,
    required this.hintLocales,
    // super properties
    super.initialValue,
    super.key,
  }) : assert(
         decoration?.errorText == null,
         'Declaring decoration.errorText is not supported. If needed, use custom field instead.',
       ),
       decoration = decoration,
       textCapitalization = textCapitalization ?? TextCapitalization.none,
       textAlign = textAlign ?? TextAlign.start,
       readOnly = readOnly ?? false,
       autofocus = autofocus ?? false,
       obscureText = obscureText ?? false,
       enableSuggestions = enableSuggestions ?? true,
       expands = expands ?? false,
       maxLines = maxLines ?? 1,
       scrollPadding = scrollPadding ?? const EdgeInsets.all(20),
       autofillHints = autofillHints ?? const <String>[],
       stylusHandwritingEnabled = stylusHandwritingEnabled ?? EditableText.defaultStylusHandwritingEnabled,
       enableIMEPersonalizedLearning = enableIMEPersonalizedLearning ?? true,
       super._(
         fieldKey.name,
         debounceInMs: debounceInMs,
       );

  final InputDecoration? decoration;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final TextCapitalization textCapitalization;
  final TextStyle? style;
  final StrutStyle? strutStyle;
  final TextAlign textAlign;
  final TextAlignVertical? textAlignVertical;
  final TextDirection? textDirection;
  final bool readOnly;
  final bool? showCursor;
  final bool autofocus;
  final bool obscureText;
  final bool? autocorrect;
  final SmartDashesType? smartDashesType;
  final SmartQuotesType? smartQuotesType;
  final bool enableSuggestions;
  final int maxLines;
  final int? minLines;
  final bool expands;
  final int? maxLength;
  final MaxLengthEnforcement? maxLengthEnforcement;
  final VoidCallback? onEditingComplete;
  final ValueChanged<String>? onSubmitted;
  final List<TextInputFormatter>? inputFormatters;
  final bool? enabled;
  final Brightness? keyboardAppearance;
  final EdgeInsets scrollPadding;
  final Iterable<String> autofillHints;
  final bool stylusHandwritingEnabled;
  final bool enableIMEPersonalizedLearning;
  final bool? enableInlinePrediction;
  final SpellCheckConfiguration? spellCheckConfiguration;
  final TextMagnifierConfiguration? magnifierConfiguration;
  final List<Locale>? hintLocales;

  @override
  State<ZTextFieldSimple<T>> createState() => _ZTextFieldSimpleState();
}

class _ZTextFieldSimpleState<T extends Enum> extends ZFormTextFieldBinderState<T, ZTextFieldSimple<T>> {
  /// Input decoration updated with `errorMessage`
  InputDecoration get inputDecoration {
    return (widget.decoration ?? const InputDecoration()).copyWith(errorText: errorMessage);
  }

  @override
  Widget builder(
    BuildContext context,
    RootFormController<Object> rootController,
    FormController formController,
    String? errorMessage,
  ) => TextField(
    // Binder values
    onChanged: setRawValue,
    controller: textEditingController,
    focusNode: focusNode,
    decoration: inputDecoration,
    // Wrapper fields only
    keyboardType: widget.keyboardType,
    textInputAction: widget.textInputAction,
    textCapitalization: widget.textCapitalization,
    style: widget.style,
    strutStyle: widget.strutStyle,
    textAlign: widget.textAlign,
    textAlignVertical: widget.textAlignVertical,
    textDirection: widget.textDirection,
    readOnly: widget.readOnly,
    showCursor: widget.showCursor,
    autofocus: widget.autofocus,
    obscureText: widget.obscureText,
    autocorrect: widget.autocorrect,
    smartDashesType: widget.smartDashesType,
    smartQuotesType: widget.smartQuotesType,
    enableSuggestions: widget.enableSuggestions,
    maxLines: widget.maxLines,
    minLines: widget.minLines,
    expands: widget.expands,
    maxLength: widget.maxLength,
    maxLengthEnforcement: widget.maxLengthEnforcement,
    onEditingComplete: widget.onEditingComplete,
    onSubmitted: widget.onSubmitted,
    inputFormatters: widget.inputFormatters,
    enabled: widget.enabled,
    keyboardAppearance: widget.keyboardAppearance,
    scrollPadding: widget.scrollPadding,
    autofillHints: widget.autofillHints,
    stylusHandwritingEnabled: widget.stylusHandwritingEnabled,
    enableIMEPersonalizedLearning: widget.enableIMEPersonalizedLearning,
    enableInlinePrediction: widget.enableInlinePrediction,
    spellCheckConfiguration: widget.spellCheckConfiguration,
    magnifierConfiguration: widget.magnifierConfiguration,
    hintLocales: widget.hintLocales,
  );
}
