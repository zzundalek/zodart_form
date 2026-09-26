import 'package:flutter/material.dart';

import '../../../form/controllers/form_controller.dart';
import '../../../form/controllers/root_form_controller.dart';
import '../../binders/z_form_multiselect_binder.dart';

typedef _CachedLabels<S> = ({Set<S> entries, Set<String> labels});

class ZChipsSelectorDecoration {
  const ZChipsSelectorDecoration({
    this.textFieldDecoration = const InputDecoration(
      hintText: 'Add',
      prefixIcon: Icon(Icons.add),
    ),
    this.errorTextStyle,
    this.chipsSpacing = 1,
    this.spacing = 1,
  });

  final double chipsSpacing;

  final double spacing;

  final InputDecoration textFieldDecoration;

  final TextStyle? errorTextStyle;
}

class ZChipsSelector<T extends Enum, S, V> extends ZFormMultiselectBinder<V> {
  ZChipsSelector(
    T fieldKey, {
    required Set<S> chipEntries,
    required this.getId,
    required this.getLabel,
    required this.chipBuilder,
    super.initialSelection,
    this.hideValidationErrors = false,
    this.decoration = const ZChipsSelectorDecoration(),
    this.label,
    super.key,
  }) : _entrySet = chipEntries,
       super(
         fieldKey.name,
         entries: chipEntries.map(getId).toSet(),
         errorPropagationType: .submitted,
       );

  final Widget? label;

  final V Function(S entry) getId;

  final String Function(S entry) getLabel;

  final Widget Function(BuildContext context, S entry, void Function() onDeleted) chipBuilder;

  final Set<S> _entrySet;

  final ZChipsSelectorDecoration decoration;

  final bool hideValidationErrors;

  S getEntryByLabel(String label) {
    return _entrySet.firstWhere((entry) => getLabel(entry) == label);
  }

  @override
  State<ZChipsSelector<T, S, V>> createState() => _ZChipsSelectorState();
}

class _ZChipsSelectorState<T extends Enum, S, V, W extends ZFormMultiselectBinder<V>>
    extends ZFormMultiselectBinderState<V, ZChipsSelector<T, S, V>> {
  final TextEditingController _controller = TextEditingController();

  final FocusNode _focusNode = FocusNode();

  late Set<S> selectedEntries;

  _CachedLabels<S>? _cachedSelectableLabels;

  @override
  void initState() {
    super.initState();
    final selectedIds = currentValue;
    selectedEntries = selectedIds != null
        ? widget._entrySet.where((entry) => selectedIds.contains(widget.getId(entry))).toSet()
        : {};
  }

  /// Memoized selectableLabels
  Set<String> get selectableLabels {
    final cached = _cachedSelectableLabels;
    if (cached != null && cached.entries == selectedEntries) {
      return cached.labels;
    }

    final labels = widget._entrySet.difference(selectedEntries).map(widget.getLabel).toSet();

    _cachedSelectableLabels = (
      entries: selectedEntries,
      labels: labels,
    );

    return labels;
  }

  List<Widget> constructChips(BuildContext context) {
    return selectedEntries
        .map((entry) => widget.chipBuilder(context, entry, () => removeEntry(widget.getLabel(entry))))
        .toList();
  }

  void addEntry(String label) {
    // Reset the autocomplete selected value
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _controller.clear();
      _focusNode.requestFocus();
    });

    final entry = widget.getEntryByLabel(label);

    setState(() {
      selectedEntries = Set.unmodifiable({...selectedEntries, entry});
    });
    add(widget.getId(entry));
  }

  void removeEntry(String label) {
    final entry = widget.getEntryByLabel(label);

    setState(() {
      selectedEntries = Set.unmodifiable({...selectedEntries}..remove(entry));
    });
    remove(widget.getId(entry));
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget builder(
    BuildContext context,
    RootFormController<Object> rootController,
    FormController formController,
    String? errorMessage,
  ) {
    return Column(
      crossAxisAlignment: .start,
      spacing: widget.decoration.spacing,
      children: [
        ?widget.label,
        Wrap(spacing: widget.decoration.chipsSpacing, children: constructChips(context)),
        Autocomplete(
          textEditingController: _controller,
          focusNode: _focusNode,
          fieldViewBuilder: (context, textEditingController, focusNode, onFieldSubmitted) {
            return TextFormField(
              focusNode: focusNode,
              controller: textEditingController,
              autocorrect: false,
              decoration: widget.decoration.textFieldDecoration,
              onFieldSubmitted: (_) => onFieldSubmitted(),
            );
          },
          optionsBuilder: (textEditingValue) {
            final searchLabel = textEditingValue.text.toLowerCase().trim();
            if (searchLabel.isEmpty) {
              return const Iterable<String>.empty();
            }

            return selectableLabels.where((label) => label.toLowerCase().contains(searchLabel));
          },
          onSelected: addEntry,
        ),
        if (!widget.hideValidationErrors && errorMessage != null)
          Text(
            errorMessage,
            style: widget.decoration.errorTextStyle ?? TextStyle(color: Theme.of(context).colorScheme.error),
          ),
      ],
    );
  }
}
