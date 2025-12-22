import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'typedefs.dart';
import 'z_text_field_builder.dart';

/// ZTextFormField Base class
abstract class ZTextFormField<T extends Object> extends StatelessWidget {
  /// Construct and returns simple [ZTextFormField]
  factory ZTextFormField({
    required Enum field,
    bool validateOnEveryChange,
    String? labelText,
    String? hintText,
    int? minLines,
    int maxLines,
    bool readOnly,
    bool obscureText,
    bool autocorrect,
    TextCapitalization textCapitalization,
    TextDirection? textDirection,
    List<TextInputFormatter>? inputFormatters,
    TextInputType? keyboardType,
    Key? key,
  }) = _ZTextFormFieldSimple<T>;

  /// Construct and returns custom [ZTextFormField]
  const factory ZTextFormField.custom({
    required ZTextFielWidgetdBuilder builder,
    required String fieldPath,
    bool validateOnEveryChange,
    Key? key,
  }) = _ZTextFormFieldCustom<T>;

  // ZTextFormField._({
  //   required super.fieldPath,
  //   required super.validateOnEveryChange,
  //   super.key,
  // }) : super();

  const ZTextFormField._({
    super.key,
  }) : super();
}

class _ZTextFormFieldSimple<T extends Object> extends ZTextFormField<T> {
  _ZTextFormFieldSimple({
    required Enum field,
    this.validateOnEveryChange = false,
    this.labelText,
    this.hintText,
    this.minLines,
    this.maxLines = 1,
    this.readOnly = false,
    this.obscureText = false,
    this.autocorrect = true,
    this.textCapitalization = TextCapitalization.none,
    this.textDirection,
    this.inputFormatters,
    this.keyboardType,
    super.key,
  }) : fieldPath = field.name,
       super._();

  final String fieldPath;
  final bool validateOnEveryChange;
  final String? labelText;
  final String? hintText;
  final int maxLines;
  final int? minLines;
  final TextDirection? textDirection;
  final TextCapitalization textCapitalization;
  final List<TextInputFormatter>? inputFormatters;
  final TextInputType? keyboardType;
  final bool readOnly;
  final bool obscureText;
  final bool autocorrect;

  @override
  Widget build(BuildContext context) {
    return ZTextFieldBuilder(
      fieldPath: fieldPath,
      validateOnEveryChange: validateOnEveryChange,
      builder: (context, issueMessage, config) => TextFormField(
        controller: config.controller,
        focusNode: config.focusNode,
        onChanged: config.onChanged,
        decoration: InputDecoration(
          labelText: labelText,
          hintText: hintText,
          errorText: issueMessage,
        ),
        maxLines: maxLines,
        minLines: minLines,
        textDirection: textDirection,
        textCapitalization: textCapitalization,
        inputFormatters: inputFormatters,
        keyboardType: keyboardType,
        readOnly: readOnly,
        obscureText: obscureText,
        autocorrect: autocorrect,
      ),
    );
  }
}

class _ZTextFormFieldCustom<T extends Object> extends ZTextFormField<T> {
  const _ZTextFormFieldCustom({
    required this.builder,
    required this.fieldPath,
    this.validateOnEveryChange = false,
    super.key,
  }) : super._();

  final String fieldPath;
  final bool validateOnEveryChange;
  final ZTextFielWidgetdBuilder builder;

  @override
  Widget build(BuildContext context) {
    return ZTextFieldBuilder(
      fieldPath: fieldPath,
      validateOnEveryChange: validateOnEveryChange,
      builder: builder,
    );
  }
}
