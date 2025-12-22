import 'dart:async';

import 'package:flutter/material.dart';
import 'package:zodart/zodart.dart';

import 'issue_message_evaluator.dart';
import 'issue_message_notifier.dart';
import 'z_form_fields.dart';

@visibleForTesting
/// A utility that delays execution of a callback until
/// after a specified duration has passed without being reset.
///
/// If [set] is called again before the delay expires,
/// the previous timer is cancelled.
class Debouncer {
  /// Creates and returns a new instance of [Debouncer].
  ///
  /// If [debounceDelay] is not provided, [defaultDelay] is used.
  Debouncer({this.debounceDelay = defaultDelay});

  /// Default debounce delay
  static const defaultDelay = Duration(milliseconds: 300);

  /// Debounce delay
  final Duration debounceDelay;
  Timer? _timer;

  /// Cancels the current debouncing timer and starts new debouncing timer for [callback]
  ///
  /// [callback] is called after [debounceDelay] elapses.
  void set(VoidCallback callback) {
    cancel();
    _timer = Timer(debounceDelay, callback);
  }

  /// Cancels the current debouncing timer
  void cancel() {
    _timer?.cancel();
  }
}

class ZFormController<T extends Object> {
  factory ZFormController({
    required ZObject<T> zObject,
    required Map<Enum, dynamic> defaultValues,
    Duration debounceDelay = Debouncer.defaultDelay,
  }) {
    return ZFormController._(
      zObject: zObject,
      formFields: ZFormFields.init(defaultValues: defaultValues),
      debouncer: Debouncer(debounceDelay: debounceDelay),
      issueMessageNotifier: IssueMessagesNotifier(const IssueMessageEvaluator()),
    );
  }

  /// Factory for testing purposes: allows injecting dependencies
  @visibleForTesting
  factory ZFormController.test({
    required ZObject<T> zObject,
    required ZFormFields formFields,
    required Debouncer debouncer,
    required IssueMessagesNotifier issueMessageNotifier,
  }) => ZFormController._(
    zObject: zObject,
    formFields: formFields,
    debouncer: debouncer,
    issueMessageNotifier: issueMessageNotifier,
  );

  ZFormController._({
    required this.zObject,
    required ZFormFields formFields,
    required Debouncer debouncer,
    required IssueMessagesNotifier issueMessageNotifier,
  }) : _submitCount = 0,
       _formFields = formFields,
       _parseRes = zObject.parse(formFields.rawValues),
       _debouncer = debouncer,
       _issueMessageNotifier = issueMessageNotifier;

  late final IssueMessagesNotifier _issueMessageNotifier;

  final Debouncer _debouncer;

  final ZObject<T> zObject;

  ZFormFields _formFields;

  ZRes<T> _parseRes;

  int _submitCount = 0;

  ValueNotifier<String?> watchIssueMessageFor(String fieldPath, {bool validateOnEveryChange = false}) =>
      _issueMessageNotifier.subscribe(fieldPath, validateOnEveryChange: validateOnEveryChange);

  void updateRawValue(String fieldPath, dynamic val) {
    _formFields = _formFields.setRawValue(
      fieldPath,
      val,
    );
    _debouncer.set(validateForm);
  }

  dynamic getRawValue(String fieldPath) => _formFields.getRawValue(fieldPath);

  ZRes<T> get parsedValue => _parseRes;

  void validateForm() {
    _debouncer.cancel();
    _parseRes = zObject.parse(_formFields.rawValues);
    _issueMessageNotifier.updateIssueMessages(
      getErrorMessage: parsedValue.getSummaryFor,
      isTouched: _formFields.isTouched,
      isDirty: _formFields.isDirty,
      submitCount: _submitCount,
    );
  }

  void submitForm() {
    _submitCount++;
    validateForm();
  }

  void setTouched(String fieldPath) {
    _formFields = _formFields.setTouched(fieldPath);
    validateForm();
  }

  void dispose() {
    _debouncer.cancel();
    _issueMessageNotifier.dispose();
  }
}
