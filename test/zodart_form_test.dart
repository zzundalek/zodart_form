import 'package:flutter_test/flutter_test.dart';
import 'package:zodart/zodart.dart';

import 'package:zodart_form/zodart_form.dart';

enum E { id }

void main() {
  final zObj = ZObject.withMapper({'id': ZString()}, fromJson: (raw) => (id: raw['id'] as String));
  late ZFormController<({String id})> c;

  setUp(() {
    c = ZFormController(zObject: zObj, defaultValues: {E.id: ''});
  });

  test('TODO', () {
    c.updateRawValue(E.id.name, 'newValue');
    expect(c.getRawValue(E.id.name), 'newValue');
  });

  tearDown(() {
    c.dispose();
  });
}
