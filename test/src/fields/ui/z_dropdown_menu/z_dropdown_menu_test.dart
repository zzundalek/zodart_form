import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zodart/zodart.dart';
import 'package:zodart_form/zodart_form.dart';

import '../widget_test_helper.dart';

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

extension _TestHelperExt on TestHelper {
  Future<void> select(_DropDownValues value) async {
    await tester.tap(finder);
    await tester.pumpAndSettle();
    await tester.tap(find.text(value.label).last);
    await tester.pumpAndSettle();
  }

  Future<void> tap() async {
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  bool _hasError() {
    final valueIsRequiredFinder = find.text('Value is required.');
    final valueRefineFailedFinder = find.text('INVALID');

    return valueIsRequiredFinder.evaluate().isNotEmpty || valueRefineFailedFinder.evaluate().isNotEmpty;
  }

  void expectNoError() {
    expect(_hasError(), isFalse);
  }

  void expectHasError() {
    expect(_hasError(), isTrue);
  }

  void expectFieldValue(dynamic val) {
    expect(getRawValue(_FormFields.status.name), val);
  }
}

class _TestWidget extends StatelessWidget {
  const _TestWidget({
    Key? testKey,
    String? labelText,
    String? hintText,
    this.initialSelection,
  }) : testKey = testKey ?? WidgetTestHelper.testKey,
       labelText = labelText ?? 'User type',
       hintText = hintText ?? 'Select user type';

  static final _dropdownMenuEntries = _DropDownValues.values
      .map(
        (entry) => DropdownMenuEntry(value: entry.val, label: entry.label),
      )
      .toList();

  static final _schema = ZObject.withMapper({
    'status': ZString().refine((val) => val != _DropDownValues.invalid.val, message: 'INVALID'),
  }, fromJson: (val) => (status: val['status']));

  final Key testKey;
  final String labelText;
  final String hintText;
  final _DropDownValues? initialSelection;

  @override
  Widget build(BuildContext context) {
    return ZRootForm(
      zObject: _schema,
      builder: (context, controller) {
        return ZDropdownMenu<_FormFields, String>(
          key: testKey,
          _FormFields.status,
          initialSelection: initialSelection?.val,
          dropdownMenuEntries: _dropdownMenuEntries,
          hintText: hintText,
          label: Text(labelText),
        );
      },
    );
  }
}

void main() async {
  final tester = WidgetTestHelper('ZDropdownMenuSimple', const _TestWidget())
    ..test(
      '001 Empty',
      (t) async {
        return;
      },
      (t) async {
        t
          ..expectFieldValue(null)
          ..expectNoError();
      },
    )
    ..test(
      '002 Empty -> Blur',
      (t) async {
        await t.tap();
        await t.focusOut();
      },
      (t) async {
        t
          ..expectFieldValue(null)
          ..expectNoError();
      },
    )
    ..test(
      '003 Empty -> Submit',
      (t) async {
        await t.submitForm();
      },
      (t) async {
        t
          ..expectFieldValue(null)
          ..expectHasError();
      },
    )
    ..test(
      '004 Empty -> Valid -> Submit',
      (t) async {
        await t.select(_DropDownValues.active);
        await t.submitForm();
      },
      (t) async {
        t
          ..expectFieldValue(_DropDownValues.active.val)
          ..expectNoError();
      },
    )
    ..test(
      '005 Empty -> Invalid -> Submit',
      (t) async {
        await t.select(_DropDownValues.invalid);
        await t.submitForm();
      },
      (t) async {
        t
          ..expectFieldValue(_DropDownValues.invalid.val)
          ..expectHasError();
      },
    )
    ..test(
      '006 Valid -> Submit',
      testWidget: const _TestWidget(initialSelection: _DropDownValues.active),
      (t) async {
        await t.submitForm();
      },
      (t) async {
        t
          ..expectFieldValue(_DropDownValues.active.val)
          ..expectNoError();
      },
    )
    ..test(
      '007 Invalid -> Submit',
      testWidget: const _TestWidget(initialSelection: _DropDownValues.invalid),
      (t) async {
        await t.submitForm();
      },
      (t) async {
        t
          ..expectFieldValue(_DropDownValues.invalid.val)
          ..expectHasError();
      },
    )
    ..test(
      '008 Invalid -> Submit -> Valid',
      testWidget: const _TestWidget(initialSelection: _DropDownValues.invalid),
      (t) async {
        await t.submitForm();
        await t.select(_DropDownValues.active);
      },
      (t) async {
        t
          ..expectFieldValue(_DropDownValues.active.val)
          ..expectNoError();
      },
    )
    ..test(
      '009 Valid -> Submit -> Invalid',
      testWidget: const _TestWidget(initialSelection: _DropDownValues.active),
      (t) async {
        await t.submitForm();
        await t.select(_DropDownValues.invalid);
      },
      (t) async {
        t
          ..expectFieldValue(_DropDownValues.invalid.val)
          ..expectHasError();
      },
    )
    ..test(
      '010 Valid -> Invalid -> Blur',
      testWidget: const _TestWidget(initialSelection: _DropDownValues.active),
      (t) async {
        await t.submitForm();
        await t.select(_DropDownValues.invalid);
        await t.focusOut();
      },
      (t) async {
        t
          ..expectFieldValue(_DropDownValues.invalid.val)
          ..expectHasError();
      },
    )
  //
  ;

  await tester.execute();
}
