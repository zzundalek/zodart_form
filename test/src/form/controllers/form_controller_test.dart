// TODO(zzu): check this file

import 'package:test/test.dart';
import 'package:zodart/zodart.dart';
import 'package:zodart_form/src/form/controllers/controllers.dart';
import 'package:zodart_form/src/form/models/form_values.dart';

import '../../test_helpers.dart';

void main() {
  group('FormController', () {
    group('materialize - rawValue', () {
      test('Raw values are correctly returned for root form', () {
        final c =
            FormController(
                path: ZPath.empty(),
              )
              ..initValue('value', 'ZodArt')
              ..initValue('tags', ['form']);

        final res = c.materialize();

        final rawValue = expectType<FormValuesObject>(res).rawValue;

        expect(
          rawValue,
          equals(<String, dynamic>{
            'value': 'ZodArt',
            'tags': ['form'],
          }),
        );
      });

      test('Raw values are correctly returned with 1. level nesting', () {
        final c1 =
            FormController(
                path: ZPath.empty(),
              )
              ..initValue('value', 'ZodArt')
              ..initValue('tags', ['form'])
              ..initValue('child', null);

        const nestedFormPathItem = ZPathItem.property('child');
        const nestedFormPath = ZPath([nestedFormPathItem]);

        final c2 = FormController(
          path: nestedFormPath,
        )..initValue('value', '1.nesting');

        c1.subscribe(nestedFormPathItem, c2);

        final res = c1.materialize();

        final rawValue = expectType<FormValuesObject>(res).rawValue;

        expect(
          rawValue,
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
        final c1 =
            FormController(
                path: ZPath.empty(),
              )
              ..initValue('name', 'ZodArt')
              ..initValue('tags', ['form'])
              ..initValue('child', null);

        const nestedFormPathItem = ZPathItem.property('child');
        const nestedFormPath = ZPath([nestedFormPathItem]);

        final c2 =
            FormController(
                path: nestedFormPath,
              )
              ..initValue('name', '1. nest')
              ..initValue('child', null);

        c1.subscribe(nestedFormPathItem, c2);

        final c3 =
            FormController(
                path: nestedFormPath,
              )
              ..initValue('name', '2. nest')
              ..initValue('child', null);

        c2.subscribe(nestedFormPathItem, c3);

        final res = c1.materialize();

        final rawValue = expectType<FormValuesObject>(res).rawValue;

        expect(
          rawValue,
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
          path: ZPath.empty(),
        )..initValue('value', 'ZodArt');

        final metadata = c.materialize().metadata;
        final valueMetadata = metadata[ZPath.property('value')];

        expect(valueMetadata, isNotNull);
        expect(valueMetadata!.initialValue, equals('ZodArt'));
        expect(valueMetadata.dirty, isFalse);
        expect(valueMetadata.touched, isFalse);
      });

      test('Metadata are correctly updated when changing a value', () {
        final c =
            FormController(
                path: ZPath.empty(),
              )
              ..initValue('value', 'ZodArt')
              ..initValue('otherValue', 'INIT')
              ..setRawValue('value', 'NewZodArt');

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
        final c =
            FormController(
                path: ZPath.empty(),
              )
              ..initValue('value', 'ZodArt')
              ..initValue('otherValue', 'INIT')
              ..setRawValue('value', 'ZodArt');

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
        final c =
            FormController(
                path: ZPath.empty(),
              )
              ..initValue('value', 'ZodArt')
              ..initValue('otherValue', 'INIT')
              ..setTouched('value');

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

    test('materialize - unsupported path type', () {
      final c =
          FormController(
              path: ZPath.empty(),
            )
            ..initValue('value', 'ZodArt')
            ..initValue('nested', null);

      final c1 = FormController(
        path: c.path.appendPathItem(const ZPathItem.index(0)),
      )..initValue('value', 'Nested value');

      c.subscribe(const ZPathItem.index(0), c1);
      expect(c.materialize, throwsA(isA<StateError>()));
    });

    test('After cancelling the subscription data are not materialized from the subscriber', () {
      final c = FormController(
        path: ZPath.empty(),
      )..initValue('value', 'ZodArt');

      final c1 = FormController(
        path: c.path.appendPathItem(const ZPathItem.property('nested')),
      )..initValue('value', 'Nested value');

      const nestedFormPathItem = ZPathItem.property('nested');

      c.subscribe(nestedFormPathItem, c1);

      final res1 = c.materialize();

      final rawValue1 = expectType<FormValuesObject>(res1).rawValue;

      expect(
        rawValue1,
        equals({
          'value': 'ZodArt',
          'nested': {
            'value': 'Nested value',
          },
        }),
      );

      c.cancelSubscription(nestedFormPathItem);

      final res2 = c.materialize();

      final rawValue2 = expectType<FormValuesObject>(res2).rawValue;

      expect(
        rawValue2,
        equals({
          'value': 'ZodArt',
        }),
      );
    });
  });
}
