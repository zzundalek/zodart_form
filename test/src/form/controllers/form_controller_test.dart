import 'package:test/test.dart';
import 'package:zodart/zodart.dart';
import 'package:zodart_form/src/form/controllers/controllers.dart';

void main() {
  group('FormController', () {
    group('materialize - rawValue', () {
      test('Raw values are correctly returned for root form', () {
        final c = FormController(
          defaultValues: {
            'value': 'ZodArt',
            'tags': ['form'],
          },
          path: ZPath.empty(),
        );

        final res = c.materialize();

        expect(
          res.rawValue,
          equals(<String, dynamic>{
            'value': 'ZodArt',
            'tags': ['form'],
          }),
        );
      });

      test('Raw values are correctly returned with 1. level nesting', () {
        final c1 = FormController(
          defaultValues: {
            'value': 'ZodArt',
            'tags': ['form'],
            'child': null,
          },
          path: ZPath.empty(),
        );

        const nestedFormPathItem = ZPathItem.property('child');
        const nestedFormPath = ZPath([nestedFormPathItem]);

        final c2 = FormController(
          defaultValues: {
            'value': '1.nesting',
          },
          path: nestedFormPath,
        );

        c1.subscribe(nestedFormPathItem, c2);

        final res = c1.materialize();

        expect(
          res.rawValue,
          equals(<String, dynamic>{
            'value': 'ZodArt',
            'tags': ['form'],
            'child': {
              'value': '1.nesting',
            },
          }),
        );
      });

      test('Raw values are correctly returned with 2. level nesting', () {
        final c1 = FormController(
          defaultValues: {
            'name': 'ZodArt',
            'tags': ['form'],
            'child': null,
          },
          path: ZPath.empty(),
        );

        const nestedFormPathItem = ZPathItem.property('child');
        const nestedFormPath = ZPath([nestedFormPathItem]);

        final c2 = FormController(
          defaultValues: {
            'name': '1. nest',
            'child': null,
          },
          path: nestedFormPath,
        );

        c1.subscribe(nestedFormPathItem, c2);

        final c3 = FormController(
          defaultValues: {
            'name': '2. nest',
            'child': null,
          },
          path: nestedFormPath,
        );

        c2.subscribe(nestedFormPathItem, c3);

        final res = c1.materialize();

        expect(
          res.rawValue,
          equals(<String, dynamic>{
            'name': 'ZodArt',
            'tags': ['form'],
            'child': {
              'name': '1. nest',
              'child': {
                'name': '2. nest',
                'child': null,
              },
            },
          }),
        );
      });
    });

    group('materialize - metadata', () {
      test('Metadata are correctly set for default values', () {
        final c = FormController(
          defaultValues: {
            'value': 'ZodArt',
          },
          path: ZPath.empty(),
        );

        final metadata = c.materialize().metadata;
        final valueMetadata = metadata[ZPath.property('value')];

        expect(valueMetadata, isNotNull);
        expect(valueMetadata!.initialValue, equals('ZodArt'));
        expect(valueMetadata.dirty, isFalse);
        expect(valueMetadata.touched, isFalse);
      });

      test('Metadata are correctly updated when changing a value', () {
        final c = FormController(
          defaultValues: {
            'value': 'ZodArt',
            'otherValue': 'INIT',
          },
          path: ZPath.empty(),
        )..setRawValue('value', 'NewZodArt');

        final metadata = c.materialize().metadata;
        final valueMetadata = metadata[ZPath.property('value')];

        expect(valueMetadata, isNotNull);
        expect(valueMetadata!.initialValue, equals('ZodArt'));
        expect(valueMetadata.dirty, isTrue);
        expect(valueMetadata.touched, isFalse);

        final otherValueMetadata = metadata[ZPath.property('otherValue')];
        expect(otherValueMetadata, isNotNull);
        expect(otherValueMetadata!.initialValue, equals('INIT'));
        expect(otherValueMetadata.dirty, isFalse);
        expect(otherValueMetadata.touched, isFalse);
      });

      test('Metadata are correctly updated when changing a value to a same value as init', () {
        final c = FormController(
          defaultValues: {
            'value': 'ZodArt',
            'otherValue': 'INIT',
          },
          path: ZPath.empty(),
        )..setRawValue('value', 'ZodArt');

        final metadata = c.materialize().metadata;
        final valueMetadata = metadata[ZPath.property('value')];

        expect(valueMetadata, isNotNull);
        expect(valueMetadata!.initialValue, equals('ZodArt'));
        expect(valueMetadata.dirty, isFalse);
        expect(valueMetadata.touched, isFalse);

        final otherValueMetadata = metadata[ZPath.property('otherValue')];
        expect(otherValueMetadata, isNotNull);
        expect(otherValueMetadata!.initialValue, equals('INIT'));
        expect(otherValueMetadata.dirty, isFalse);
        expect(otherValueMetadata.touched, isFalse);
      });

      test('Metadata are correctly updated when touching a value', () {
        final c = FormController(
          defaultValues: {
            'value': 'ZodArt',
            'otherValue': 'INIT',
          },
          path: ZPath.empty(),
        )..setTouched('value');

        final metadata = c.materialize().metadata;
        final valueMetadata = metadata[ZPath.property('value')];

        expect(valueMetadata, isNotNull);
        expect(valueMetadata!.initialValue, equals('ZodArt'));
        expect(valueMetadata.dirty, isFalse);
        expect(valueMetadata.touched, isTrue);

        final otherValueMetadata = metadata[ZPath.property('otherValue')];
        expect(otherValueMetadata, isNotNull);
        expect(otherValueMetadata!.initialValue, equals('INIT'));
        expect(otherValueMetadata.dirty, isFalse);
        expect(otherValueMetadata.touched, isFalse);
      });
    });
  });
}
