import 'package:zodart/zodart.dart';

import '../models/form_values.dart';

/// Defines the common interface for controllers within a form hierarchy.
///
/// A controller manages its own path and provides access to a materialized
/// snapshot of the raw values and field metadata for itself and its children.
abstract interface class Controller {
  /// Returns a snapshot of raw values and fields metadata
  /// of this form and all its children in the form hierarchy.
  FormValues materialize();

  /// Updates the path to [newPath] for the controller
  /// and all its child controllers recursively
  void reconcilePath(ZPath newPath);
}
