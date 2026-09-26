import 'dart:async';

/// A utility for delaying the execution of a callback until a specified
/// duration has elapsed without another call to [set].
///
/// Each call to [set] cancels the previously scheduled callback and starts
/// a new timer. This is useful for debouncing frequently triggered operations,
/// such as text input or search requests.
class Debouncer {
  /// The timer used to schedule the debounced callback.
  Timer? _timer;

  /// Schedules [callback] to be executed after [debounceDelay].
  ///
  /// If a callback was previously scheduled, it is cancelled before the new
  /// callback is scheduled.
  ///
  /// The default debounce delay is 300 milliseconds.
  void set(
    void Function() callback, {
    Duration debounceDelay = const Duration(milliseconds: 300),
  }) {
    cancel();
    _timer = Timer(debounceDelay, callback);
  }

  /// Cancels the currently scheduled callback, if any.
  ///
  /// Does nothing if no callback is currently scheduled.
  void cancel() {
    _timer?.cancel();
    _timer = null;
  }

  /// Disposes the Debouncer instance
  void dispose() {
    _timer?.cancel();
  }
}
