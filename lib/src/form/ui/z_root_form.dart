import 'package:flutter/widgets.dart';
import 'package:zodart/zodart.dart';

import '../controller_providers/form_controller_inherited.dart';
import '../controller_providers/root_form_controller_inherited.dart';
import '../debouncer.dart';
import '../form.dart';
import '../models/form_values.dart';

/// Builds the widget tree contained within a [ZRootForm].
///
/// The [controller] provides access to the form's root-level operations,
/// such as validation and submission.
typedef ZRootFormChildrenBuilder<T extends Object> =
    Widget Function(BuildContext context, ZFormController<T> controller);

/// Provides the root form controller and form state to the widget subtree.
///
/// A [ZRootForm] connects a [ZObject] schema with a [ZFormController],
/// allowing the form to materialize its field values and validate or submit
/// them against the schema.
///
/// The controllers are created once for the lifetime of this widget's [State]
/// and are preserved when the widget rebuilds.
class ZRootForm<T extends Object> extends StatefulWidget {
  /// Creates a root form.
  const ZRootForm({
    required Widget Function(BuildContext, ZFormController<T>) builder,
    required ZObject<T> zObject,
    super.key,
  }) : _builder = builder,
       _zObject = zObject;

  /// The schema used to validate and materialize the form's values.
  final ZObject<T> _zObject;

  /// Builds the contents of the form.
  ///
  /// The builder receives the [ZRootForm] controller, which can be used to
  /// perform root-level form operations.
  final ZRootFormChildrenBuilder<T> _builder;

  @override
  State<ZRootForm> createState() => _ZRootFormState<T>();
}

class _ZRootFormState<T extends Object> extends State<ZRootForm<T>> {
  /// Controls root-level form operations such as validation and submission.
  late final RootFormController<T> _rootController;

  /// Stores the values belonging to the root form.
  ///
  /// This controller is also exposed to descendants through
  /// [FormControllerInherited].
  late final FormController _childController;

  /// Materializes the current form state into [FormValuesObject].
  ///
  /// The root controller uses this callback when it needs to validate or
  /// submit the current form data.
  FormValuesObject _materialize() {
    final res = _childController.materialize();
    if (res is! FormValuesObject) {
      throw StateError('Root form must return a map not a list!');
    }
    return res;
  }

  @override
  void initState() {
    super.initState();
    _childController = FormController(path: ZPath.empty());

    _rootController = RootFormController<T>(
      zObject: widget._zObject,
      fetchFormValues: _materialize,
      debouncer: Debouncer(),
    );
  }

  @override
  void dispose() {
    _rootController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RootFormControllerInherited(
      rootController: _rootController,
      childController: _childController,
      child: FormControllerInherited(
        controller: _childController,
        child: widget._builder(context, _rootController),
      ),
    );
  }
}
