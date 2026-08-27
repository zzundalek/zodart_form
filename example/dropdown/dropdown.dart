import 'package:flutter/material.dart';
import 'package:zodart/zodart.dart';
import 'package:zodart_form/src/fields/ui/z_dropdown/z_dropdown.dart';
import 'package:zodart_form/src/form/ui/z_root_form.dart';

part 'dropdown.zodart.dart';
part 'dropdown.zodart.type.dart';

// ---------------
// --- Schemas ---
// ---------------

@ZodArt.generateNewClass(outputClassName: 'User')
abstract class UserSchema {
  static final schema = (
    userType: ZString(),
  );

  static const z = _UserSchemaUtils();
  static final ZObject<User> zObject = z.zObject;
}

// ----------------
// --- UserForm ---
// ----------------

class UserForm extends StatelessWidget {
  const UserForm({super.key});

  static const values = <(String, String)>[('Admin', 'admin'), ('Guest', 'guest')];

  @override
  Widget build(BuildContext context) {
    return ZRootForm.typed<UserSchemaProps, User>(
      defaultValues: {UserSchemaProps.userType: null},
      zObject: UserSchema.zObject,
      builder: (context, controller) {
        return Column(
          spacing: 10,
          children: [
            // ZDropdown(
            //   UserSchemaProps.userType.name,
            //   values: values,
            //   getId: (value) => value.$2,
            //   getLabel: (value) => value.$1,
            //   label: const Text('MyLabel'),
            // ),
            MyWidget(
              child: ZDropdown(
                UserSchemaProps.userType.name,
                values: values.where((_) => false).toList(),
                getId: (value) => value.$2,
                getLabel: (value) => value.$1,
                label: const Text('MyLabel'),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                controller.submitForm();
              },
              child: const Text('Submit'),
            ),
          ],
        );
      },
    );
  }
}

class MyWidget extends StatefulWidget {
  const MyWidget({required this.child, super.key});

  final Widget child;

  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  int counter = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(counter.toString()),
        ElevatedButton(
          onPressed: () {
            setState(() {
              counter++;
            });
          },
          child: const Text('Increase'),
        ),
        widget.child,
      ],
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
