[![License: MIT](https://img.shields.io/badge/license-MIT-green.svg?color=brightgreen)](LICENSE)
![GitHub open bugs](https://img.shields.io/github/issues-search/zzundalek/zodart_form?query=is%3Aissue%20label%3Abug%20is%3Aopen%20&logo=openbugbounty&logoColor=orange&label=bugs&color=brightgreen)
![GitHub next milestone details](https://img.shields.io/github/milestones/progress-percent/zzundalek/zodart_form/1?logo=rocket)
![GitHub last commit](https://img.shields.io/github/last-commit/zzundalek/zodart_form/develop?logo=GitHub)

## 🎯 Declarative form validation with ZodArt Form

ZodArt Form lets you build declarative, strongly-typed Flutter forms with schema-based validation,
powered by [ZodArt](https://zodart.mergepanic.com/) - reducing boilerplate and keeping validation logic in one place.

### ✨ Why ZodArt Form?

- Define validation once using a schema
- Get strongly-typed form fields
- Keep UI and validation in sync
- Easily test your validation schema

## Getting started

1. [Install dependencies](#install-dependencies)
1. [Define your schema](#define-your-schema)
1. [Create your form](#create-your-form)
1. [Add it to your app](#add-it-to-your-app)

See the full [example](./example/main.dart).

### Install dependencies

Install [ZodArt](https://zodart.mergepanic.com/) and [build_runner](https://pub.dev/packages/build_runner) for schema definition and ZodArt Form for Flutter form creation.

```shell
flutter pub add zodart zodart_form
flutter pub add dev:build_runner
```

### Define your schema

To simplify the schema creation use the official [ZodArt Snippets extension for VS Code](https://marketplace.visualstudio.com/items?itemName=mergepanic.zodart-snippets).

1. Define the form schema
1. Change the `<FILE_NAME>` to match your file name
1. ⚠️ Run code generation `dart run build_runner build`

```dart
import 'package:zodart/zodart.dart';
import 'package:zodart_form/zodart_form.dart';

part '<FILE_NAME>.zodart.dart';
part '<FILE_NAME>.zodart.type.dart';

// To reuse existing models (e.g. freezed) use @ZodArt.withExistingClass(outputClassType: User)
@ZodArt.generateNewClass(outputClassName: 'User')
abstract class UserSchema {
  static final schema = (
    firstName: ZForm.string.min(1).max(10),
    lastName: ZForm.string.min(1).max(10),
    email: ZForm.string.regex(r'^((?!\.)[\w\-_.]*[^.])(@\w+)(\.\w+(\.\w+)?[^.\W])$'),
  );

  static const z = _UserSchemaUtils();
  static final ZObject<User> zObject = z.zObject;
}
```

### Create your form

Create a `ZForm` passing the generated zObject `UserSchema.zObject`.

```dart
import 'package:zodart/zodart.dart';
import 'package:zodart_form/zodart_form.dart';

class UserForm extends StatelessWidget {
  const UserForm({super.key});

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
          ZTextField.simpleTyped(
            UserSchemaProps.firstName,
            labelText: 'First name',
            initialValue: 'Zod',
          ),
          ZTextField.simpleTyped(
            UserSchemaProps.lastName,
            labelText: 'Last name',
            initialValue: 'Art',
          ),
          ZTextField.simpleTyped(
            UserSchemaProps.email,
            labelText: 'Email',
            initialValue: 'zodart@zodart.com',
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
```

### Add it to your app

```dart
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
```
