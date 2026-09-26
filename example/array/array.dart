import 'package:flutter/material.dart';
import 'package:zodart/zodart.dart';
import 'package:zodart_form/src/form/ui/z_array_form.dart';
import 'package:zodart_form/zodart_form.dart';

part 'array.zodart.dart';
part 'array.zodart.type.dart';

// ---------------
// --- Schema ---
// ---------------

@ZodArt.generateNewClass(outputClassName: 'Project')
abstract class ProjectSchema {
  static final schema = (
    id: ZString(),
    users: ZArray(UserSchema.zObject),
  );

  static const z = _ProjectSchemaUtils();

  static final ZObject<Project> zObject = z.zObject;
}

@ZodArt.generateNewClass(outputClassName: 'User')
abstract class UserSchema {
  static final schema = (
    firstName: ZForm.string.min(1).max(10),
    lastName: ZForm.string.min(1).max(10),
  );

  static const z = _UserSchemaUtils();
  static final ZObject<User> zObject = z.zObject;
}

// ----------------
// --- UserForm ---
// ----------------

class UserForm extends StatelessWidget {
  const UserForm({super.key});

  /// Show a snack bar with validation result
  void showSnackBar(BuildContext context, ZRes<Project> parseResult) {
    final snackBar = parseResult.match(
      (_) => const SnackBar(content: Text('Validation Error'), backgroundColor: Colors.red),
      (project) => SnackBar(content: Text('Validation success: $project'), backgroundColor: Colors.green),
    );

    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(snackBar);
  }

  static const initialValues = [
    (firstName: 'Zod1', lastName: 'Art1'),
    (firstName: 'Zod1', lastName: 'Art1'),
  ];

  @override
  Widget build(BuildContext context) {
    return ZRootForm(
      zObject: ProjectSchema.zObject,
      builder: (context, controller) => Column(
        spacing: 20,
        children: [
          ZTextField(
            ProjectSchemaProps.id,
            decoration: const InputDecoration(
              labelText: 'Project ID',
            ),
          ),
          ZArrayForm(
            arrayFormKey: ProjectSchemaProps.users,
            initialValues: initialValues,
            addBuilder: (add) => ElevatedButton(
              onPressed: () => add((firstName: 'New', lastName: 'last')),
              child: const Text('Add'),
            ),
            builder: (remove, _, value) {
              return Column(
                children: [
                  ElevatedButton(
                    onPressed: remove,
                    child: const Text('REMOVE'),
                  ),
                  ZTextField(
                    UserSchemaProps.firstName,
                    initialValue: value?.firstName,
                    decoration: const InputDecoration(
                      labelText: 'First name',
                    ),
                  ),
                  ZTextField(
                    UserSchemaProps.lastName,
                    initialValue: value?.lastName,
                    decoration: const InputDecoration(
                      labelText: 'Last name',
                    ),
                  ),
                ],
              );
            },
          ),
          ElevatedButton(
            onPressed: () {
              final result = controller.submitForm();
              showSnackBar(context, result);
            },
            child: const Text('Submit'),
          ),
        ],
      ),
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
