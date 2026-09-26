import 'dart:async';

import 'package:test/test.dart';
import 'package:zodart_form/src/form/stream/state_stream.dart';

void main() {
  group('StateStream', () {
    late StateStream<int> stream;

    setUp(() {
      stream = StateStream(initialValue: 0);
    });

    test('Initial value is properly returned', () async {
      final res1 = <int>[];
      final res2 = <int>[];

      stream.listen(res1.add);
      await Future<void>.delayed(Duration.zero);
      expect(res1, equals([0]));

      stream.listen(res2.add);
      await Future<void>.delayed(Duration.zero);
      expect(res2, equals([0]));
    });

    test('Added value is updated for all listeners', () async {
      final res1 = <int>[];
      final res2 = <int>[];

      stream
        ..listen(res1.add)
        ..listen(res2.add)
        ..add(1);

      await Future<void>.delayed(Duration.zero);

      expect(res1, equals([0, 1]));
      expect(res1, equals([0, 1]));
    });

    test('Listener subscribed later obtains the newest value only', () async {
      final res1 = <int>[];
      final res2 = <int>[];

      stream
        ..listen(res1.add)
        ..add(1)
        ..listen(res2.add);

      await Future<void>.delayed(Duration.zero);

      expect(res1, equals([0, 1]));
      expect(res2, equals([1]));
    });

    test('Cancelling a subscription makes it stops receiving new data', () async {
      final res1 = <int>[];
      final res2 = <int>[];

      final listener1 = stream.listen(res1.add);
      final listener2 = stream.listen(res2.add);

      await Future<void>.delayed(Duration.zero);

      await listener1.cancel();

      stream.add(1);

      await Future<void>.delayed(Duration.zero);

      await listener2.cancel();

      expect(res1, equals([0]));
      expect(res2, equals([0, 1]));
    });

    test('Resuming a subscription makes it receiving latest value', () async {
      final res1 = <int>[];

      final listener1 = stream.listen(res1.add);

      await Future<void>.delayed(Duration.zero);

      listener1.pause();

      stream
        ..add(1)
        ..add(2);

      await Future<void>.delayed(Duration.zero);

      listener1.resume();

      await Future<void>.delayed(Duration.zero);

      stream.add(3);

      await Future<void>.delayed(Duration.zero);

      expect(res1, equals([0, 2, 3]));

      await listener1.cancel();
    });

    test('Listening to a closed stream throws', () {
      stream.close();

      expect(() => stream.listen((_) {}), throwsA(isA<StateError>()));
    });

    test('Adding a value to a closed stream throws', () {
      stream.close();

      expect(() => stream.add(1), throwsA(isA<StateError>()));
    });

    test('Latest cached value is properly returned', () {
      expect(stream.latestValue, 0);

      stream.add(1);

      expect(stream.latestValue, 1);
    });

    tearDown(() {
      stream.close();
    });
  });
}
