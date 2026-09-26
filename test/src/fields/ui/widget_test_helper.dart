import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zodart_form/src/form/controller_providers/controller_providers.dart';
import 'package:zodart_form/src/form/form.dart';

import 'child_rebuilder.dart';

typedef TestFunction = Future<void> Function(TestHelper t);

typedef TestHelper = ({
  WidgetTester tester,
  Finder finder,
  Future<void> Function() rebuildParent,
  Future<void> Function() focusOut,
  Future<void> Function() submitForm,
  dynamic Function(String fieldName) getRawValue,
});

typedef SetupRes = ({
  RootFormController rootController,
  FormController formController,
});

class WidgetTestHelper {
  factory WidgetTestHelper(String testCaseName, Widget testWidget) {
    return WidgetTestHelper._(
      testCaseName: testCaseName,
      testWidget: testWidget,
    );
  }

  WidgetTestHelper._({
    required this.testCaseName,
    required this.testWidget,
  });

  final String testCaseName;

  final Widget testWidget;

  static const testKey = Key('test-widget');

  final List<({String name, TestFunction t, TestFunction a, Widget? testWidgetOverride})> tests = [];

  void test(String testName, TestFunction testFunction, TestFunction assertFunction, {Widget? testWidget}) {
    tests.add((name: testName, t: testFunction, a: assertFunction, testWidgetOverride: testWidget));
  }

  Future<SetupRes> _setUp({required String testName, required WidgetTester tester, required Widget testWidget}) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: ChildRebuilder(
              child: testWidget,
            ),
          ),
        ),
      ),
    );
    final rootController = RootFormControllerInherited.of(tester.element(find.byKey(testKey)));
    final formController = FormControllerInherited.of(tester.element(find.byKey(testKey)));

    return (rootController: rootController, formController: formController);
  }

  /// Executes all tests in order
  ///
  /// Initiates the parent widget rebuild before test execution
  /// and just before the test assertion.
  Future<void> execute() async {
    group(testCaseName, () {
      for (final (index, test) in tests.indexed) {
        testWidgets('${index + 1}/${tests.length} ${test.name}', (tester) async {
          final (:formController, :rootController) = await _setUp(
            testName: test.name,
            tester: tester,
            testWidget: test.testWidgetOverride ?? testWidget,
          );

          Future<void> focusOut() async {
            FocusManager.instance.primaryFocus?.unfocus();
            await tester.pumpAndSettle();
          }

          Future<void> rebuildParent() async {
            tester.state<ChildRebuilderState>(ChildRebuilder.childRebuilderRebuildFinder).rebuild();
            await tester.pumpAndSettle();
          }

          Future<void> submitForm() async {
            rootController.submitForm();
            await tester.pumpAndSettle();
          }

          await rebuildParent();

          // Test preparation
          await test.t((
            tester: tester,
            finder: find.byKey(testKey),
            rebuildParent: rebuildParent,
            focusOut: focusOut,
            submitForm: submitForm,
            getRawValue: formController.getRawValue,
          ));

          await tester.pumpAndSettle();
          await rebuildParent();

          // Test result assertion
          await test.a((
            tester: tester,
            finder: find.byKey(testKey),
            rebuildParent: rebuildParent,
            focusOut: focusOut,
            submitForm: submitForm,
            getRawValue: formController.getRawValue,
          ));
        });
      }
    });
  }
}
