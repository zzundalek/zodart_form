import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zodart/zodart.dart';
import 'package:zodart_form/src/fields/ui/z_text_field/z_text_field.dart';
import 'package:zodart_form/src/form/controller_providers/root_form_controller_inherited.dart';
import 'package:zodart_form/zodart_form.dart';
// TODO(zzu): fix pump -> pumpAndSettle for ALL TESTS

enum _FormFields { name }

final schema = ZObject.withMapper({'name': ZString()}, fromJson: (val) => (name: val['name']));

void main() {
  // TODO(zzu): fix this test
  testWidgets('ZTextField displays validation error', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(fontFamily: 'NonoSans'),
        home: Scaffold(
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: ZRootForm(
              zObject: schema,
              builder: (context, controller) {
                return ZTextField<_FormFields>(
                  key: const Key('blah'),
                  _FormFields.name,
                  decoration: const InputDecoration(
                    labelText: 'Name',
                    hintText: 'Insert your name',
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );

    // Let the widget tree settle.
    await tester.pumpAndSettle();

    // todo
    await expectLater(
      find.byType(ZTextFieldSimple<_FormFields>),
      matchesGoldenFile('./goldens/z_text_field_init.png'),
    );

    RootFormControllerInherited.of(tester.element(find.byKey(const Key('blah')))).submitForm();

    // Let the widget tree settle.
    await tester.pumpAndSettle();

    await expectLater(
      find.byType(ZTextFieldSimple<_FormFields>),
      matchesGoldenFile('./goldens/z_text_field_error.png'),
    );
  });
}
