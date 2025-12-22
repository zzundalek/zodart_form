import 'package:flutter/material.dart';

import '../../zodart_form.dart';

/// A helper class that encapsulates the lifecycle management of a
/// [TextFormField], including its [TextEditingController] and [FocusNode].
///
/// This binder connects a text field to a [ZFormController] by:
/// - Initializing the text value from the form controller
/// - Marking the field as "touched" when focus is lost
/// - Properly disposing of internal resources
class TextFormFieldBinder<T extends Object> {
  /// Returns a new instance of [TextFormFieldBinder]
  TextFormFieldBinder({
    required this.zFormController,
    required this.fieldPath,
  }) {
    focusNode = FocusNode();

    textEditingController = TextEditingController(
      text: (zFormController.getRawValue(fieldPath) as String?) ?? '',
    );
    focusNode.addListener(onFocusChange);
  }

  /// Form controller - form data management
  final ZFormController<T> zFormController;

  /// The field path
  final String fieldPath;

  /// Text editing controller
  late final TextEditingController textEditingController;

  /// Focus node
  late final FocusNode focusNode;

  /// Sets touched of the field to `true` on focus out
  void onFocusChange() {
    if (!focusNode.hasFocus) {
      zFormController.setTouched(fieldPath);
    }
  }

  /// Safely disposes internal resources
  void dispose() {
    textEditingController.dispose();
    focusNode.dispose();
  }
}
