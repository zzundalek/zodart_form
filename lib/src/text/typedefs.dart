import 'package:flutter/material.dart';

import '../../zodart_form.dart';

/// [ZTextFormField] builder type
typedef ZTextFielWidgetdBuilder =
    Widget Function(BuildContext context, String? issueMessage, ZTextFormFieldConfig config);

/// TextFormField config type
///
/// Contains the:
/// - text editing controller
/// - focus node
/// - on changed callback
typedef ZTextFormFieldConfig = ({
  TextEditingController controller,
  FocusNode focusNode,
  void Function(String? val) onChanged,
});
