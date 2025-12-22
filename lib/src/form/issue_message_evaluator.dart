class IssueMessageEvaluator {
  const IssueMessageEvaluator();

  String? getMessage({
    required String? Function() getIssueMessage,
    required bool validateOnEveryChange,
    required int formSubmitCount,
    required bool isTouched,
    required bool isDirty,
  }) {
    final shouldDisplayError = formSubmitCount > 0 || isTouched || validateOnEveryChange && isDirty;
    return shouldDisplayError ? getIssueMessage() : null;
  }
}
