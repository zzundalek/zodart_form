// import 'package:flutter/material.dart';
// import 'package:zodart/zodart.dart';
// import 'package:zodart_form/src/fields/ui/z_tags/z_tags.dart';
// import 'package:zodart_form/src/fields/ui/z_text_field/z_text_field.dart';
// import 'package:zodart_form/src/form/ui/z_nested_form.dart';
// import 'package:zodart_form/src/form/ui/z_root_form.dart';

// part 'tags.zodart.dart';
// part 'tags.zodart.type.dart';

// // ---------------
// // --- Schemas ---
// // ---------------

// @ZodArt.generateNewClass(outputClassName: 'User')
// abstract class UserSchema {
//   static final schema = (
//     id: ZString().min(1).max(5),
//     name: ZString().min(1).max(10),
//   );

//   static const z = _UserSchemaUtils();
//   static final ZObject<User> zObject = z.zObject;
// }


// // -------------------
// // --- FormExample ---
// // -------------------

// class RootFormExample extends StatelessWidget {
//   const RootFormExample({super.key});

  

//   @override
//   Widget build(BuildContext context) {
//     ZRootForm.typed<OrderSchemaProps, Order>(
//             defaultValues: {
//               OrderSchemaProps.id: 'orderId',
//               OrderSchemaProps.tags: const <String>[],
//             },
//             zObject: OrderSchema.zObject,
//             builder: (context, controller) {
//               return Column(
//                 children: [
//                   // ZTextField.typed(fieldKey: OrderSchemaProps.id),
//                   const Tags(),
//                   ZTextField.typed(OrderSchemaProps.id),
//                   ZNestedForm.typed<PersonSchemaProps>(
//                     nestedFormKey: OrderSchemaProps.person,
//                     defaultValues: {PersonSchemaProps.name: 'ZodArt Land'},
//                     child: Column(
//                       children: [
//                         ZTextField.typed(PersonSchemaProps.name),
//                         ElevatedButton(
//                           onPressed: () {
//                             controller.submitForm();
//                             print(
//                               controller.value.match(
//                                 (error) => error.localizedSummary,
//                                 (val) => val.toString(),
//                               ),
//                             );
//                           },
//                           child: const Text('Submit!'),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               );
//             },;;
//   }
// }

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'ZodArt Demo',
//       home: Scaffold(
//         body: Center(
//           child: RootFormExample(),
//           ),
//         ),
//     );
//   }
// }

// class Tags extends StatefulWidget {
//   const Tags({super.key});

//   @override
//   State<Tags> createState() => _TagsState();
// }

// class _TagsState extends State<Tags> {
//   List<(String, String)> values = [];

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         ...values.map((val) => Text(val.$2)),
//         Row(
//           children: [
//             ElevatedButton(
//               onPressed: () {
//                 setState(() {
//                   values = [
//                     ...values,
//                     (DateTime.now().millisecondsSinceEpoch.toString(), 'Val ${DateTime.now().millisecondsSinceEpoch}'),
//                   ];
//                 });
//               },
//               child: const Text('Add'),
//             ),
//             ElevatedButton(
//               onPressed: () {
//                 setState(() {
//                   values = [];
//                 });
//               },
//               child: const Text('Clear'),
//             ),
//             ZTags(OrderSchemaProps.tags.name, getId: (val) => val.$1, values: values),
//           ],
//         ),
//       ],
//     );
//   }
// }
