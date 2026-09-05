import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zodart_form/src/form/controller_providers/controller_providers.dart';
import 'package:zodart_form/src/form/form.dart';

typedef TestFunction = Future<void> Function(TestFunctionConfig config);

typedef TestFunctionConfig = ({
  WidgetTester tester,
  Finder finder,
  RootFormController rootController,
  FormController formController,
  void Function() unfocus,
});

typedef SetupRes = ({
  RootFormController rootController,
  FormController formController,
});

class GoldenTestHelper {
  factory GoldenTestHelper(String testCaseName, Widget testWidget) {
    return GoldenTestHelper._(
      testCaseName: testCaseName,
      testWidget: testWidget,
    );
  }

  GoldenTestHelper._({
    required this.testCaseName,
    required this.testWidget,
  });

  final String testCaseName;

  final Widget testWidget;

  static const testKey = Key('test-widget');

  final List<({String name, TestFunction f})> tests = [];

  void test(String testName, TestFunction testFunction) {
    tests.add((name: testName, f: testFunction));
  }

  Future<SetupRes> _setUp(String testName, WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(fontFamily: 'NonoSans'),
        home: Scaffold(
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Text('$testCaseName - $testName'),
                testWidget,
              ],
            ),
          ),
        ),
      ),
    );
    final rootController = RootFormControllerInherited.of(tester.element(find.byKey(testKey)));
    final formController = FormControllerInherited.of(tester.element(find.byKey(testKey)));

    return (rootController: rootController, formController: formController);
  }

  Future<void> _setUpFont() async {
    final font = rootBundle.load('assets/noto_sans_regular.ttf');
    final fontLoader = FontLoader('NonoSans')..addFont(font);
    await fontLoader.load();
  }

  static String _toSnakeCase(String input) {
    return input
        .trim()
        .replaceAllMapped(
          RegExp('([A-Za-z0-9])([A-Z])'),
          (m) => '${m[1]}_${m[2]}',
        )
        .replaceAll(RegExp(r'[\s\-]+'), '_')
        .replaceAll(RegExp('[^A-Za-z0-9_]+'), '')
        .replaceAll(RegExp('_+'), '_')
        .toLowerCase()
        .replaceAll(RegExp(r'^_|_$'), '');
  }

  Future<void> execute() async {
    setUpAll(() async {
      await _setUpFont();
    });

    group(testCaseName, () {
      for (final (index, test) in tests.indexed) {
        final indexStr = (index + 1).toString().padLeft(3, '0');
        final testNameSnakeCase = _toSnakeCase(test.name);

        testWidgets('${index + 1}/${tests.length} ${test.name}', (tester) async {
          final (:formController, :rootController) = await _setUp(test.name, tester);

          void unfocus() => FocusManager.instance.primaryFocus?.unfocus();

          await test.f((
            tester: tester,
            finder: find.byKey(testKey),
            rootController: rootController,
            formController: formController,
            unfocus: unfocus,
          ));
          await tester.pumpAndSettle();

          await expectLater(
            find.byKey(testKey),
            matchesGoldenFile('./goldens/${indexStr}_$testNameSnakeCase.png'),
          );
        });
      }
    });
  }
}
