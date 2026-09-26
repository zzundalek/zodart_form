// import 'package:flutter/material.dart';
// import 'package:flutter_test/flutter_test.dart';
// import 'package:zodart/zodart.dart';
// import 'package:zodart_form/src/fields/binders/z_form_text_field_binder.dart';

// import 'package:zodart_form/src/form/form.dart';

// import '../../test_helpers.dart';

// final _zObject = ZObject.withMapper(
//   {
//     'name': ZString().max(6),
//   },
//   fromJson: (val) => (
//     name: val['name'],
//   ),
// );

// class _TestBinder extends ZFormTextFieldBinder<Enum> {
//   const _TestBinder(
//     super.fieldKey, {
//     required super.initialValue,
//     required super.propagateErrorForUntouched,
//     required super.debounceInMs,
//   });

//   static const Key textFieldKey = Key('text-field');
//   static const Key focusOutFieldKey = Key('focus-out-text-field');

//   static final Finder textFieldFinder = find.byKey(textFieldKey);
//   static final Finder focusOutFieldFinder = find.byKey(focusOutFieldKey);

//   @override
//   State<ZFormTextFieldBinder<Enum>> createState() => _TestBinderState();
// }

// class _TestBinderState extends ZFormTextFieldBinderState<Enum, _TestBinder> {
//   @override
//   Widget builder(
//     BuildContext context,
//     RootFormController<Object> rootController,
//     FormController formController,
//     String? errorMessage,
//   ) => Column(
//     children: [
//       Text('Error message: ${errorMessage ?? 'NONE'}'),
//       const TextField(key: _TestBinder.focusOutFieldKey),
//       TextField(
//         key: _TestBinder.textFieldKey,
//         focusNode: focusNode,
//         controller: textEditingController,
//         onChanged: setRawValue,
//       ),
//     ],
//   );
// }

// void main() {
//   group('ZFormTextFieldBinder', () {
//     final binderTesterFinder = find.byType(_TestBinder);

//     const updateWidgetButtonKey = Key('update-widget-tree-button');
//     final updateWidgetTreeFinder = find.byKey(updateWidgetButtonKey); // TODO(zzu): debounce with rebuild etc?

//     Finder errorTextFinder(String errorMessage) => find.text('Error message: $errorMessage');

//     testWidgets('Error message is displayed onBlur', (tester) async {
//       await tester.pumpWidget(
//         AppWrapper(
//           zObject: _zObject,
//           updateWidgetButtonKey: updateWidgetButtonKey,
//           builder: (_, _) => const _TestBinder(
//             'name',
//             debounceInMs: null,
//             propagateErrorForUntouched: false,
//             initialValue: 'ZodArt',
//           ),
//         ),
//       );

//       // No error is displayed after initialization
//       expect(errorTextFinder('NONE'), findsOneWidget);

//       await tester.enterText(_TestBinder.textFieldFinder, 'too long');
//       await tester.pump();
//       await tester.tap(_TestBinder.focusOutFieldFinder);
//       await tester.pump();

//       expect(errorTextFinder('Expected maximum length of 6, but got 8.'), findsOneWidget);
//     });

//     testWidgets('No error message is displayed after initialization', (tester) async {
//       await tester.pumpWidget(
//         AppWrapper(
//           zObject: _zObject,
//           updateWidgetButtonKey: updateWidgetButtonKey,
//           builder: (_, _) => const _TestBinder(
//             'name',
//             debounceInMs: null,
//             propagateErrorForUntouched: false,
//             initialValue: 'too long',
//           ),
//         ),
//       );

//       // No error is displayed after initialization
//       expect(errorTextFinder('NONE'), findsOneWidget);
//     });
//   });
// }
