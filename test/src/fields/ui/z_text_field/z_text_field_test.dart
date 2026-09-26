import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zodart/zodart.dart';
import 'package:zodart_form/zodart_form.dart';

import '../widget_test_helper.dart';

enum _FormFields { name }

extension _TestHelperExt on TestHelper {
  static String get validText => 'ZodArt';
  static String get invalidText => 'Too long text';

  Future<void> enterInvalidText() async {
    await tester.enterText(finder, invalidText);
    await tester.pumpAndSettle();
  }

  Future<void> enterValidText() async {
    await tester.enterText(finder, validText);
    await tester.pumpAndSettle();
  }

  Future<void> tap() async {
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  bool _hasError() {
    final tooLongTextFinder = find.text('Expected maximum length of 10, but got 13.');
    final valueIsRequiredFinder = find.text('Value is required.');

    return tooLongTextFinder.evaluate().isNotEmpty || valueIsRequiredFinder.evaluate().isNotEmpty;
  }

  void expectNoError() {
    expect(_hasError(), isFalse);
  }

  void expectHasError() {
    expect(_hasError(), isTrue);
  }

  void expectFieldValue(dynamic val) {
    expect(getRawValue(_FormFields.name.name), val);
  }
}

class _TestWidget extends StatelessWidget {
  const _TestWidget({
    Key? testKey,
    String? labelText,
    String? hintText,
    this.initialValue,
  }) : testKey = testKey ?? WidgetTestHelper.testKey,
       labelText = labelText ?? 'Name',
       hintText = hintText ?? 'Insert your name';

  factory _TestWidget.validInitialValue() => _TestWidget(
    initialValue: _TestHelperExt.validText,
  );

  factory _TestWidget.invalidInitialValue() => _TestWidget(
    initialValue: _TestHelperExt.invalidText,
  );

  static final _schema = ZObject.withMapper({'name': ZString().max(10)}, fromJson: (val) => (name: val['name']));

  final Key testKey;
  final String labelText;
  final String hintText;
  final String? initialValue;

  @override
  Widget build(BuildContext context) {
    return ZRootForm(
      zObject: _schema,
      builder: (context, controller) {
        return ZTextField<_FormFields>(
          key: testKey,
          _FormFields.name,
          initialValue: initialValue,
          decoration: InputDecoration(
            labelText: labelText,
            hintText: hintText,
          ),
        );
      },
    );
  }
}

void main() async {
  final tester = WidgetTestHelper('ZTextFieldSimple', const _TestWidget())
    ..test(
      '001 Empty',
      (t) async {
        await t.tap();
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
          ..expectHasError();
      },
    )
    ..test(
      '003 Empty -> Submit',
      (t) async {
        await t.tap();
        await t.submitForm();
      },
      (t) async {
        t
          ..expectFieldValue(null)
          ..expectHasError();
      },
    )
    ..test(
      '004 Empty -> Invalid',
      (t) async {
        await t.tap();
        await t.enterInvalidText();
      },
      (t) async {
        t
          ..expectFieldValue(_TestHelperExt.invalidText)
          ..expectNoError();
      },
    )
    ..test(
      '005 Empty -> Invalid -> Blur',
      (t) async {
        await t.tap();
        await t.enterInvalidText();
        await t.focusOut();
      },
      (t) async {
        t
          ..expectFieldValue(_TestHelperExt.invalidText)
          ..expectHasError();
      },
    )
    ..test(
      '006 Empty -> Invalid -> Submit',
      (t) async {
        await t.tap();
        await t.enterInvalidText();
        await t.submitForm();
      },
      (t) async {
        t
          ..expectFieldValue(_TestHelperExt.invalidText)
          ..expectHasError();
      },
    )
    ..test(
      '007 Empty -> Valid -> Blur',
      (t) async {
        await t.tap();
        await t.enterValidText();
        await t.focusOut();
      },
      (t) async {
        t
          ..expectFieldValue(_TestHelperExt.validText)
          ..expectNoError();
      },
    )
    ..test(
      '008 Empty -> Valid -> Submit',
      (t) async {
        await t.tap();
        await t.enterValidText();
        await t.submitForm();
      },
      (t) async {
        t
          ..expectFieldValue(_TestHelperExt.validText)
          ..expectNoError();
      },
    )
    ..test(
      '009 Empty -> Invalid -> Blur -> Valid',
      (t) async {
        await t.tap();
        await t.enterInvalidText();
        await t.focusOut();
        await t.enterValidText();
      },
      (t) async {
        t
          ..expectFieldValue(_TestHelperExt.validText)
          ..expectNoError();
      },
    )
    ..test(
      '010 Empty -> Invalid -> Submit -> Valid',
      (t) async {
        await t.tap();
        await t.enterInvalidText();
        await t.submitForm();
        await t.enterValidText();
      },
      (t) async {
        t
          ..expectFieldValue(_TestHelperExt.validText)
          ..expectNoError();
      },
    )
    ..test(
      '011 Empty -> Valid -> Blur -> Invalid',
      (t) async {
        await t.tap();
        await t.enterValidText();
        await t.focusOut();
        await t.enterInvalidText();
      },
      (t) async {
        t
          ..expectFieldValue(_TestHelperExt.invalidText)
          ..expectHasError();
      },
    )
    ..test(
      '012 Empty -> Valid -> Submit -> Invalid',
      (t) async {
        await t.tap();
        await t.enterValidText();
        await t.submitForm();
        await t.enterInvalidText();
      },
      (t) async {
        t
          ..expectFieldValue(_TestHelperExt.invalidText)
          ..expectHasError();
      },
    )
    ..test(
      '013 Valid',
      testWidget: _TestWidget.validInitialValue(),
      (t) async {
        await t.tap();
      },
      (t) async {
        t
          ..expectFieldValue(_TestHelperExt.validText)
          ..expectNoError();
      },
    )
    ..test(
      '014 Valid -> Blur',
      testWidget: _TestWidget.validInitialValue(),
      (t) async {
        await t.tap();
        await t.focusOut();
      },
      (t) async {
        t
          ..expectFieldValue(_TestHelperExt.validText)
          ..expectNoError();
      },
    )
    ..test(
      '015 Valid -> Submit',
      testWidget: _TestWidget.validInitialValue(),
      (t) async {
        await t.tap();
        await t.submitForm();
      },
      (t) async {
        t
          ..expectFieldValue(_TestHelperExt.validText)
          ..expectNoError();
      },
    )
    ..test(
      '016 Valid -> Invalid',
      testWidget: _TestWidget.validInitialValue(),
      (t) async {
        await t.tap();
        await t.enterInvalidText();
      },
      (t) async {
        t
          ..expectFieldValue(_TestHelperExt.invalidText)
          ..expectNoError();
      },
    )
    ..test(
      '017 Valid -> Invalid -> Blur',
      testWidget: _TestWidget.validInitialValue(),
      (t) async {
        await t.tap();
        await t.enterInvalidText();
        await t.focusOut();
      },
      (t) async {
        t
          ..expectFieldValue(_TestHelperExt.invalidText)
          ..expectHasError();
      },
    )
    ..test(
      '018 Valid -> Invalid -> Submit',
      testWidget: _TestWidget.validInitialValue(),
      (t) async {
        await t.tap();
        await t.enterInvalidText();
        await t.submitForm();
      },
      (t) async {
        t
          ..expectFieldValue(_TestHelperExt.invalidText)
          ..expectHasError();
      },
    )
    ..test(
      '019 Invalid',
      testWidget: _TestWidget.invalidInitialValue(),
      (t) async {
        await t.tap();
      },
      (t) async {
        t
          ..expectFieldValue(_TestHelperExt.invalidText)
          ..expectNoError();
      },
    )
    ..test(
      '020 Invalid -> Blur',
      testWidget: _TestWidget.invalidInitialValue(),
      (t) async {
        await t.tap();
        await t.focusOut();
      },
      (t) async {
        t
          ..expectFieldValue(_TestHelperExt.invalidText)
          ..expectHasError();
      },
    )
    ..test(
      '021 Invalid -> Submit',
      testWidget: _TestWidget.invalidInitialValue(),
      (t) async {
        await t.tap();
        await t.submitForm();
      },
      (t) async {
        t
          ..expectFieldValue(_TestHelperExt.invalidText)
          ..expectHasError();
      },
    )
    ..test(
      '022 Invalid -> Blur -> Valid',
      testWidget: _TestWidget.invalidInitialValue(),
      (t) async {
        await t.tap();
        await t.focusOut();
        await t.enterValidText();
      },
      (t) async {
        t
          ..expectFieldValue(_TestHelperExt.validText)
          ..expectNoError();
      },
    )
    ..test(
      '023 Invalid -> Submit -> Valid',
      testWidget: _TestWidget.invalidInitialValue(),
      (t) async {
        await t.tap();
        await t.submitForm();
        await t.enterValidText();
      },
      (t) async {
        t
          ..expectFieldValue(_TestHelperExt.validText)
          ..expectNoError();
      },
    )
  //
  ;

  await tester.execute();
}
