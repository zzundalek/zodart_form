// import 'package:flutter/material.dart';
// import 'package:flutter_test/flutter_test.dart';
// import 'package:zodart/zodart.dart';
// import 'package:zodart_form/src/fields/binders/z_form_dropdown_binder.dart';
// import 'package:zodart_form/src/form/controller_providers/controller_providers.dart';

// import 'package:zodart_form/src/form/form.dart';

// import '../../test_helpers.dart';

// final _zObject = ZObject.withMapper(
//   {
//     'type': ZString(),
//   },
//   fromJson: (val) => (
//     type: val['type'],
//   ),
// );

// class _TestBinder extends ZFormDropdownBinder<String> {
//   _TestBinder(
//     super.fieldKey, {
//     required super.initialSelection,
//     required super.propagateErrorForUntouched,
//     required super.dropdownMenuEntries,
//   });

//   static const Key dropdownKey = Key('drop-down');

//   static final Finder dropdownFinder = find.byKey(dropdownKey);

//   @override
//   State<_TestBinder> createState() => _TestBinderState();
// }

// class _TestBinderState extends ZFormDropdownBinderState<String, _TestBinder> {
//   @override
//   Widget builder(
//     BuildContext context,
//     RootFormController<Object> rootController,
//     FormController formController,
//     String? errorMessage,
//   ) => Column(
//     children: [
//       Text('Error message: ${errorMessage ?? 'NONE'}'),
//       DropdownMenu(
//         key: _TestBinder.dropdownKey,
//         dropdownMenuEntries: widget.dropdownMenuEntries,
//         initialSelection: widget.initialValue,
//         onSelected: setRawValue,
//       ),
//     ],
//   );
// }

// class _InputValuesChanger extends StatefulWidget {
//   const _InputValuesChanger();

//   static const Key removeFirstValueKey = Key('remove-first-value');

//   static final Finder removeFirstValueFinder = find.byKey(removeFirstValueKey);

//   @override
//   State<_InputValuesChanger> createState() => __InputValuesChangerState();
// }

// class __InputValuesChangerState extends State<_InputValuesChanger> {
//   List<DropdownMenuEntry<String>> dropdownMenuEntries = [
//     const DropdownMenuEntry(value: 'guest', label: 'Guest'),
//     const DropdownMenuEntry(value: 'user', label: 'User'),
//     const DropdownMenuEntry(value: 'admin', label: 'Admin'),
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         ElevatedButton(
//           key: _InputValuesChanger.removeFirstValueKey,
//           onPressed: () {
//             setState(() {
//               dropdownMenuEntries = [...dropdownMenuEntries]..removeAt(0);
//             });
//           },
//           child: const Text('Update values'),
//         ),
//         _TestBinder(
//           'type',
//           initialSelection: 'guest',
//           propagateErrorForUntouched: false,
//           dropdownMenuEntries: dropdownMenuEntries,
//         ),
//       ],
//     );
//   }
// }

// void main() {
//   group('ZFormDropdownBinder', () {
//     final binderTesterFinder = find.byType(_TestBinder);

//     const updateWidgetButtonKey = Key('update-widget-tree-button');
//     final updateWidgetTreeFinder = find.byKey(updateWidgetButtonKey); // TODO(zzu): debounce with rebuild etc?

//     Finder errorTextFinder(String errorMessage) => find.text('Error message: $errorMessage');

//     const dropdownMenuEntries = [
//       DropdownMenuEntry(value: 'guest', label: 'Guest'),
//       DropdownMenuEntry(value: 'admin', label: 'Admin'),
//     ];

//     group('inital value', () {
//       testWidgets('Inital value is properly set', (tester) async {
//         await tester.pumpWidget(
//           AppWrapper(
//             zObject: _zObject,
//             updateWidgetButtonKey: updateWidgetButtonKey,
//             builder: (_, _) => _TestBinder(
//               'type',
//               propagateErrorForUntouched: false,
//               dropdownMenuEntries: dropdownMenuEntries,
//               initialSelection: 'admin',
//             ),
//           ),
//         );

//         final controller = FormControllerInherited.of(tester.element(binderTesterFinder));

//         // Inital value is properly set
//         expect(controller.getRawValue('type'), 'admin');
//         expect(controller.getMetadata('type').touched, isFalse);
//         expect(controller.getMetadata('type').dirty, isFalse);
//       });

//       testWidgets('Inital value set to null works', (tester) async {
//         await tester.pumpWidget(
//           AppWrapper(
//             zObject: _zObject,
//             updateWidgetButtonKey: updateWidgetButtonKey,
//             builder: (_, _) => _TestBinder(
//               'type',
//               propagateErrorForUntouched: false,
//               dropdownMenuEntries: dropdownMenuEntries,
//               initialSelection: null,
//             ),
//           ),
//         );

//         final controller = FormControllerInherited.of(tester.element(binderTesterFinder));

//         // Inital value is properly set
//         expect(controller.getRawValue('type'), null);
//         expect(controller.getMetadata('type').touched, isFalse);
//         expect(controller.getMetadata('type').dirty, isFalse);
//       });

//       testWidgets('Inital value is set to null if the value is not in the list', (tester) async {
//         await tester.pumpWidget(
//           AppWrapper(
//             zObject: _zObject,
//             updateWidgetButtonKey: updateWidgetButtonKey,
//             builder: (_, _) => _TestBinder(
//               'type',
//               propagateErrorForUntouched: false,
//               dropdownMenuEntries: dropdownMenuEntries,
//               initialSelection: 'dummy',
//             ),
//           ),
//         );

//         final controller = FormControllerInherited.of(tester.element(binderTesterFinder));

//         // Inital value is properly set
//         expect(controller.getRawValue('type'), null);
//         expect(controller.getMetadata('type').touched, isFalse);
//         expect(controller.getMetadata('type').dirty, isFalse);
//       });
//     });

//     testWidgets('User can change the value', (tester) async {
//       await tester.pumpWidget(
//         AppWrapper(
//           zObject: _zObject,
//           updateWidgetButtonKey: updateWidgetButtonKey,
//           builder: (_, _) => _TestBinder(
//             'type',
//             propagateErrorForUntouched: false,
//             dropdownMenuEntries: dropdownMenuEntries,
//             initialSelection: 'admin',
//           ),
//         ),
//       );

//       final controller = FormControllerInherited.of(tester.element(binderTesterFinder));

//       // Inital value is properly set
//       expect(controller.getRawValue('type'), 'admin');

//       // Select new value
//       await tester.tap(_TestBinder.dropdownFinder);
//       await tester.pumpAndSettle();
//       await tester.tap(find.text('Guest').last);
//       await tester.pumpAndSettle();

//       // Verify the selected value.
//       expect(controller.getRawValue('type'), 'guest');
//       expect(controller.getMetadata('type').dirty, isTrue);
//       expect(controller.getMetadata('type').touched, isTrue);
//     });

//     testWidgets('Changing the available values resets the selected value if the selected value is not available', (
//       tester,
//     ) async {
//       await tester.pumpWidget(
//         AppWrapper(
//           zObject: _zObject,
//           updateWidgetButtonKey: updateWidgetButtonKey,
//           builder: (_, _) => const _InputValuesChanger(),
//         ),
//       );

//       final controller = FormControllerInherited.of(tester.element(binderTesterFinder));

//       // Inital value is properly set
//       expect(controller.getRawValue('type'), 'guest');
//       expect(find.text('Guest'), findsNWidgets(2));

//       // Remove the first (selected value)
//       await tester.tap(_InputValuesChanger.removeFirstValueFinder);
//       await tester.pumpAndSettle();

//       // Selected value is null
//       expect(controller.getRawValue('type'), null);
//       expect(controller.getMetadata('type').touched, isFalse);
//       expect(controller.getMetadata('type').dirty, isFalse);

//       // Select new value
//       await tester.tap(_TestBinder.dropdownFinder);
//       await tester.pumpAndSettle();
//       await tester.tap(find.text('Admin').last);
//       await tester.pumpAndSettle();

//       // Selected value is admin
//       expect(controller.getRawValue('type'), 'admin');
//       expect(find.text('Admin'), findsNWidgets(2));

//       // Remove the first (NOT selected value)
//       await tester.tap(_InputValuesChanger.removeFirstValueFinder);
//       await tester.pumpAndSettle();

//       // Selected value is admin
//       expect(controller.getRawValue('type'), 'admin');
//       expect(find.text('Admin'), findsNWidgets(2));
//       expect(controller.getMetadata('type').touched, isTrue);
//       expect(controller.getMetadata('type').dirty, isTrue);
//     });
//   });
// }
