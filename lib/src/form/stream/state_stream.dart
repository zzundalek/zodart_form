import 'dart:async';

class StateStream<T> {
  StateStream({
    required T initVal,
  }) : _latestVal = initVal;

  T _latestVal;

  final Set<MultiStreamController<T>> _controllers = {};

  late final Stream<T> _stream = Stream<T>.multi(_onListen, isBroadcast: true);

  void _onListen(MultiStreamController<T> controller) {
    controller.add(_latestVal);
    _controllers.add(controller);

    controller
      ..onCancel = (() => _controllers.remove(controller))
      ..onPause = (() => _controllers.remove(controller))
      ..onResume = (() {
        controller.add(_latestVal);
        _controllers.add(controller);
      });
  }

  T get latestValue => _latestVal;

  void add(T val) {
    _latestVal = val;
    for (final controller in _controllers) {
      controller.addSync(val);
    }
  }

  void close() {
    for (final controller in _controllers) {
      controller.closeSync();
    }
    _controllers.clear();
  }

  // TODO(zzu): improve this to accept other stuff as well
  StreamSubscription<T> listen(void Function(T) onData) {
    return _stream.listen(onData);
  }
}
