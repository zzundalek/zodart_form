import 'package:zodart/zodart.dart';

import '../models/form_field_metadata.dart';
import '../models/form_fields.dart';
import '../models/form_values.dart';
import 'controller.dart';

/// Controls the state and values of a form and its child form controllers.
///
/// A [FormController] manages field values and metadata, such as whether
/// a field is dirty or touched. Controllers can also be nested to represent
/// child forms.
///
/// Use [materialize] to obtain a snapshot of the complete form state,
/// including the state of all registered child controllers.
class FormController implements Controller {
  /// Creates a form controller with the given [path].
  ///
  /// [path] identifies the location of this controller within the form
  /// hierarchy.
  FormController({
    required ZPath path,
  }) : this._(
         path: path,
         formFields: FormFields.init(),
       );

  FormController._({
    required FormFields formFields,
    required this.path,
  }) : _formFields = formFields;

  FormFields _formFields = FormFields.init();

  final _childFormControllers = <ZPathItem, Controller>{};

  /// The controller full path
  ZPath path;

  @override
  void reconcilePath(ZPath newPath) {
    path = newPath;
    for (final childController in _childFormControllers.values) {
      childController.reconcilePath(newPath);
    }
  }

  @override
  FormValues materialize() {
    final metadata = <ZPath, FormFieldMetadata<dynamic>>{};
    final rawValues = <String, dynamic>{..._formFields.rawValues};

    // Adds all metadata for this form in the result metadata map.
    for (final MapEntry(key: fieldName, value: fieldMetadata) in _formFields.metadata.entries) {
      final fieldPath = path.appendPathItem(ZPathItem.property(fieldName));

      metadata[fieldPath] = fieldMetadata;
    }

    // Agregates snapshots from all form controllers recursively
    for (final MapEntry(key: pathItem, value: childController) in _childFormControllers.entries) {
      final childFormSnapshot = childController.materialize();

      metadata.addAll(childFormSnapshot.metadata);

      if (pathItem is! ZProperty) {
        throw StateError('Invalid ZPath! Only ZProperty can be used for controller path!');
      }

      switch (childFormSnapshot) {
        case FormValuesObject():
          rawValues[pathItem.property] = childFormSnapshot.rawValue;
        case FormValuesArray():
          rawValues[pathItem.property] = childFormSnapshot.rawValue;
      }
    }

    return FormValuesObject(
      metadata: metadata,
      rawValue: rawValues,
    );
  }

  /// Sets a new value for [fieldName] and updates its metadata
  void setRawValue(String fieldName, dynamic val) {
    _formFields = _formFields.setRawValue(
      fieldName,
      val,
    );
  }

  /// Sets init value for the field and updates its metadata
  void initValue(String fieldName, dynamic val, {bool dirty = false, bool touched = false}) {
    _formFields = _formFields.initValue(fieldName, val, dirty: dirty, touched: touched);
  }

  /// Sets touched metadata flag to true for [fieldName]
  void setTouched(String fieldName) {
    _formFields = _formFields.setTouched(fieldName);
  }

  /// Removes completely metadata and value for [fieldName]
  void removeField(String fieldName) {
    _formFields = _formFields.removeValue(fieldName);
  }

  /// Returns a raw value for a field specified by [fieldName]
  dynamic getRawValue(String fieldName) {
    return _formFields.getRawValue(fieldName);
  }

  /// Returns a metadata for a field specified by [fieldName]
  FormFieldMetadata<dynamic> getMetadata(String fieldName) {
    return _formFields.getFieldMetadata(fieldName);
  }

  /// Registers a child [controller] under the given [key].
  ///
  /// The controller can later be removed using [cancelSubscription].
  void subscribe(ZPathItem key, Controller controller) {
    _childFormControllers.addAll({key: controller});
  }

  /// Removes the child form controller registered under [key].
  void cancelSubscription(ZPathItem key) {
    _childFormControllers.remove(key);
  }
}
