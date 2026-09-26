// import 'package:flutter/material.dart';
// import 'package:zodart_form/zodart_form.dart';

// // -----------------------
// // --- CustomTextField ---
// // -----------------------

// class CustomTextField<T extends Enum> extends StatelessWidget {
//   const CustomTextField(this.fieldName, {super.key});

//   final T fieldName;

//   @override
//   Widget build(BuildContext context) {
//     return ZTextField.customTyped(
//       fieldName,
//       builder: (context, errorMessage, onChanged, {textEditingController, focusNode}) {
//         return TextFormField(
//           onChanged: onChanged,
//           controller: textEditingController,
//           decoration: InputDecoration(
//             errorText: errorMessage,
//           ),
//           focusNode: focusNode,
//         );
//       },
//     );
//   }
// }
