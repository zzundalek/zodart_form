// import 'package:flutter/material.dart';
// import 'package:flutter_test/flutter_test.dart';
// import 'package:zodart/zodart.dart';
// import 'package:zodart_form/src/fields/binders/z_form_field_binder.dart';
// import 'package:zodart_form/src/form/controller_providers/controller_providers.dart';

// import 'package:zodart_form/src/form/form.dart';
// import 'package:zodart_form/src/form/models/form_values.dart';

// import '../../test_helpers.dart';

// final _zObject = ZObject.withMapper(
//   {
//     'name': ZString().max(6),
//   },
//   fromJson: (val) => (
//     name: val['name'],
//   ),
// );

// class _TestBinder extends ZFormFieldBinder<String> {
//   const _TestBinder(
//     super.fieldKey, {
//     required super.propagateErrorForUntouched,
//     required super.debounceInMs,
//     required super.initialValue,
//     super.key,
//   });

//   static const Key setValidRawValueKey = Key('set-valid-raw-value');
//   static const Key setInvalidRawValueKey = Key('set-invalid-raw-value');

//   static final Finder setValidRawValueFinder = find.byKey(setValidRawValueKey);
//   static final Finder setInvalidRawValueFinder = find.byKey(setInvalidRawValueKey);

//   @override
//   State<ZFormFieldBinder<String>> createState() => _TestBinderState();
// }

// class _TestBinderState extends ZFormFieldBinderState<String, _TestBinder> {
//   String? cachedValue;

//   @override
//   Widget builder(
//     BuildContext context,
//     RootFormController<Object> rootController,
//     FormController formController,
//     String? errorMessage,
//   ) => Column(
//     children: [
//       Text('Error message: ${errorMessage ?? 'NONE'}'),
//       Text('Cached value: ${cachedValue ?? 'NONE'}'),
//       ElevatedButton(
//         key: _TestBinder.setValidRawValueKey,
//         onPressed: () {
//           setRawValue('valid');
//         },
//         child: const Text('Set valid value'),
//       ),
//       ElevatedButton(
//         key: _TestBinder.setInvalidRawValueKey,
//         onPressed: () {
//           setRawValue('invalid');
//         },
//         child: const Text('Set invalid value'),
//       ),
//     ],
//   );
// }

// /// Helper test widget that switches two [_TestBinder] widgets which are for diffrent fields
// class _TestBinderSwitch extends StatefulWidget {
//   const _TestBinderSwitch();

//   static const switchWidgetsButtonKey = Key('switch-widgets');
//   static final switchWidgetsFinder = find.byKey(switchWidgetsButtonKey);

//   @override
//   State<_TestBinderSwitch> createState() => _TestBinderSwitchState();
// }

// class _TestBinderSwitchState extends State<_TestBinderSwitch> {
//   bool displayFirst = true;

//   final key1 = GlobalKey();

//   final key2 = GlobalKey();

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         ElevatedButton(
//           key: _TestBinderSwitch.switchWidgetsButtonKey,
//           onPressed: () {
//             setState(() {
//               displayFirst = !displayFirst;
//             });
//           },
//           child: const Text('switch widgets'),
//         ),
//         if (displayFirst)
//           _TestBinder(
//             'name1',
//             initialValue: 'first',
//             propagateErrorForUntouched: false,
//             debounceInMs: null,
//             key: key1,
//           )
//         else
//           _TestBinder(
//             'name2',
//             initialValue: 'second',
//             propagateErrorForUntouched: false,
//             debounceInMs: null,
//             key: key2,
//           ),
//       ],
//     );
//   }
// }

// void main() {
//   group('ZFormFieldBinder', () {
//     final binderTesterFinder = find.byType(_TestBinder);

//     const updateWidgetButtonKey = Key('update-widget-tree-button');
//     final updateWidgetTreeFinder = find.byKey(updateWidgetButtonKey); // TODO(zzu): debounce with rebuild etc?

//     group('Error message is properly displayed', () {
//       Finder errorTextFinder(String errorMessage) => find.text('Error message: $errorMessage');

//       testWidgets('without debounce', (tester) async {
//         await tester.pumpWidget(
//           AppWrapper(
//             zObject: _zObject,
//             updateWidgetButtonKey: updateWidgetButtonKey,
//             builder: (_, _) => const _TestBinder(
//               'name',
//               initialValue: 'ZodArt',
//               debounceInMs: null,
//               propagateErrorForUntouched: false,
//             ),
//           ),
//         );

//         // No error is displayed for a valid field
//         // Submit is called so the error is always displayed
//         RootFormControllerInherited.of(tester.element(binderTesterFinder)).submitForm();
//         expect(errorTextFinder('NONE'), findsOneWidget);

//         // Error is displayed without calling validate form for an invalid value
//         await tester.tap(_TestBinder.setInvalidRawValueFinder);
//         await tester.pump();
//         expect(errorTextFinder('Expected maximum length of 6, but got 7.'), findsOneWidget);

//         // No error is displayed without calling validate form for a valid field
//         await tester.tap(_TestBinder.setValidRawValueFinder);
//         await tester.pump();
//         expect(errorTextFinder('NONE'), findsOneWidget);
//       });

//       testWidgets('with debounce', (tester) async {
//         await tester.pumpWidget(
//           AppWrapper(
//             zObject: _zObject,
//             updateWidgetButtonKey: updateWidgetButtonKey,
//             builder: (_, _) => const _TestBinder(
//               'name',
//               initialValue: 'ZodArt',
//               debounceInMs: 50,
//               propagateErrorForUntouched: false,
//             ),
//           ),
//         );

//         // No error is displayed for a valid field
//         // Submit is called so the error is always displayed
//         RootFormControllerInherited.of(tester.element(binderTesterFinder)).submitForm();
//         expect(errorTextFinder('NONE'), findsOneWidget);

//         // Validation result display is delayed by the debounce time
//         await tester.tap(_TestBinder.setInvalidRawValueFinder);
//         await tester.pump(const Duration(milliseconds: 10));
//         expect(errorTextFinder('NONE'), findsOneWidget);
//         await tester.pump(const Duration(milliseconds: 50));
//         expect(errorTextFinder('Expected maximum length of 6, but got 7.'), findsOneWidget);

//         // Validation result display is delayed by the debounce time
//         await tester.tap(_TestBinder.setValidRawValueFinder);
//         await tester.pump(const Duration(milliseconds: 10));
//         expect(errorTextFinder('Expected maximum length of 6, but got 7.'), findsOneWidget);
//         await tester.pump(const Duration(milliseconds: 50));
//         expect(errorTextFinder('NONE'), findsOneWidget);
//       });
//     });

//     testWidgets('Value is removed from the controller after removing it from the widget tree ', (tester) async {
//       await tester.pumpWidget(
//         AppWrapper(
//           zObject: _zObject,
//           updateWidgetButtonKey: updateWidgetButtonKey,
//           builder: (_, _) => const _TestBinderSwitch(),
//         ),
//       );

//       final controller = FormControllerInherited.of(tester.element(binderTesterFinder));

//       expect(expectType<FormValuesObject>(controller.materialize()).rawValue, equals({'name1': 'first'}));

//       await tester.tap(_TestBinderSwitch.switchWidgetsFinder);
//       await tester.pump();

//       expect(expectType<FormValuesObject>(controller.materialize()).rawValue, equals({'name2': 'second'}));
//     });
//   });
// }
