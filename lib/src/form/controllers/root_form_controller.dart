import 'package:zodart/zodart.dart';

import '../stream/state_stream.dart';
import 'debouncer.dart';
import 'form_controller.dart';

class RootFormController<T extends Object> {
  RootFormController({
    required ZObject<T> zObject,
    required FormValues Function() fetchFormValues,
    required Debouncer debouncer,
  }) : _fetchFormValues = fetchFormValues,
       _debouncer = debouncer,
       _zObject = zObject;

  final ZObject<T> _zObject;

  final FormValues Function() _fetchFormValues;

  final Debouncer _debouncer;

  late FormValues _cachedFormValues = _fetchFormValues();

  late final parsedResStream = StateStream<ZRes<T>>(initVal: _zObject.parse(_cachedFormValues));

  int _submitCount = 0;

  int get submitCount => _submitCount;

  void validateForm({int? debounceInMs}) {
    if (debounceInMs != null) {
      _debouncer.set(validateForm, debounceDelay: Duration(milliseconds: debounceInMs));
      return;
    }
    _debouncer.cancel();
    _cachedFormValues = _fetchFormValues();
    parsedResStream.add(_zObject.parse(_cachedFormValues.rawValue));
  }

  ZRes<T> get value => parsedResStream.latestValue;

  void submitForm() {
    _submitCount++;
    validateForm();
  }

  void dispose() {
    parsedResStream.close();
  }
}
