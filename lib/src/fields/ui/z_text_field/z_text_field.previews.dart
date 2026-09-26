import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';
import 'package:zodart/zodart.dart';

import '../../../../widget_previews/preview_config.dart';
import '../../../../zodart_form.dart';

@Preview(
  group: 'ZField UI',
  name: 'ZTextField',
  wrapper: textFieldWrapper,
)
Widget textField() => ZTextField(
  _FormFields.name,
);

// ------------------------------------------
// ------------------------------------------
// ------------------------------------------
// ------------------------------------------

enum _FormFields { name }

Widget textFieldWrapper(Widget child) {
  final schema = ZObject.withMapper({
    'name': ZString().max(10),
  }, fromJson: (val) => (name: val['name']));

  return getWrapperForField(child, schema);
}
