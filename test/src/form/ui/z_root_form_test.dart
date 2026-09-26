import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zodart/zodart.dart';
import 'package:zodart_form/src/form/controller_providers/form_controller_inherited.dart';
import 'package:zodart_form/src/form/controller_providers/root_form_controller_inherited.dart';
import 'package:zodart_form/src/form/form.dart';

final _zObject = ZObject.withMapper({'count': ZInt()}, fromJson: (val) => (count: val['count']));

/// Helper widget which rebuilds the Inherited widget on clicking the button
class _WidgetTreeUpdater extends StatefulWidget {
  const _WidgetTreeUpdater({required this.child, required this.buttonKey});

  final Widget child;

  final Key buttonKey;

  @override
  State<_WidgetTreeUpdater> createState() => _WidgetTreeUpdaterState();
}

class _WidgetTreeUpdaterState extends State<_WidgetTreeUpdater> {
  int count = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('count: $count'),
        ElevatedButton(
          key: widget.buttonKey,
          onPressed: () {
            setState(() {
              count++;
            });
          },
          child: widget.child,
        ),
      ],
    );
  }
}

void main() {
  testWidgets('Root form controller is persisted between rebuilds and returns same result', (tester) async {
    const updateWidgetButtonKey = Key('update-widget-tree-button');

    const formContentKey = Key('form-content');

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: _WidgetTreeUpdater(
            buttonKey: updateWidgetButtonKey,
            child: ZRootForm(
              zObject: _zObject,
              builder: (context, controller) {
                return const Placeholder(key: formContentKey);
              },
            ),
          ),
        ),
      ),
    );

    FormControllerInherited.of(tester.element(find.byKey(formContentKey))).initValue('count', 7);

    await tester.pump();

    final rootControllerBeforeUpdate = RootFormControllerInherited.of(tester.element(find.byKey(formContentKey)));
    final resBeforeUpdate = rootControllerBeforeUpdate.submitForm();

    expect(resBeforeUpdate.isSuccess, isTrue);
    expect(resBeforeUpdate.value, equals((count: 7)));

    await tester.tap(find.byKey(updateWidgetButtonKey));

    await tester.pump();

    final rootControllerAfterUpdate = RootFormControllerInherited.of(tester.element(find.byKey(formContentKey)));

    final resAfterUpdate = rootControllerAfterUpdate.submitForm();

    expect(rootControllerBeforeUpdate, rootControllerAfterUpdate);
    expect(resAfterUpdate.isSuccess, isTrue);
    expect(resAfterUpdate.value, equals((count: 7)));
  });
}
