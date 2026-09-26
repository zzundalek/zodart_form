import 'dart:async';

import 'package:flutter/material.dart';
import 'package:zodart/zodart.dart';

import '../../form/controller_providers/form_controller_inherited.dart';
import '../../form/controller_providers/root_form_controller_inherited.dart';
import '../../form/controllers/form_controller.dart';
import '../../form/controllers/root_form_controller.dart';
import '../../form/models/error_propagation_type.dart';

/// Base class for form item binders.
///
/// A binder connects a form item identified by [fieldKey] with its
/// corresponding form controller state and handles propagation of validation
/// errors to the item widget.
abstract class ZFormBaseBinder<T> extends StatefulWidget {
  /// Creates a form item binder for [fieldKey].
  const ZFormBaseBinder(this.fieldKey, {required this.errorPropagationType, super.key});

  /// Field key
  final String fieldKey;

  /// Alows controlling when the error will be displayed
  final ErrorPropagationType errorPropagationType;
}

/// Base state class for [ZFormBaseBinder].
abstract class ZFormBasedBinderState<T, W extends ZFormBaseBinder<T>> extends State<W> {
  /// Builds the widget representing the form item.
  ///
  /// The [context] is the item's build context, [rootController] provides
  /// access to the root form state, [formController] provides access to the
  /// item's form state, and [errorMessage] contains the current validation
  /// error message, if any.
  Widget builder(
    BuildContext context,
    RootFormController rootController,
    FormController formController,
    String? errorMessage,
  );

  /// Root form controller
  late RootFormController rootController;

  /// Form controller
  late FormController _controller;

  /// The whole path to the item
  ZPath get path => _controller.path.appendPathItem(ZPathItem.property(widget.fieldKey));

  /// Form validation result subscription
  StreamSubscription<ZRes<dynamic>>? _parseResSubscription;

  /// Error message for this item
  String? errorMessage;

  /// Sets a new value for this item
  void setRawValue(T val) {
    _controller.setRawValue(widget.fieldKey, val);
  }

  /// Sets a new initial value for this item
  void initValue(T? val) {
    _controller.initValue(widget.fieldKey, val);
  }

  /// Sets a new initial value for this item with already changed value
  void initDirtyValue(T? val) {
    _controller.initValue(widget.fieldKey, val, dirty: true, touched: true);
  }

  /// Sets touched for this item
  void setTouched() {
    _controller.setTouched(widget.fieldKey);
  }

  /// Removes this field from controller
  void removeField() {
    _controller.removeField(widget.fieldKey);
  }

  /// Returns a raw value for this item
  ///
  /// Throws if the value is of an unexpected type
  T? getRawValue() {
    final rawValue = _controller.getRawValue(widget.fieldKey);
    return switch (rawValue) {
      final T val => val,
      null => null,
      _ => throw StateError('Invalid data type! Expected $T or Null, but got ${rawValue.runtimeType}.'),
    };
  }

  /// Updates the displayed validation error based on the latest parse result.
  ///
  /// An error is only shown when the field should expose validation feedback:
  /// after the form has been submitted, after the field has been touched, or
  /// when error propagation for untouched but dirty fields is enabled.
  ///
  /// Does nothing when the field should remain silent or when the error message
  /// has not changed.
  void _updateIssueText(ZRes<dynamic> parseRes) {
    final isSubmitted = rootController.submitCount >= 1;
    final metadata = _controller.getMetadata(widget.fieldKey);

    final shouldPropagateIssueMessage = switch (widget.errorPropagationType) {
      ErrorPropagationType.never => false,
      ErrorPropagationType.dirty => metadata.dirty || metadata.touched || isSubmitted,
      ErrorPropagationType.touched => metadata.touched || isSubmitted,
      ErrorPropagationType.submitted => isSubmitted,
      ErrorPropagationType.always => true,
    };

    if (!shouldPropagateIssueMessage) {
      return;
    }

    final newErrorMessage = parseRes.getSummaryForRawPath(path);

    if (errorMessage != newErrorMessage) {
      setState(() {
        errorMessage = newErrorMessage;
      });
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    rootController = RootFormControllerInherited.of(context);
    _controller = FormControllerInherited.of(context);

    unawaited(_parseResSubscription?.cancel());
    _parseResSubscription = rootController.parsedResStream.listen(_updateIssueText);
  }

  @override
  void dispose() {
    unawaited(_parseResSubscription?.cancel());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => builder(context, rootController, _controller, errorMessage);
}
