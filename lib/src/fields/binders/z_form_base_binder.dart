import 'dart:async';

import 'package:flutter/material.dart';
import 'package:zodart/zodart.dart';

import '../../form/controller_providers/form_controller_inherited.dart';
import '../../form/controller_providers/root_form_controller_inherited.dart';
import '../../form/controllers/form_controller.dart';
import '../../form/controllers/root_form_controller.dart';

abstract class ZFormBaseBinder<T> extends StatefulWidget {
  const ZFormBaseBinder(this.fieldKey, {required this.propagateErrorOnDirty, super.key});

  final String fieldKey;
  final bool propagateErrorOnDirty;

  @override
  State<ZFormBaseBinder<T>> createState();
}

abstract class ZFormBasedBinderState<T, W extends ZFormBaseBinder<T>> extends State<W> {
  Widget builder(
    BuildContext context,
    RootFormController rootController,
    FormController formController,
    String? errorMessage,
  );
  late RootFormController rootController;
  late FormController controller;
  late ZPath path;
  StreamSubscription<ZRes<dynamic>>? _parseResSubscription;

  String? errorMessage;

  void setRawValue(T val) {
    controller.setRawValue(widget.fieldKey, val);
  }

  void setTouched() {
    controller.setTouched(widget.fieldKey);
  }

  T getRawValue() {
    return controller.getRawValue(widget.fieldKey) as T;
  }

  void _updateIssueText(ZRes<dynamic> parseRes) {
    final metadata = controller.getMetadata(widget.fieldKey);
    final shouldPropageteIssueMessage =
        rootController.submitCount > 0 || metadata.touched || widget.propagateErrorOnDirty && metadata.dirty;

    if (!shouldPropageteIssueMessage) {
      return;
    }

    final newText = parseRes.getSummaryFor(path.pathStr ?? '');

    if (errorMessage != newText) {
      setState(() {
        errorMessage = newText;
      });
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final rootInheritedWidget = context.dependOnInheritedWidgetOfExactType<RootFormControllerInherited>();
    // TODO(zzu): Fix the error
    if (rootInheritedWidget == null) {
      throw StateError('Root form has not been found! Make sure that the field is a descendant of a root form.');
    }

    final parentInheritedWidget = context.dependOnInheritedWidgetOfExactType<FormControllerInherited>();
    // TODO(zzu): Fix the error
    if (parentInheritedWidget == null) {
      throw StateError('Parent form has not been found! Make sure that the field has a parent form.');
    }

    rootController = rootInheritedWidget.rootController;
    controller = parentInheritedWidget.controller;
    path = controller.path.appendPathItem(ZPathItem.property(widget.fieldKey));
    unawaited(_parseResSubscription?.cancel());
    _parseResSubscription = rootController.parsedResStream.listen(_updateIssueText);
  }

  @override
  void dispose() {
    unawaited(_parseResSubscription?.cancel());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => builder(context, rootController, controller, errorMessage);
}
