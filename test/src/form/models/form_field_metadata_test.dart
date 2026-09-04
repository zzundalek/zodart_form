import 'package:test/test.dart';
import 'package:zodart_form/src/form/models/form_field_metadata.dart';

void main() {
  group('FormFieldMetadata', () {
    test('Init creates the instance with correct default values', () {
      const init = FormFieldMetadata.init(1);

      expect(init.dirty, isFalse);
      expect(init.touched, isFalse);
      expect(init.initialValue, 1);
    });

    test('SetTouched changes only the touched value', () {
      const init = FormFieldMetadata.init(1);
      final res = init.setTouched();

      expect(res.dirty, isFalse);
      expect(res.touched, isTrue);
      expect(res.initialValue, 1);
    });

    test('Update sets dirty to true if the value is different from the inital value', () {
      const init = FormFieldMetadata.init(1);
      final res = init.update(2);

      expect(res.dirty, isTrue);
      expect(res.touched, isFalse);
      expect(res.initialValue, 1);
    });

    test('Update sets dirty to false if the value is equal to the inital value', () {
      const init = FormFieldMetadata.init(1);
      final res = init.update(1);

      expect(res.dirty, isFalse);
      expect(res.touched, isFalse);
      expect(res.initialValue, 1);
    });
  });
}
