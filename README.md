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

## ZodArt usage

1. Add packages
1. Define a schema using [ZodArt](https://zodart.mergepanic.com/)
1. Create a form from the schema
1. Wire the form to the Flutter app

See the full [example](./example/main.dart).

### Add packages

Install [ZodArt](https://zodart.mergepanic.com/) and [build_runner](https://pub.dev/packages/build_runner) for schema definition and ZodArt Form for Flutter form creation.

```shell
flutter pub add zodart zodart_form
flutter pub add dev:build_runner
```

### Define a schema using ZodArt

To simplify the schema creation use the official [ZodArt Snippets extension for VS Code](https://marketplace.visualstudio.com/items?itemName=mergepanic.zodart-snippets).

1. Define the form schema
1. Change the `<FILE_NAME>` to match your file name
1. ⚠️ Run code generation `dart run build_runner build`

```dart
import 'package:zodart/zodart.dart';

part '<FILE_NAME>.zodart.dart';
part '<FILE_NAME>.zodart.type.dart';

// To reuse existing models (e.g. freezed) use @ZodArt.withExistingClass(outputClassType: User)
@ZodArt.generateNewClass(outputClassName: 'User')
abstract class UserSchema {
  static final schema = (
    firstName: ZString().trim().min(1).max(5),
    lastName: ZString().trim().min(1).max(5),
    email: ZString().trim().regex(r'^((?!\.)[\w\-_.]*[^.])(@\w+)(\.\w+(\.\w+)?[^.\W])$'),
  );

  static const z = _UserSchemaUtils();
  static final ZObject<User> zObject = z.zObject;
}
```

### Create a form from the schema

Create a `ZForm` passing the generated zObject `UserSchema.zObject`.

```dart
import 'package:zodart_form/zodart_form.dart';

class ZodArtForm extends StatelessWidget {
  const ZodArtForm({super.key});

  @override
  Widget build(BuildContext context) {
    return ZForm(
      zObject: UserSchema.zObject,
      defaultValues: const {
        UserSchemaProps.firstName: 'Zod',
        UserSchemaProps.lastName: 'Art',
        UserSchemaProps.email: '',
      },
      builder: (context, zFormController) => ListView(
        children: [
          ZTextFormField(
            labelText: 'First name',
            field: UserSchemaProps.firstName,
          ),
          ZTextFormField(
            labelText: 'Last name',
            field: UserSchemaProps.lastName,
          ),
          ZTextFormField(
            labelText: 'Email',
            field: UserSchemaProps.email,
          ),
          ElevatedButton(
            onPressed: zFormController.submitForm,
            child: const Text('Submit'),
          ),
        ],
      ),
    );
  }
}
```

### Wire the form into the app

```dart
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'ZodArt Demo',
      home: Scaffold(
        body: Center(
          child: ZodArtForm(),
        ),
      ),
    );
  }
}
```
