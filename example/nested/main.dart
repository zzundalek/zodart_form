import 'package:flutter/material.dart';
import 'package:zodart/zodart.dart';
import 'package:zodart_form/zodart_form.dart';

part 'main.zodart.dart';
part 'main.zodart.type.dart';

// ---------------
// --- Schemas ---
// ---------------

@ZodArt.generateNewClass(outputClassName: 'User')
abstract class UserSchema {
  static final schema = (
    id: ZForm.string.min(1).max(10),
    name: ZForm.string.min(1).max(10),
    department: DepartmentSchema.zObject,
  );

  static const z = _UserSchemaUtils();
  static final ZObject<User> zObject = z.zObject;
}

@ZodArt.generateNewClass(outputClassName: 'Department')
abstract class DepartmentSchema {
  static final schema = (
    name: ZForm.string,
  );

  static const z = _DepartmentSchemaUtils();
  static final ZObject<Department> zObject = z.zObject;
}

// ----------------
// --- UserForm ---
// ----------------

class UserForm extends StatelessWidget {
  const UserForm({super.key});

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
    return ZRootForm(
      zObject: UserSchema.zObject,
      builder: (context, controller) {
        return Column(
          spacing: 10,
          children: [
            ZTextField(
              UserSchemaProps.id,
              initialValue: 'ZodArt',
            ),
            ZTextField(
              UserSchemaProps.name,
              initialValue: 'ZodArt is great!',
            ),
            ZNestedForm(
              nestedFormKey: 'department',
              child: Column(
                children: [
                  ZTextField(
                    DepartmentSchemaProps.name,
                    initialValue: 'Dep',
                  ),
                ],
              ),
            ),
            ElevatedButton(
              onPressed: () {
                final result = controller.submitForm();
                showSnackBar(context, result);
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

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'ZodArt Form Demo',
      home: Scaffold(
        body: SafeArea(
          child: Center(
            child: Padding(
              padding: EdgeInsets.all(25),
              child: UserForm(),
            ),
          ),
        ),
      ),
    );
  }
}
