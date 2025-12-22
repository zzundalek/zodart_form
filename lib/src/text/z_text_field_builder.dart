import 'package:flutter/material.dart';

import '../form/z_form.dart';
import '../../zodart_form.dart';
import 'typedefs.dart';
import 'z_text_field_binder.dart';

class ZTextFieldBuilder extends StatefulWidget {
  const ZTextFieldBuilder({
    required this.fieldPath,
    required this.builder,
    this.validateOnEveryChange = false,
    super.key,
  });

  final String fieldPath;

  final Widget Function(BuildContext context, String? issueMessage, ZTextFormFieldConfig config) builder;

  final bool validateOnEveryChange;

  @override
  State<ZTextFieldBuilder> createState() => _ZTextFieldBuilderState();
}

class _ZTextFieldBuilderState<T extends Object> extends State<ZTextFieldBuilder> {
  TextFormFieldBinder<T>? _binder;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (_binder != null) return;

    final formController = ZForm.of<T>(context);

    _binder = TextFormFieldBinder(zFormController: formController, fieldPath: widget.fieldPath);
  }

  @override
  void dispose() {
    _binder?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final binder = _binder;
    return switch (binder) {
      null => const SizedBox(),
      TextFormFieldBinder<T>(:final zFormController, :final textEditingController, :final focusNode) =>
        ValueListenableBuilder(
          valueListenable: zFormController.watchIssueMessageFor(
            widget.fieldPath,
            validateOnEveryChange: widget.validateOnEveryChange,
          ),
          builder: (context, issueMessage, _) => widget.builder(context, issueMessage, (
            controller: textEditingController,
            focusNode: focusNode,
            onChanged: (String? val) => zFormController.updateRawValue(widget.fieldPath, val),
          )),
        ),
    };
  }
}
