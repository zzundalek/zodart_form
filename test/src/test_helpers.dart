import 'package:flutter/material.dart';
import 'package:test/test.dart';
import 'package:zodart/zodart.dart';
import 'package:zodart_form/zodart_form.dart';

T expectType<T>(Object? actual) {
  expect(actual, isA<T>());
  return actual as T;
}

/// Helper widget which rebuilds the Inherited widget on clicking the button
class WidgetTreeUpdater extends StatefulWidget {
  /// Default constructor
  const WidgetTreeUpdater({required this.child, required this.buttonKey, super.key});

  final Widget child;

  final Key buttonKey;

  @override
  State<WidgetTreeUpdater> createState() => _WidgetTreeUpdaterState();
}

class _WidgetTreeUpdaterState extends State<WidgetTreeUpdater> {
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

class AppWrapper<T extends Object> extends StatelessWidget {
  /// Default constructor
  const AppWrapper({
    required this.zObject,
    required this.builder,
    required this.updateWidgetButtonKey,
    super.key,
  });

  final Key updateWidgetButtonKey;

  final ZObject<T> zObject;

  final Widget Function(BuildContext context, ZFormController controller) builder;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: WidgetTreeUpdater(
          buttonKey: updateWidgetButtonKey,
          child: ZRootForm(
            zObject: zObject,
            builder: builder,
          ),
        ),
      ),
    );
  }
}
