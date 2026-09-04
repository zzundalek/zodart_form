import 'dart:async';

/// A broadcast stream that stores and emits its latest value.
///
/// New listeners immediately receive the latest value. When a subscription is
/// paused, intermediate values are skipped and the latest value is emitted
/// when the subscription resumes.
class StateStream<T> {
  /// Opens the stream, adding the [initialValue].
  StateStream({
    required T initialValue,
  }) : _latestVal = initialValue;

  T _latestVal;

  bool _isClosed = false;

  /// Contains a set of active / paused controllers
  Set<MultiStreamController<T>> _allControllers = const {};

  Iterable<MultiStreamController<T>> get _activeControllers {
    return _allControllers.where((c) => !c.isPaused);
  }

  late final Stream<T> _stream = Stream<T>.multi(_onListen, isBroadcast: true);

  void _onListen(MultiStreamController<T> controller) {
    _allControllers = {..._allControllers, controller};
    controller
      ..onPause = null
      ..onCancel = () {
        // Removes the controller from the set
        _allControllers = _allControllers.where((c) => c != controller).toSet();
      }
      ..onResume = (() {
        // Returns the latest value to the listener
        controller.addSync(_latestVal);
      })
      // Add the latest value to the new listener
      ..addSync(_latestVal);
  }

  /// Returns the latest value
  T get latestValue => _latestVal;

  /// Adds a [val] to the stream
  void add(T val) {
    if (_isClosed) {
      throw StateError('Failed to add value to the stream. Stream is closed!');
    }
    _latestVal = val;
    for (final controller in _activeControllers) {
      controller.addSync(val);
    }
  }

  /// Closes the stream
  void close() {
    if (_isClosed) return;

    _isClosed = true;

    for (final controller in _allControllers) {
      // Disables the onCancel callback and closes the controller
      controller
        ..onCancel = null
        ..closeSync();
    }

    _allControllers = {};
  }

  /// Subscribes to the stream.
  ///
  /// The current [latestValue] is emitted immediately to the new subscriber.
  StreamSubscription<T> listen(void Function(T) onData) {
    if (_isClosed) {
      throw StateError('Failed to listen to the stream. Stream is closed!');
    }
    return _stream.listen(onData);
  }
}
