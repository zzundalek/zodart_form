import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';
import 'package:zodart/zodart.dart';

import '../../../../widget_previews/preview_config.dart';
import 'z_multiselect.dart';

@Preview(
  group: 'ZField UI',
  name: 'ZMultiselect',
  //wrapper: multiselectWrapper,
)
Widget multiselect() => Chips(entries: _entries);

//  ZMultiselect.custom(
//   _FormFields.status,
//   entries: _entryIds,
//   builder: (context, errorMessage, onAdded, onRemoved) {
//     return Wrap(
//       alignment: .center,
//       spacing: 5,
//       children: List<Widget>.generate(_entries.length, (index) {
//         return InputChip(
//           label: Text(_entries[index].label),
//           onSelected: (selected) {},
//           onDeleted: () => onRemoved(_entries[index].value),
//         );
//       }).toList(),
//     );
//   },
// );

class Chips<T> extends StatefulWidget {
  const Chips({required this.entries, super.key});

  final List<(String label, T val)> entries;

  @override
  State<Chips<T>> createState() => _ChipsState();
}

class _ChipsState<T> extends State<Chips<T>> {
  late final Set<(String, T val)> selected;

  @override
  void initState() {
    super.initState();
    selected = widget.entries.toSet();
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: .center,
      spacing: 5,
      children: List<Widget>.generate(selected.length, (index) {
        return InputChip(
          label: Text(selected.toList()[index].$1),
          onSelected: (selected) {},
          onDeleted: () {
            setState(() {
              selected.remove(selected.toList()[0]);
            });
          },
        );
      }).toList(),
    );
  }
}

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

final _entries = _DropDownValues.values.map((entry) => (entry.label, entry.val)).toList();

final _entryIds = _entries.map((entry) => entry.$1).toSet();

Widget multiselectWrapper(Widget child) {
  final schema = ZObject.withMapper({
    'tags': ZArray(ZString()).min(1),
  }, fromJson: (val) => (tags: val['tags']));

  return getWrapperForField(child, schema);
}
