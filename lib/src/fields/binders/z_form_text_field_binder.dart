import 'package:flutter/material.dart';

import 'z_form_field_binder.dart';

/// Base class for form binders backed by a Flutter [TextField].
abstract class ZFormTextFieldBinder<T extends Enum> extends ZFormFieldBinder<String> {
  /// Creates a text field binder.
  const ZFormTextFieldBinder(
    super.fieldKey, {
    required super.propagateErrorForUntouched,
    required super.debounceInMs,
    super.initialValue,
    super.key,
  });

  /// The default debounce delay in milliseconds used for text field validation.
  static const defaultDebounceDelay = 300;
}

/// State associated with a [ZFormTextFieldBinder].
abstract class ZFormTextFieldBinderState<T extends Enum, W extends ZFormTextFieldBinder<T>>
    extends ZFormFieldBinderState<String, W> {
  /// Text editing controller used to set initial value etc.
  late final TextEditingController textEditingController;

  /// Focus node used to add logic on blur etc.
  late final FocusNode focusNode;

  /// Helper property to initialize the widget only once
  bool _initialized = false;

  /// Marks the field as touched and immediately validates the form when focus is lost.
  void onBlur() {
    if (!focusNode.hasFocus) {
      setTouched();
      rootController.validateForm();
    }
  }

  @override
  void dispose() {
    textEditingController.dispose();
    focusNode.dispose();
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (!_initialized) {
      _initialized = true;
      textEditingController = TextEditingController(text: widget.initialValue);
      focusNode = FocusNode()..addListener(onBlur);
    }
  }
}
