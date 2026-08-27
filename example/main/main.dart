import 'package:flutter/material.dart';
import 'package:zodart/zodart.dart';
import 'package:zodart_form/src/fields/ui/z_text_field/z_text_field.dart';
import 'package:zodart_form/src/form/ui/z_root_form.dart';

part 'main.zodart.dart';
part 'main.zodart.type.dart';

// ---------------
// --- Schemas ---
// ---------------

final trimmedString = ZString().trim();

@ZodArt.generateNewClass(outputClassName: 'User')
abstract class UserSchema {
  static final schema = (
    id: trimmedString.min(1).max(10),
    name: trimmedString.min(1).max(10),
  );

  static const z = _UserSchemaUtils();
  static final ZObject<User> zObject = z.zObject;
}

// ----------------
// --- UserForm ---
// ----------------

class UserForm extends StatelessWidget {
  const UserForm({this.defaultValues = const {}, super.key});

  final Map<UserSchemaProps, dynamic> defaultValues;

  void showSnackBar(BuildContext context, ZRes<User> parseResult) {
    final snackBar = parseResult.match(
      (_) => const SnackBar(content: Text('Validation Error'), backgroundColor: Colors.red),
      (user) => SnackBar(content: Text('Validation success: $user'), backgroundColor: Colors.green),
    );

    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(snackBar);
  }

  @override
  Widget build(BuildContext context) {
    return ZRootForm.typed<UserSchemaProps, User>(
      defaultValues: defaultValues,
      zObject: UserSchema.zObject,
      builder: (context, controller) {
        return Column(
          spacing: 10,
          children: [
            ZTextField.simpleTyped(UserSchemaProps.id),
            ZTextField.simpleTyped(UserSchemaProps.name),
            ElevatedButton(
              onPressed: () {
                controller.submitForm();
                showSnackBar(context, controller.value);
              },
              child: const Text('Submit'),
            ),
          ],
        );
      },
    );
  }
}

// -----------
// --- App ---
// -----------

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  static const defaultValues = <UserSchemaProps, dynamic>{
    UserSchemaProps.id: '12345',
    UserSchemaProps.name: 'ZodArt Land',
  };

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'ZodArt Form Demo',
      home: Scaffold(
        body: SafeArea(
          child: Center(
            child: Padding(
              padding: EdgeInsets.all(25),
              child: UserForm(defaultValues: defaultValues),
            ),
          ),
        ),
      ),
    );
  }
}
