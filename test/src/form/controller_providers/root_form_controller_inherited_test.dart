import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zodart/zodart.dart';
import 'package:zodart_form/src/form/controller_providers/root_form_controller_inherited.dart';
import 'package:zodart_form/src/form/debouncer.dart';
import 'package:zodart_form/src/form/form.dart';
import 'package:zodart_form/src/form/models/form_values.dart';

import '../../test_helpers.dart';

const _updateWidgetButtonKey = Key('update-widget-tree-button');

const _inheritedChildKey = Key('form-content');

/// Helper widget which rebuilds the Inherited widget on clicking the button
class _Updater extends StatefulWidget {
  const _Updater({required this.rootFormController, required this.child, required this.formController});

  final Widget child;

  final RootFormController rootFormController;

  final FormController formController;

  @override
  State<_Updater> createState() => _UpdaterState();
}

class _UpdaterState extends State<_Updater> {
  int count = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('count: $count'),
        ElevatedButton(
          key: _updateWidgetButtonKey,
          onPressed: () {
            setState(() {
              count++;
            });
          },
          child: RootFormControllerInherited(
            childController: widget.formController,
            rootController: widget.rootFormController,
            child: widget.child,
          ),
        ),
      ],
    );
  }
}

void main() {
  late RootFormController rootFormController;
  late FormController formController;

  setUp(() {
    formController = FormController(path: ZPath.empty());

    rootFormController = RootFormController(
      zObject: ZObject.withMapper({'id': ZString()}, fromJson: (val) => (id: val['id'])),
      fetchFormValues: () => expectType<FormValuesObject>(formController.materialize()),
      debouncer: Debouncer(),
    );
  });

  testWidgets('Controller is provided by the inherited widget', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: RootFormControllerInherited(
            rootController: rootFormController,
            childController: formController,
            child: const Placeholder(key: _inheritedChildKey),
          ),
        ),
      ),
    );

    expect(RootFormControllerInherited.of(tester.element(find.byKey(_inheritedChildKey))), rootFormController);
  });

  testWidgets('Controller is persisted between rebuilds', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: _Updater(
            formController: formController,
            rootFormController: rootFormController,
            child: const Placeholder(key: _inheritedChildKey),
          ),
        ),
      ),
    );

    await tester.tap(find.byKey(_updateWidgetButtonKey));

    await tester.pump();

    expect(RootFormControllerInherited.of(tester.element(find.byKey(_inheritedChildKey))), rootFormController);
  });

  testWidgets('Of method throws if the widget is not an ancestor of the caller', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Placeholder(key: _inheritedChildKey),
        ),
      ),
    );

    expect(
      () => RootFormControllerInherited.of(tester.element(find.byKey(_inheritedChildKey))),
      throwsA(isA<StateError>()),
    );
  });

  tearDown(() {
    rootFormController.dispose();
  });
}
