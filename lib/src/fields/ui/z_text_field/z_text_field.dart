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

// TODO(zzu): write the description this is the base class
sealed class ZTextField<T extends Enum> extends ZFormFieldBinder<String> {
  const ZTextField(
    super.fieldKey, {
    super.key,
    super.propagateErrorOnDirty = false,
    super.debounceInMs = defaultDebounceDelay,
  });

  factory ZTextField.simple(
    String fieldKey, {
    Widget? label,
    String? labelText,
    int? maxLines,
    String? hintText,
    int debounceInMs = defaultDebounceDelay,
    bool propagateErrorOnDirty = false,
    Key? key,
  }) => ZTextFieldSimple(
    fieldKey,
    label: label,
    labelText: labelText,
    maxLines: maxLines,
    hintText: hintText,
    propagateErrorOnDirty: propagateErrorOnDirty,
    debounceInMs: debounceInMs,
    key: key,
  );

  factory ZTextField.simpleTyped(
    T fieldKey, {
    Widget? label,
    String? labelText,
    int? maxLines,
    String? hintText,
    int debounceInMs = defaultDebounceDelay,
    bool propagateErrorOnDirty = false,
    Key? key,
  }) => ZTextFieldSimple(
    fieldKey.name,
    label: label,
    labelText: labelText,
    maxLines: maxLines,
    hintText: hintText,
    propagateErrorOnDirty: propagateErrorOnDirty,
    debounceInMs: debounceInMs,
    key: key,
  );

  factory ZTextField.custom(
    String fieldKey, {
    required ZTextFieldBuilder builder,
    int debounceInMs = defaultDebounceDelay,
    bool propagateErrorOnDirty = false,
    Key? key,
  }) => ZTextFieldCustom(
    fieldKey,
    builder: builder,
    propagateErrorOnDirty: propagateErrorOnDirty,
    debounceInMs: debounceInMs,
    key: key,
  );

  factory ZTextField.customTyped(
    T fieldKey, {
    required ZTextFieldBuilder builder,
    int debounceInMs = defaultDebounceDelay,
    bool propagateErrorOnDirty = false,
    Key? key,
  }) => ZTextFieldCustom(
    fieldKey.name,
    builder: builder,
    propagateErrorOnDirty: propagateErrorOnDirty,
    debounceInMs: debounceInMs,
    key: key,
  );

  static const defaultDebounceDelay = 300;
}

class ZTextFieldSimple<T extends Enum> extends ZTextField<T> {
  const ZTextFieldSimple(
    super.fieldKey, {
    this.label,
    this.labelText,
    this.maxLines,
    this.hintText,

    super.propagateErrorOnDirty,
    super.debounceInMs,
    super.key,
  });

  final String? labelText;
  final Widget? label;
  final int? maxLines;
  final String? hintText;

  @override
  State<ZTextField<T>> createState() => _ZTextFieldState();
}

class ZTextFieldCustom<T extends Enum> extends ZTextField<T> {
  const ZTextFieldCustom(
    super.fieldKey, {
    required this.builder,
    super.propagateErrorOnDirty,
    super.debounceInMs,
    super.key,
  });

  final ZTextFieldBuilder builder;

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
    return switch (widget) {
      ZTextFieldSimple<T>(
        :final label,
        :final labelText,
        :final hintText,
        :final maxLines,
      ) =>
        TextFormField(
          onChanged: setRawValue,
          controller: _textEditingController,
          focusNode: _focusNode,
          maxLines: maxLines,
          decoration: InputDecoration(
            errorText: errorMessage,
            label: label,
            labelText: label == null ? labelText : null,
            hintText: hintText,
          ),
        ),
      ZTextFieldCustom<T>(:final builder) => builder(
        context,
        errorMessage,
        setRawValue,
        textEditingController: _textEditingController,
        focusNode: _focusNode,
      ),
    };
  }
}

//---
//---
//---
//---
//---
//---
//---
//---
//---

// class ZTextField<T extends Enum> extends ZFormFieldBinder<String> {
//   const ZTextField(
//     super.fieldKey, {
//     super.key,
//     super.propagateErrorOnDirty = false,
//     super.debounceInMs = defaultDebounceDelay,
//   }) : builder = _simpleBuilder;

//   const ZTextField.custom(
//     super.fieldKey, {
//     required this.builder,
//     super.key,
//     super.propagateErrorOnDirty = false,
//     super.debounceInMs = defaultDebounceDelay,
//   });

//   factory ZTextField.typed(
//     T fieldKey, {
//     bool propagateErrorOnDirty = false,
//     int debounceInMs = defaultDebounceDelay,
//     Key? key,
//   }) {
//     return ZTextField(
//       fieldKey.name,
//       propagateErrorOnDirty: propagateErrorOnDirty,
//       debounceInMs: debounceInMs,
//       key: key,
//     );
//   }

//   factory ZTextField.customTyped(
//     T fieldKey, {
//     required ZTextFieldBuilder builder,
//     bool propagateErrorOnDirty = false,
//     int debounceInMs = defaultDebounceDelay,
//     Key? key,
//   }) {
//     return ZTextField.custom(
//       fieldKey.name,
//       builder: builder,
//       propagateErrorOnDirty: propagateErrorOnDirty,
//       debounceInMs: debounceInMs,
//       key: key,
//     );
//   }

//   static TextFormField _simpleBuilder(
//     BuildContext context,
//     String? errorMessage,
//     void Function(String) setRawValue, {
//     TextEditingController? textEditingController,
//     FocusNode? focusNode,
//   }) {
//     return TextFormField(
//       onChanged: setRawValue,
//       controller: textEditingController,
//       focusNode: focusNode,
//       decoration: InputDecoration(
//         errorText: errorMessage,
//       ),
//     );
//   }

//   final ZTextFieldBuilder builder;

//   static const defaultDebounceDelay = 300;

//   @override
//   State<ZTextField<T>> createState() => _ZTextFieldState();
// }

// class _ZTextFieldState<T extends Enum, W extends ZTextField<T>> extends ZFormFieldBinderState<String, W> {
//   late final TextEditingController _textEditingController;
//   late final FocusNode _focusNode;
//   bool _initialized = false;

//   void onBlur() {
//     if (!_focusNode.hasFocus) {
//       controller.setTouched(widget.fieldKey);
//       rootController.validateForm();
//     }
//   }

//   @override
//   void dispose() {
//     _textEditingController.dispose();
//     _focusNode.dispose();
//     super.dispose();
//   }

//   @override
//   void didChangeDependencies() {
//     super.didChangeDependencies();

//     if (!_initialized) {
//       _initialized = true;
//       _textEditingController = TextEditingController(text: controller.getRawValue(widget.fieldKey) as String);
//       _focusNode = FocusNode()..addListener(onBlur);
//     }
//   }

//   @override
//   Widget builder(
//     BuildContext context,
//     RootFormController<Object> rootController,
//     FormController formController,
//     String? errorMessage,
//   ) {
//     return widget.builder(
//       context,
//       errorMessage,
//       setRawValue,
//       textEditingController: _textEditingController,
//       focusNode: _focusNode,
//     );
//   }
// }
