import 'package:flutter/material.dart';

import '../../../form/controllers/form_controller.dart';
import '../../../form/controllers/root_form_controller.dart';
import '../../binders/z_form_field_binder.dart';

typedef ZTextFieldBuilder =
    TextFormField Function(
      BuildContext context,
      String? errorMessage,
      void Function(String) onChanged, {
      TextEditingController? textEditingController,
      FocusNode? focusNode,
    });

class ZTextField<T extends Enum> extends ZFormFieldBinder<String> {
  const ZTextField(
    super.fieldKey, {
    super.key,
    super.propagateErrorOnDirty = false,
    super.debounceInMs = defaultDebounceDelay,
  }) : builder = _simpleBuilder;

  const ZTextField.custom(
    super.fieldKey, {
    required this.builder,
    super.key,
    super.propagateErrorOnDirty = false,
    super.debounceInMs = defaultDebounceDelay,
  });

  factory ZTextField.typed(
    T fieldKey, {
    bool propagateErrorOnDirty = false,
    int debounceInMs = defaultDebounceDelay,
    Key? key,
  }) {
    return ZTextField(
      fieldKey.name,
      propagateErrorOnDirty: propagateErrorOnDirty,
      debounceInMs: debounceInMs,
      key: key,
    );
  }

  factory ZTextField.customTyped(
    T fieldKey, {
    required ZTextFieldBuilder builder,
    bool propagateErrorOnDirty = false,
    int debounceInMs = defaultDebounceDelay,
    Key? key,
  }) {
    return ZTextField.custom(
      fieldKey.name,
      builder: builder,
      propagateErrorOnDirty: propagateErrorOnDirty,
      debounceInMs: debounceInMs,
      key: key,
    );
  }

  static TextFormField _simpleBuilder(
    BuildContext context,
    String? errorMessage,
    void Function(String) setRawValue, {
    TextEditingController? textEditingController,
    FocusNode? focusNode,
  }) {
    return TextFormField(
      onChanged: setRawValue,
      controller: textEditingController,
      focusNode: focusNode,
      decoration: InputDecoration(
        errorText: errorMessage,
      ),
    );
  }

  final ZTextFieldBuilder builder;

  static const defaultDebounceDelay = 300;

  @override
  State<ZTextField<T>> createState() => _ZTextFieldState();
}

class _ZTextFieldState<T extends Enum, W extends ZTextField<T>> extends ZFormFieldBinderState<String, W> {
  late final TextEditingController _textEditingController;
  late final FocusNode _focusNode;
  bool _initialized = false;

  void onBlur() {
    if (!_focusNode.hasFocus) {
      controller.setTouched(widget.fieldKey);
      rootController.validateForm();
    }
  }

  @override
  void dispose() {
    _textEditingController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (!_initialized) {
      _initialized = true;
      _textEditingController = TextEditingController(text: controller.getRawValue(widget.fieldKey) as String);
      _focusNode = FocusNode()..addListener(onBlur);
    }
  }

  @override
  Widget builder(
    BuildContext context,
    RootFormController<Object> rootController,
    FormController formController,
    String? errorMessage,
  ) {
    return widget.builder(
      context,
      errorMessage,
      setRawValue,
      textEditingController: _textEditingController,
      focusNode: _focusNode,
    );
  }
}
