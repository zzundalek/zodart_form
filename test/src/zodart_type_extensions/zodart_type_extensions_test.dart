import 'package:test/test.dart';
import 'package:zodart_form/src/zodart_type_extensions/zodart_types_extensions.dart';

void main() {
  group('normalizeFormString', () {
    test('Empty string is converted to null', () {
      expect(normalizeFormString(''), isNull);
    });

    test('String containig only spaces is converted to null', () {
      expect(normalizeFormString('    '), isNull);
    });

    test('Leading / trailing spaces are removed', () {
      expect(normalizeFormString(' ZodArt is great. '), 'ZodArt is great.');
    });

    test('String without leading / trailing spaces is kept unchanged', () {
      expect(normalizeFormString('ZodArt is great.'), 'ZodArt is great.');
    });
  });

  group('normalizeFormStringPreParser', () {
    group('String', () {
      test('Empty string is converted to null', () {
        final res = normalizeFormStringPreParser('');

        expect(res.isSuccess, isTrue);
        expect(res.value, isNull);
      });

      test('String containig only spaces is converted to null', () {
        final res = normalizeFormStringPreParser('    ');

        expect(res.isSuccess, isTrue);
        expect(res.value, isNull);
      });

      test('Leading / trailing spaces are removed', () {
        final res = normalizeFormStringPreParser(' ZodArt is great. ');

        expect(res.isSuccess, isTrue);
        expect(res.value, 'ZodArt is great.');
      });

      test('String without leading / trailing spaces is kept unchanged', () {
        final res = normalizeFormStringPreParser('ZodArt is great.');

        expect(res.isSuccess, isTrue);
        expect(res.value, 'ZodArt is great.');
      });
    });
    group('int', () {
      test('Int value is kept unchanged', () {
        final res = normalizeFormStringPreParser(10);

        expect(res.isSuccess, isTrue);
        expect(res.value, 10);
      });
    });
    group('Null', () {
      test('Null value is kept unchanged', () {
        final res = normalizeFormStringPreParser(null);

        expect(res.isSuccess, isTrue);
        expect(res.value, isNull);
      });
    });
  });

  group('ZString', () {
    final zFormString = ZForm.string;
    group('Required', () {
      test('String containing only spaces results in error', () {
        final res = zFormString.parse('  ');
        expect(res.isError, isTrue);
      });
      test('String containing non empty string results in success, value is trimmed', () {
        final res = zFormString.parse(' ZodArt is great ');
        expect(res.isSuccess, isTrue);
        expect(res.value, 'ZodArt is great');
      });
    });
    group('Nullable', () {
      test('String containing only spaces results in success, value is null', () {
        final res = zFormString.nullable().parse('  ');
        expect(res.isSuccess, isTrue);
        expect(res.value, isNull);
      });

      test('String containing non empty string results in success, value is trimmed', () {
        final res = zFormString.parse(' ZodArt is great ');
        expect(res.isSuccess, isTrue);
        expect(res.value, 'ZodArt is great');
      });
    });
  });

  group('ZInt', () {
    final zFormInt = ZForm.int;
    group('Required', () {
      test('String containing only spaces results in error', () {
        final res = zFormInt.parse('  ');
        expect(res.isError, isTrue);
      });
      test('String containing non empty string results in success, value is converted', () {
        final res = zFormInt.parse(' 10 ');
        expect(res.isSuccess, isTrue);
        expect(res.value, 10);
      });
      test('String containing invalid int value results in error', () {
        final res = zFormInt.parse(' invalid value ');
        expect(res.isError, isTrue);
      });
    });
    group('Nullable', () {
      test('String containing only spaces results in success, value is null', () {
        final res = zFormInt.nullable().parse('  ');
        expect(res.isSuccess, isTrue);
        expect(res.value, isNull);
      });

      test('String containing non empty string results in success, value is converted', () {
        final res = zFormInt.parse(' 10 ');
        expect(res.isSuccess, isTrue);
        expect(res.value, 10);
      });
    });
  });

  group('ZDouble', () {
    final zFormDouble = ZForm.double;
    group('Required', () {
      test('String containing only spaces results in error', () {
        final res = zFormDouble.parse('  ');
        expect(res.isError, isTrue);
      });
      test('String containing non empty string results in success, value is converted', () {
        final res = zFormDouble.parse(' 10.1 ');
        expect(res.isSuccess, isTrue);
        expect(res.value, 10.1);
      });
      test('String containing invalid double value results in error', () {
        final res = zFormDouble.parse(' invalid value ');
        expect(res.isError, isTrue);
      });
    });
    group('Nullable', () {
      test('String containing only spaces results in success, value is null', () {
        final res = zFormDouble.nullable().parse('  ');
        expect(res.isSuccess, isTrue);
        expect(res.value, isNull);
      });

      test('String containing non empty string results in success, value is converted', () {
        final res = zFormDouble.parse(' 10.1 ');
        expect(res.isSuccess, isTrue);
        expect(res.value, 10.1);
      });
    });
  });

  group('ZDateTime', () {
    final zFormDateTime = ZForm.dateTime;
    group('Required', () {
      test('String containing only spaces results in error', () {
        final res = zFormDateTime.parse('  ');
        expect(res.isError, isTrue);
      });
      test('String containing non empty string results in success, value is converted', () {
        final res = zFormDateTime.parse(' 1970-01-01 ');
        expect(res.isSuccess, isTrue);
        expect(res.value, DateTime(1970));
      });
      test('String containing invalid double value results in error', () {
        final res = zFormDateTime.parse(' invalid value ');
        expect(res.isError, isTrue);
      });
    });
    group('Nullable', () {
      test('String containing only spaces results in success, value is null', () {
        final res = zFormDateTime.nullable().parse('  ');
        expect(res.isSuccess, isTrue);
        expect(res.value, isNull);
      });

      test('String containing non empty string results in success, value is converted', () {
        final res = zFormDateTime.parse(' 1970-01-01 ');
        expect(res.isSuccess, isTrue);
        expect(res.value, DateTime(1970));
      });
    });
  });
}
