import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';
import 'package:zodart/zodart.dart';

import '../../../../widget_previews/preview_config.dart';
import '../../../../zodart_form.dart';

@Preview(
  group: 'ZField UI',
  name: 'ZChipsSelector',
  wrapper: zChipsSelectorWrapper,
)
Widget chipsSelector() => ZChipsSelector(
  _FormFields.tags,
  chipEntries: const {
    (label: 'Label1', value: 'value1'),
    (label: 'Label2', value: 'value2'),
    (label: 'Label3', value: 'value3'),
    (label: 'Label4', value: 'value4'),
    (label: 'Label5', value: 'value5'),
    (label: 'Label6', value: 'value6'),
  },
  getId: (entry) => entry.value,
  getLabel: (entry) => entry.label,
  chipBuilder: (context, entry, onDeleted) {
    return InputChip(label: Text(entry.label), onDeleted: onDeleted);
  },
);

// ------------------------------------------
// ------------------------------------------
// ------------------------------------------
// ------------------------------------------

enum _FormFields { tags }

Widget zChipsSelectorWrapper(Widget child) {
  final schema = ZObject.withMapper({
    'tags': ZArray(ZString()).min(2).max(5),
  }, fromJson: (val) => (name: val['tags']));

  return getWrapperForField(child, schema);
}
