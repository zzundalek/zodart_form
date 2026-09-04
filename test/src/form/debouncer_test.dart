import 'package:flutter_test/flutter_test.dart';
import 'package:zodart_form/src/form/debouncer.dart';

void main() {
  group('Debouncer', () {
    late Debouncer debouncer;

    setUp(
      () {
        debouncer = Debouncer();
      },
    );

    test('Callback is executed after the delay', () async {
      var callbackExecuted = false;

      debouncer.set(() => callbackExecuted = true, debounceDelay: const Duration(milliseconds: 10));
      expect(callbackExecuted, isFalse);

      await Future<void>.delayed(const Duration(milliseconds: 15));
      expect(callbackExecuted, isTrue);
    });

    test('Calling set cancels the previous callback', () async {
      var callback1Executed = false;
      var callback2Executed = false;

      debouncer.set(() => callback1Executed = true, debounceDelay: const Duration(milliseconds: 10));
      expect(callback1Executed, isFalse);

      debouncer.set(() => callback2Executed = true, debounceDelay: const Duration(milliseconds: 10));
      await Future<void>.delayed(const Duration(milliseconds: 2));

      expect(callback1Executed, isFalse);
      expect(callback2Executed, isFalse);

      await Future<void>.delayed(const Duration(milliseconds: 20));

      expect(callback1Executed, isFalse);
      expect(callback2Executed, isTrue);
    });

    test('Callback removed by calling cancel', () async {
      var callbackExecuted = false;

      debouncer.set(() => callbackExecuted = true, debounceDelay: const Duration(milliseconds: 1));
      expect(callbackExecuted, isFalse);
      debouncer.cancel();

      await Future<void>.delayed(const Duration(milliseconds: 2));

      expect(callbackExecuted, isFalse);
    });

    test('Callback removed by calling dispose', () async {
      var callbackExecuted = false;

      debouncer.set(() => callbackExecuted = true, debounceDelay: const Duration(milliseconds: 1));
      expect(callbackExecuted, isFalse);
      debouncer.dispose();

      await Future<void>.delayed(const Duration(milliseconds: 2));

      expect(callbackExecuted, isFalse);
    });

    tearDown(() {
      debouncer.dispose();
    });
  });
}
