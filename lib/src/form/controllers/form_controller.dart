import 'package:zodart/zodart.dart';

import '../models/form_field_metadata.dart';
import '../models/form_fields.dart';

typedef FormValues = ({Map<ZPath, FormFieldMetadata<dynamic>> metadata, Map<String, dynamic> rawValue});

class FormController {
  factory FormController({
    required Map<String, dynamic> defaultValues,
    required ZPath path,
  }) {
    return FormController._(
      formFields: FormFields.init(defaultValues: defaultValues),
      path: path,
    );
  }

  FormController._({
    required FormFields formFields,
    required this.path,
  }) : _formFields = formFields;

  FormFields _formFields = FormFields.init();

  final children = <ZPathItem, FormController>{};

  final ZPath path;

  void subscribe(ZPathItem key, FormController controller) {
    children.addAll({key: controller});
  }

  FormValues materialize() {
    final metadata = <ZPath, FormFieldMetadata<dynamic>>{};
    final rawValues = <String, dynamic>{
      ..._formFields.rawValues,
    };

    for (final MapEntry(key: fieldName, value: fieldMetadata) in _formFields.metadata.entries) {
      final fieldPath = path.appendPathItem(
        ZPathItem.property(fieldName),
      );

      metadata[fieldPath] = fieldMetadata;
    }

    for (final MapEntry(:key, value: childController) in children.entries) {
      final child = childController.materialize();

      metadata.addAll(child.metadata);

      switch (key) {
        case ZIndex():
          throw StateError('Array forms are currently not supported!');
        case ZProperty(:final property):
          rawValues[property] = child.rawValue;
      }
    }

    return (
      metadata: metadata,
      rawValue: rawValues,
    );
  }

  void setRawValue(String fieldPath, dynamic val) {
    _formFields = _formFields.setRawValue(
      fieldPath,
      val,
    );
  }

  void setTouched(String fieldPath) {
    _formFields = _formFields.setTouched(fieldPath);
  }

  dynamic getRawValue(String fieldPath) {
    return _formFields.getRawValue(fieldPath);
  }

  FormFieldMetadata<dynamic> getMetadata(String fieldPath) {
    return _formFields.metadata[fieldPath]!;
  }

  void cancelSubscription(ZPathItem key) {
    children.remove(key);
  }
}
