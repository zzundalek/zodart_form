import 'package:flutter/material.dart';

import 'issue_message_evaluator.dart';

/// Subscriber for an issue message
typedef IssueSubscriber = ({
  ValueNotifier<String?> notifier,
  bool validateOnEveryChange,
});

class IssueMessagesNotifier {
  IssueMessagesNotifier(this.issueMessageEvaluator) : _subscribers = {};

  final Map<String, List<IssueSubscriber>> _subscribers;

  final IssueMessageEvaluator issueMessageEvaluator;

  /// Subscribes for a issue message for [fieldPath]
  ///
  /// Returns a [ValueNotifier] which notifies on every issue message for that field
  ValueNotifier<String?> subscribe(String fieldPath, {required bool validateOnEveryChange}) {
    final notifier = ValueNotifier<String?>(null);

    _subscribers
        .putIfAbsent(
          fieldPath,
          () => [],
        )
        .add((notifier: notifier, validateOnEveryChange: validateOnEveryChange));

    return notifier;
  }

  /// Notifies all subscribers of issue m messages chages.
  ///
  /// Uses [getErrorMessage] to obtain an error message for a `fieldPath`
  void updateIssueMessages({
    required String? Function(String fieldPath) getErrorMessage,
    required bool Function(String fieldPath) isTouched,
    required bool Function(String fieldPath) isDirty,
    required int submitCount,
  }) {
    for (final MapEntry(key: fieldPath, value: subscribers) in _subscribers.entries) {
      for (final subscriber in subscribers) {
        final issueMessage = issueMessageEvaluator.getMessage(
          getIssueMessage: () => getErrorMessage(fieldPath),
          validateOnEveryChange: subscriber.validateOnEveryChange,
          formSubmitCount: submitCount,
          isTouched: isTouched(fieldPath),
          isDirty: isDirty(fieldPath),
        );

        _notifySubscriberWith(issueMessage)(subscriber);
      }
    }
  }

  /// Safely disposes all subscribers
  void dispose() {
    _subscribers.values.expand((e) => e).forEach(_disposeSubscriber);
    _subscribers.clear();
  }

  /// Disposes a [subscriber]
  void _disposeSubscriber(IssueSubscriber subscriber) {
    subscriber.notifier.dispose();
  }

  void Function(IssueSubscriber) _notifySubscriberWith(String? val) => (IssueSubscriber subscriber) {
    subscriber.notifier.value = val;
  };
}
