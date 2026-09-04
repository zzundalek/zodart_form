// // TODO(zzu): check this file
// import 'package:flutter/material.dart';
// import '../../../form/controllers/form_controller.dart';
// import '../../../form/controllers/root_form_controller.dart';
// import '../../binders/z_form_list_binder_old.dart';

// class ZTags<T extends Enum, S, V> extends ZFormListBinderOld<S, V> {
//   const ZTags(
//     super.fieldKey, {
//     required super.getId,
//     required super.values,
//     super.key,
//   });

//   ZTags.typed(
//     T fieldKey, {
//     required super.getId,
//     required super.values,
//     super.key,
//   }) : super(fieldKey.name);

//   @override
//   State<ZTags<T, S, V>> createState() => _ZFormListState();
// }

// class _ZFormListState<T extends Enum, S, V> extends ZFormListBinderState<S, V, ZTags<T, S, V>> {
//   final List<(String, String)> tags = [];

//   @override
//   Widget builder(
//     BuildContext context,
//     RootFormController<Object> rootController,
//     FormController formController,
//     String? errorMessage,
//   ) {
//     return Text(
//       errorMessage ?? '',
//       style: const TextStyle(color: Colors.red),
//     );
//   }
// }
