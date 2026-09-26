import 'package:test/test.dart';
import 'package:zodart_form/src/form/models/form_fields.dart';

void main() {
  group('FormFields', () {
    test('Init without default values creates the instance with empty maps', () {
      final res = FormFields.init();

      expect(res.rawValues, isEmpty);
      expect(res.metadata, isEmpty);
    });

    test('Init creates the instance with correct default values', () {
      final res = FormFields.init(defaultValues: {'count': 1});

      expect(res.rawValues, equals({'count': 1}));
      expect(res.metadata.containsKey('count'), isTrue);

      expect(res.isDirty('count'), isFalse);
      expect(res.isTouched('count'), isFalse);
      expect(res.metadata['count']?.initialValue, 1);
    });

    test('Set touched sets the metadata correctly for the field', () {
      final res = FormFields.init(defaultValues: {'count': 1, 'unchanged': 'val'}).setTouched('count');

      expect(res.rawValues, equals({'count': 1, 'unchanged': 'val'}));
      expect(res.metadata.containsKey('count'), isTrue);

      expect(res.isDirty('count'), isFalse);
      expect(res.isTouched('count'), isTrue);
      expect(res.metadata['count']?.initialValue, 1);

      // Unchanged field
      final unchangedMetadata = res.metadata['unchanged']!;

      expect(unchangedMetadata.dirty, isFalse);
      expect(unchangedMetadata.touched, isFalse);
      expect(unchangedMetadata.initialValue, 'val');
    });

    test('Set raw value sets the metadata correctly for the field - different from initial value', () {
      final res = FormFields.init(defaultValues: {'count': 1, 'unchanged': 'val'}).setRawValue('count', 2);

      expect(res.rawValues, equals({'count': 2, 'unchanged': 'val'}));
      expect(res.metadata.containsKey('count'), isTrue);

      expect(res.isDirty('count'), isTrue);
      expect(res.isTouched('count'), isFalse);
      expect(res.metadata['count']?.initialValue, 1);

      // Unchanged field
      final unchangedMetadata = res.metadata['unchanged']!;

      expect(unchangedMetadata.dirty, isFalse);
      expect(unchangedMetadata.touched, isFalse);
      expect(unchangedMetadata.initialValue, 'val');
    });

    test('Set raw value sets the metadata correctly for the field - same as the initial value', () {
      final res = FormFields.init(defaultValues: {'count': 1, 'unchanged': 'val'}).setRawValue('count', 1);

      expect(res.rawValues, equals({'count': 1, 'unchanged': 'val'}));
      expect(res.metadata.containsKey('count'), isTrue);

      expect(res.isDirty('count'), isFalse);
      expect(res.isTouched('count'), isFalse);
      expect(res.metadata['count']?.initialValue, 1);

      // Unchanged field
      final unchangedMetadata = res.metadata['unchanged']!;

      expect(unchangedMetadata.dirty, isFalse);
      expect(unchangedMetadata.touched, isFalse);
      expect(unchangedMetadata.initialValue, 'val');
    });

    test('Methods throw for non existing field', () {
      final res = FormFields.init();

      expect(() => res.setRawValue('dummy', 1), throwsA(isA<StateError>()));

      expect(() => res.getRawValue('dummy'), throwsA(isA<StateError>()));
      expect(() => res.getFieldMetadata('dummy'), throwsA(isA<StateError>()));

      expect(() => res.isDirty('dummy'), throwsA(isA<StateError>()));
      expect(() => res.isTouched('dummy'), throwsA(isA<StateError>()));
    });

    test('InitValue can be called without throwing', () {
      final res = FormFields.init().initValue('count', 1);

      expect(res.getRawValue('count'), 1);
    });

    test('RemoveVal removes the metatada and value leaving other fields untouched', () {
      final res = FormFields.init().initValue('count', 1).initValue('name', 'ZodArt').removeValue('count');

      expect(res.rawValues, equals({'name': 'ZodArt'}));
      expect(res.metadata.length, 1);
      expect(res.metadata['name'], isNotNull);
      expect(res.metadata['name']!.dirty, isFalse);
      expect(res.metadata['name']!.touched, isFalse);
      expect(res.metadata['name']!.initialValue, 'ZodArt');
    });
  });
}
