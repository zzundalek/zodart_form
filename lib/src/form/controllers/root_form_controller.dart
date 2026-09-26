import 'package:zodart/zodart.dart';

import '../debouncer.dart';
import '../form.dart';
import '../models/form_values.dart';
import '../stream/state_stream.dart';

/// Controls form state, validation, and submission for a root form.
class RootFormController<T extends Object> implements ZFormController<T> {
  /// Creates a root form controller.
  ///
  /// [zObject] is used to validate and parse the form values.
  ///
  /// [fetchFormValues] retrieves the current raw values and metadata from the form.
  ///
  /// [debouncer] is used to optionally delay form validation.
  RootFormController({
    required ZObject<T> zObject,
    required FormValuesObject Function() fetchFormValues,
    required Debouncer debouncer,
  }) : _fetchFormValues = fetchFormValues,
       _debouncer = debouncer,
       _zObject = zObject;

  final ZObject<T> _zObject;

  final FormValuesObject Function() _fetchFormValues;

  final Debouncer _debouncer;

  late FormValuesObject _cachedFormValues = _fetchFormValues();

  /// Stream providing the latest parsed result
  late final parsedResStream = StateStream<ZRes<T>>(initialValue: _zObject.parse(_cachedFormValues));

  int _submitCount = 0;

  @override
  int get submitCount => _submitCount;

  @override
  void validateForm({int? debounceInMs}) {
    if (debounceInMs != null) {
      _debouncer.set(validateForm, debounceDelay: Duration(milliseconds: debounceInMs));
      return;
    }
    _debouncer.cancel();
    _cachedFormValues = _fetchFormValues();
    parsedResStream.add(_zObject.parse(_cachedFormValues.rawValue));
  }

  @override
  ZRes<T> get value => parsedResStream.latestValue;

  @override
  ZRes<T> submitForm() {
    _submitCount++;
    validateForm();
    return value;
  }

  /// Safely disposes the instance
  void dispose() {
    parsedResStream.close();
    _debouncer.dispose();
  }
}
