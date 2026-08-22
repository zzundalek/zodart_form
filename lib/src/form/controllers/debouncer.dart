import 'dart:async';

class Debouncer {
  /// Debounce delay
  Timer? _timer;

  void set(void Function() callback, {Duration debounceDelay = const Duration(milliseconds: 300)}) {
    cancel();
    _timer = Timer(debounceDelay, callback);
  }

  /// Cancels the current debouncing timer
  void cancel() {
    _timer?.cancel();
  }
}
