import 'package:zodart/zodart.dart';

import '../models/form_field_metadata.dart';
import '../models/form_values.dart';
import 'controller.dart';
import 'form_controller.dart';

class ArrayFormController<T> implements Controller {
  factory ArrayFormController({
    required ZPath path,
    required List<T?> initalValues,
  }) {
    final childFormControllers = initalValues.indexed.map((initialValue) {
      final (index, _) = initialValue;

      return FormController(path: path.appendPathItem(ZPathItem.index(index)));
    }).toList();
    return ArrayFormController._(
      path: path,
      childFormControllers: childFormControllers,
      initialValues: initalValues,
    );
  }

  ArrayFormController._({
    required this.path,
    required List<FormController> childFormControllers,
    required List<T?> initialValues,
  }) : _childFormControllers = childFormControllers,
       _initialValues = initialValues;

  List<FormController> _childFormControllers;

  List<FormController> get childFormControllers => List.unmodifiable(_childFormControllers);

  List<T?> _initialValues;

  List<T?> get initialValues => List.unmodifiable(_initialValues);

  ZPath path;

  void add([T? value]) {
    final controllerPath = path.appendPathItem(ZPathItem.index(_childFormControllers.length));
    _childFormControllers = List.unmodifiable([..._childFormControllers, FormController(path: controllerPath)]);
    _initialValues = List.unmodifiable([..._initialValues, value]);
  }

  void remove(int index) {
    _childFormControllers = List.unmodifiable([
      ..._childFormControllers.sublist(0, index),
      ..._childFormControllers.sublist(index + 1),
    ]);
    _initialValues = List.unmodifiable([
      ..._initialValues.sublist(0, index),
      ..._initialValues.sublist(index + 1),
    ]);
    // Update path for all child controllers
    reconcilePath(path);
  }

  @override
  FormValues materialize() {
    final rawValues = <Map<String, dynamic>>[];
    final metadata = <ZPath, FormFieldMetadata<dynamic>>{};

    for (final childController in _childFormControllers) {
      final materializedResult = childController.materialize();

      if (materializedResult is! FormValuesObject) {
        throw StateError('Only nested forms can be included in array forms!');
      }

      metadata.addAll(materializedResult.metadata);
      rawValues.add(materializedResult.rawValue);
    }

    return FormValuesArray(
      metadata: metadata,
      rawValue: rawValues,
    );
  }

  @override
  void reconcilePath(ZPath newPath) {
    path = newPath;
    for (final (index, childController) in _childFormControllers.indexed) {
      childController.reconcilePath(path.appendPathItem(ZPathItem.index(index)));
    }
  }
}
