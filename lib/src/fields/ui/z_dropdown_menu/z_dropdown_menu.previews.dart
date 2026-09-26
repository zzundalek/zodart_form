import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';
import 'package:zodart/zodart.dart';

import '../../../../widget_previews/preview_config.dart';
import '../../../../zodart_form.dart';

@Preview(
  group: 'ZField UI',
  name: 'ZDropdownMenu',
  wrapper: dropdownWrapper,
)
Widget dropdown() => ZDropdownMenu(
  _FormFields.status,
  dropdownMenuEntries: _dropdownMenuEntries,
  label: const Text('Status'),
);

// ------------------------------------------
// ------------------------------------------
// ------------------------------------------
// ------------------------------------------

enum _FormFields { status }

enum _DropDownValues {
  active('Active', 'active'),
  archived('Archived', 'archived'),
  done('Done', 'done'),
  invalid('Invalid', 'invalid');

  const _DropDownValues(this.label, this.val);

  final String val;
  final String label;
}

final _dropdownMenuEntries = _DropDownValues.values
    .map((entry) => DropdownMenuEntry(value: entry.val, label: entry.label))
    .toList();

Widget dropdownWrapper(Widget child) {
  final schema = ZObject.withMapper({
    'status': ZString().refine((val) => val != _DropDownValues.invalid.val, message: 'INVALID'),
  }, fromJson: (val) => (status: val['status']));

  return getWrapperForField(child, schema);
}
