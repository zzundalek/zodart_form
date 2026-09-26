enum ErrorPropagationType {
  /// Never propagate the error
  never,

  /// Propagate the error for dirty fields
  dirty,

  /// Propagate the error for touched fields
  touched,

  /// Propagate the error after the form has been submitted
  submitted,

  /// Always propagate the error regardles of the field state
  // TODO need EXTRA form validation!
  always,
}

// TODO dirty vs touched need to be clarified
