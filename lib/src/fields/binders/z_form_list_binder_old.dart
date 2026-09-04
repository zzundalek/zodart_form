// // TODO(zzu): check this file
// import 'package:collection/collection.dart';
// import 'package:flutter/material.dart';

// import 'z_form_base_binder.dart';

// abstract class ZFormListBinderOld<T, S> extends ZFormBaseBinder<List<T>> {
//   const ZFormListBinderOld(
//     super.fieldKey, {
//     required this.values,
//     required this.getId,
//     super.key,
//   }) : super(propagateErrorOnDirty: true);

//   final List<S> values;
//   final T Function(S value) getId;

//   @override
//   State<ZFormListBinderOld<T, S>> createState();
// }

// abstract class ZFormListBinderState<T, S, W extends ZFormListBinderOld<T, S>>
//     extends ZFormBasedBinderState<List<T>, W> {
//   @override
//   void didUpdateWidget(covariant W oldWidget) {
//     super.didUpdateWidget(oldWidget);
//     if (!oldWidget.values.equals(widget.values)) {
//       final ids = widget.values.map(widget.getId).toList();
//       setRawValue(ids);
//       rootController.validateForm();
//     }
//   }
// }
