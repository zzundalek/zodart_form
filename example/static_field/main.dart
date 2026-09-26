import 'package:flutter/material.dart';
import 'package:zodart/zodart.dart';
import 'package:zodart_form/zodart_form.dart';

part 'main.zodart.dart';
part 'main.zodart.type.dart';

// ---------------
// --- Schema ---
// ---------------

@ZodArt.generateNewClass(outputClassName: 'User')
abstract class UserSchema {
  static final schema = (
    id: ZString().min(3),
    firstName: ZForm.string.min(1).max(10),
    lastName: ZForm.string.min(1).max(10),
    email: ZForm.string.regex(r'^((?!\.)[\w\-_.]*[^.])(@\w+)(\.\w+(\.\w+)?[^.\W])$'),
  );

  static const z = _UserSchemaUtils();
  static final ZObject<User> zObject = z.zObject;
}

// ----------------
// --- UserForm ---
// ----------------

class StateUpdater extends StatefulWidget {
  const StateUpdater({super.key});

  @override
  State<StateUpdater> createState() => _StateUpdaterState();
}

class _StateUpdaterState extends State<StateUpdater> {
  String id = '1';

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ElevatedButton(
          onPressed: () {
            setState(() {
              id = '${id}1';
            });
          },
          child: const Text('Update'),
        ),
        UserForm(id: id),
      ],
    );
  }
}

class UserForm extends StatelessWidget {
  const UserForm({required this.id, super.key});

  final String id;

  /// Show a snack bar with validation result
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
      builder: (context, controller) => Column(
        spacing: 20,
        children: [
          ZStaticField(
            UserSchemaProps.id,
            value: id,
          ),
          ZTextField(
            UserSchemaProps.firstName,
            initialValue: 'ZodArt',
            decoration: const InputDecoration(
              labelText: 'First name',
            ),
          ),
          ZTextField(
            UserSchemaProps.lastName,
            initialValue: 'Art',
            decoration: const InputDecoration(
              labelText: 'Last name',
            ),
          ),
          ZTextField(
            UserSchemaProps.email,
            initialValue: 'zodart@zodart.com',
            decoration: const InputDecoration(
              labelText: 'Email',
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
              child: StateUpdater(),
            ),
          ),
        ),
      ),
    );
  }
}
