import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zodart/zodart.dart';
import 'package:zodart_form/src/fields/binders/z_form_base_binder.dart';
import 'package:zodart_form/src/form/controller_providers/controller_providers.dart';

import 'package:zodart_form/src/form/form.dart';

import '../../test_helpers.dart';

// TODO(zzu): fix pump -> pumpAndSettle for ALL TESTS

final _zObject = ZObject.withMapper(
  {
    'name': ZString().max(5),
  },
  fromJson: (val) => (
    name: val['name'],
  ),
);

class _TestBinder extends ZFormBaseBinder<String> {
  const _TestBinder(
    super.fieldKey, {
    required this.initialValue,
    required super.errorPropagationType,
  });

  final String initialValue;

  static const Key setRawValueKey = Key('set-raw-value');
  static const Key setTouchedKey = Key('set-touched');
  static const Key refreshCachedKey = Key('refresh-cached-value');

  static final Finder setRawValueFinder = find.byKey(setRawValueKey);
  static final Finder setTouchedFinder = find.byKey(setTouchedKey);
  static final Finder refreshCachedFinder = find.byKey(refreshCachedKey);

  @override
  State<ZFormBaseBinder<String>> createState() => _TestBinderState();
}

class _TestBinderState extends ZFormBasedBinderState<String, _TestBinder> {
  bool initialized = false;
  String? cachedValue;

  @override
  void didChangeDependencies() {
    // Initialize the form with a default value
    super.didChangeDependencies();
    if (!initialized) {
      initialized = true;
      initValue(widget.initialValue);
    }
  }

  @override
  Widget builder(
    BuildContext context,
    RootFormController<Object> rootController,
    FormController formController,
    String? errorMessage,
  ) => Column(
    children: [
      Text('Error message: ${errorMessage ?? 'NONE'}'),
      Text('Cached value: ${cachedValue ?? 'NONE'}'),
      ElevatedButton(
        key: _TestBinder.setRawValueKey,
        onPressed: () {
          setRawValue('newValue');
        },
        child: const Text('Set new value'),
      ),
      ElevatedButton(
        key: _TestBinder.setTouchedKey,
        onPressed: setTouched,
        child: const Text('Sets the touched flag to true'),
      ),
      ElevatedButton(
        key: _TestBinder.refreshCachedKey,
        onPressed: () {
          setState(() {
            cachedValue = getRawValue();
          });
        },
        child: const Text('update cached value'),
      ),
    ],
  );
}

void main() {
  group('ZFormBaseBinder', () {
    final binderTesterFinder = find.byType(_TestBinder);

    const updateWidgetButtonKey = Key('update-widget-tree-button');
    final updateWidgetTreeFinder = find.byKey(updateWidgetButtonKey);

    group('Error message is properly displayed', () {
      Finder errorTextFinder(String errorMessage) => find.text('Error message: $errorMessage');

      testWidgets('Error is displayed correctly for ErrorPropagationType.always', (tester) async {
        await tester.pumpWidget(
          AppWrapper(
            zObject: _zObject,
            updateWidgetButtonKey: updateWidgetButtonKey,
            builder: (_, _) => const _TestBinder(
              'name',
              initialValue: 'ZodArt',
              errorPropagationType: .always,
            ),
          ),
        );

        final rootController = RootFormControllerInherited.of(tester.element(binderTesterFinder));
        final controller = FormControllerInherited.of(tester.element(binderTesterFinder));

        // An error is displayed for a valid init value
        rootController.validateForm();
        await tester.pump();
        expect(errorTextFinder('Expected maximum length of 5, but got 6.'), findsOneWidget);

        // No error is displayed for a valid value
        controller.setRawValue('name', 'Zod');
        rootController.validateForm();
        await tester.pump();

        expect(errorTextFinder('NONE'), findsOneWidget);

        // No error is displayed after setting a valid value
        controller.setRawValue('name', 'Zod');
        rootController.validateForm();
        await tester.pump();

        expect(errorTextFinder('NONE'), findsOneWidget);
      });

      //   testWidgets('Error is displayed correctly for ErrorPropagationType.touched', (tester) async {
      //     await tester.pumpWidget(
      //       AppWrapper(
      //         zObject: _zObject,
      //         updateWidgetButtonKey: updateWidgetButtonKey,
      //         builder: (_, _) => const _TestBinder(
      //           'name',
      //           errorPropagationType: .touched,
      //         ),
      //       ),
      //     );

      //     final rootController = RootFormControllerInherited.of(tester.element(binderTesterFinder));
      //     final controller = FormControllerInherited.of(tester.element(binderTesterFinder));

      //     // No error is displayed for a valid field
      //     expect(errorTextFinder('NONE'), findsOneWidget);

      //     // No error is displayed for invalid field which is not touched
      //     controller.setRawValue('name', 'ZodArt');
      //     rootController.validateForm();
      //     await tester.pump();

      //     expect(errorTextFinder('NONE'), findsOneWidget);

      //     // Error is displayed for invalid field set as touched
      //     controller.setTouched('name');
      //     rootController.validateForm();
      //     await tester.pump();

      //     expect(errorTextFinder('Expected maximum length of 5, but got 6.'), findsOneWidget);

      //     // No error is displayed after setting a valid value
      //     controller.setRawValue('name', 'Zod');
      //     rootController.validateForm();
      //     await tester.pump();

      //     expect(errorTextFinder('NONE'), findsOneWidget);
      //   });

      //   testWidgets('Error is displayed correctly based on propagateErrorForUntouched: true', (tester) async {
      //     await tester.pumpWidget(
      //       AppWrapper(
      //         zObject: _zObject,
      //         updateWidgetButtonKey: updateWidgetButtonKey,
      //         builder: (_, _) => const _TestBinder(
      //           'name',
      //           propagateErrorForUntouched: true,
      //         ),
      //       ),
      //     );

      //     final rootController = RootFormControllerInherited.of(tester.element(binderTesterFinder));
      //     final controller = FormControllerInherited.of(tester.element(binderTesterFinder));

      //     // No error is displayed for a valid field
      //     expect(errorTextFinder('NONE'), findsOneWidget);

      //     // Error is displayed for invalid field which is not touched
      //     controller.setRawValue('name', 'ZodArt');
      //     rootController.validateForm();
      //     await tester.pump();

      //     expect(errorTextFinder('Expected maximum length of 5, but got 6.'), findsOneWidget);

      //     // Error is displayed for invalid field set as touched
      //     controller.setTouched('name');
      //     rootController.validateForm();
      //     await tester.pump();

      //     expect(errorTextFinder('Expected maximum length of 5, but got 6.'), findsOneWidget);

      //     // No error is displayed after setting a valid value
      //     controller.setRawValue('name', 'Zod');
      //     rootController.validateForm();
      //     await tester.pump();

      //     expect(errorTextFinder('NONE'), findsOneWidget);
      //   });

      //   testWidgets('Error is displayed after rebuild', (tester) async {
      //     await tester.pumpWidget(
      //       AppWrapper(
      //         zObject: _zObject,
      //         updateWidgetButtonKey: updateWidgetButtonKey,
      //         builder: (_, _) => const _TestBinder(
      //           'name',
      //           propagateErrorForUntouched: false,
      //         ),
      //       ),
      //     );

      //     final controller = FormControllerInherited.of(tester.element(binderTesterFinder));
      //     final rootController = RootFormControllerInherited.of(tester.element(binderTesterFinder));

      //     // Set invalid value for a field and submit the form so the field will be displayed
      //     controller.setRawValue('name', 'ZodArt');
      //     rootController.submitForm();
      //     await tester.pump();

      //     expect(errorTextFinder('Expected maximum length of 5, but got 6.'), findsOneWidget);

      //     // Rebuild the root form and check that the field error is still displayed
      //     await tester.tap(updateWidgetTreeFinder);
      //     await tester.pump();

      //     expect(errorTextFinder('Expected maximum length of 5, but got 6.'), findsOneWidget);

      //     // No error is displayed after setting a valid value
      //     controller.setRawValue('name', 'Zod');
      //     rootController.validateForm();
      //     await tester.pump();

      //     expect(errorTextFinder('NONE'), findsOneWidget);
      //   });
      // });
      // group('setRawValue', () {
      //   testWidgets('setRawValue updates the value properly', (tester) async {
      //     await tester.pumpWidget(
      //       AppWrapper(
      //         zObject: _zObject,
      //         updateWidgetButtonKey: updateWidgetButtonKey,
      //         builder: (_, _) => const _TestBinder(
      //           'name',
      //           propagateErrorForUntouched: false,
      //         ),
      //       ),
      //     );

      //     final controller = FormControllerInherited.of(tester.element(binderTesterFinder));

      //     expect(controller.getRawValue('name'), 'Zod');

      //     await tester.tap(_TestBinder.setRawValueFinder);

      //     await tester.pump();

      //     expect(controller.getRawValue('name'), 'newValue');
      //   });
      // });

      // group('setTouched', () {
      //   testWidgets('setTouched sets the flag correctly', (tester) async {
      //     await tester.pumpWidget(
      //       AppWrapper(
      //         zObject: _zObject,
      //         updateWidgetButtonKey: updateWidgetButtonKey,
      //         builder: (_, _) => const _TestBinder(
      //           'name',
      //           propagateErrorForUntouched: false,
      //         ),
      //       ),
      //     );

      //     final controller = FormControllerInherited.of(tester.element(binderTesterFinder));

      //     await tester.tap(_TestBinder.setTouchedFinder);

      //     expect(controller.getMetadata('name').touched, isTrue);
      //   });
      // });

      // group('getRawValue', () {
      //   Finder cachedValueTextFinder(String value) => find.text('Cached value: $value');

      //   testWidgets('getRawValue returns proper value', (tester) async {
      //     await tester.pumpWidget(
      //       AppWrapper(
      //         zObject: _zObject,
      //         updateWidgetButtonKey: updateWidgetButtonKey,
      //         builder: (_, _) => const _TestBinder(
      //           'name',
      //           propagateErrorForUntouched: false,
      //         ),
      //       ),
      //     );

      //     final controller = FormControllerInherited.of(tester.element(binderTesterFinder));

      //     // Cached value is set to the default value
      //     await tester.tap(_TestBinder.refreshCachedFinder);
      //     await tester.pump();
      //     expect(cachedValueTextFinder('Zod'), findsOneWidget);

      //     // Cached value is set to the default value
      //     controller.setRawValue('name', 'newValue');
      //     await tester.tap(_TestBinder.refreshCachedFinder);
      //     await tester.pump();

      //     // Cached value is set to the new value
      //     expect(cachedValueTextFinder('newValue'), findsOneWidget);
      //   });

      //   testWidgets('getRawValue throws when value has an invalid type', (tester) async {
      //     await tester.pumpWidget(
      //       AppWrapper(
      //         zObject: _zObject,
      //         updateWidgetButtonKey: updateWidgetButtonKey,
      //         builder: (_, _) => const _TestBinder(
      //           'name',
      //           propagateErrorForUntouched: false,
      //         ),
      //       ),
      //     );

      //     final controller = FormControllerInherited.of(tester.element(binderTesterFinder))..setRawValue('name', null);

      //     // Null value is properly displayed
      //     expect(cachedValueTextFinder('NONE'), findsOneWidget);

      //     // When an invalid value type should be returned from `getRawValue` - throws
      //     controller.setRawValue('name', 1);
      //     await tester.tap(_TestBinder.refreshCachedFinder);
      //     final exception = tester.takeException();
      //     expect(exception, isA<StateError>());
      //   });
    });
  });
}
