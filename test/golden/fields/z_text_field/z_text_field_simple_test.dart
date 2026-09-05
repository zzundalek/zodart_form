import 'package:flutter/material.dart';
import 'package:zodart/zodart.dart';
import 'package:zodart_form/zodart_form.dart';

import '../../golden_test_helper.dart';

// TODO(zzu): fix pump -> pumpAndSettle for ALL TESTS

enum _FormFields { name }

final schema = ZObject.withMapper({'name': ZString().max(5)}, fromJson: (val) => (name: val['name']));

final testWidget = ZRootForm(
  zObject: schema,
  builder: (context, controller) {
    return ZTextField<_FormFields>(
      key: GoldenTestHelper.testKey,
      _FormFields.name,
      decoration: const InputDecoration(
        labelText: 'Name',
        hintText: 'Insert your name',
      ),
    );
  },
);

void main() async {
  final tester = GoldenTestHelper('ZTextFieldSimple', testWidget)
    ..test(
      'Init',
      (_) async {
        return;
      },
    )
    ..test(
      'Enter invalid text',
      (config) async {
        final TestFunctionConfig(:tester, :finder) = config;
        await tester.tap(finder);
        await tester.enterText(finder, 'Sample text');
      },
    )
    ..test(
      'Enter invalid text and focus out',
      (config) async {
        final TestFunctionConfig(:tester, :finder, :unfocus) = config;
        await tester.tap(finder);
        await tester.enterText(finder, 'Sample text');
        unfocus?.call();
      },
    )
    ..test(
      'Enter invalid text and submit form',
      (config) async {
        final TestFunctionConfig(:tester, :finder, :rootController) = config;
        await tester.tap(finder);
        await tester.enterText(finder, 'Sample text');
        rootController.submitForm();
      },
    );

  await tester.execute();
}
