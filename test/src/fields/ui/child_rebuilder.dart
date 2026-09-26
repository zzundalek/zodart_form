import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

class ChildRebuilder extends StatefulWidget {
  const ChildRebuilder({required this.child}) : super(key: childRebuilderRebuildKey);

  static const childRebuilderRebuildKey = Key('child-rebuilder');

  static final childRebuilderRebuildFinder = find.byKey(childRebuilderRebuildKey);

  final Widget child;

  @override
  State<ChildRebuilder> createState() => ChildRebuilderState();
}

class ChildRebuilderState extends State<ChildRebuilder> {
  int counter = 0;

  void rebuild() {
    setState(() {
      counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}
