import 'package:flutter/widgets.dart';
import 'package:zodart/zodart.dart';

import '../controller_providers/form_controller_inherited.dart';
import '../controller_providers/root_form_controller_inherited.dart';
import '../controllers/debouncer.dart';
import '../controllers/form_controller.dart';
import '../controllers/root_form_controller.dart';

typedef ZRootFormChildrenBuilder<T extends Object> =
    Widget Function(BuildContext context, RootFormController<T> controller);

class ZRootForm<T extends Object> extends StatefulWidget {
  const ZRootForm({
    required this.builder,
    required this.zObject,
    required this.defaultValues,
    super.key,
  });

  static ZRootForm<S> typed<T extends Enum, S extends Object>({
    required ZRootFormChildrenBuilder<S> builder,
    required ZObject<S> zObject,
    required Map<T, dynamic> defaultValues,
    Key? key,
  }) {
    final defaultValuesWithStringKey = {
      for (final MapEntry(:key, :value) in defaultValues.entries) key.name: value,
    };

    return ZRootForm<S>(
      builder: builder,
      zObject: zObject,
      defaultValues: defaultValuesWithStringKey,
      key: key,
    );
  }

  final Map<String, dynamic> defaultValues;
  final ZObject<T> zObject;
  final ZRootFormChildrenBuilder<T> builder;

  @override
  State<ZRootForm> createState() => _ZRootFormState<T>();
}

class _ZRootFormState<T extends Object> extends State<ZRootForm<T>> {
  late RootFormController<T> _rootController;
  late FormController _childController;

  FormValues _materialize() => _childController.materialize();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    _childController = FormController(defaultValues: widget.defaultValues, path: ZPath.empty());

    _rootController = RootFormController<T>(
      zObject: widget.zObject,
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
        child: widget.builder(context, _rootController),
      ),
    );
  }
}
