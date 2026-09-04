// Mostly forwarding Flutter DropdownMenu parameters
// ignore_for_file: public_member_api_docs

part of 'z_dropdown_menu.dart';

/// Standard dropdown menu bound to the typed [fieldKey].
///
/// This is the recommended way to handle common dropdown selection use cases.
/// It exposes the configuration options provided by Flutter's [DropdownMenu]
/// while keeping the selected value and validation state managed by the form.
///
/// The validation error is managed internally and is passed to
/// [DropdownMenu.errorText].
///
/// For rare cases requiring more granular control over the dropdown's visual
/// representation, use the [ZDropdownMenuCustom] class instead.
final class ZDropdownMenuSimple<T extends Enum, S> extends ZDropdownMenu<T, S> {
  /// Creates a standard dropdown menu bound to the typed [fieldKey].
  ///
  /// The [dropdownMenuEntries] define the options available for selection.
  ///
  /// The initial selected value can be provided through [initialSelection].
  /// The remaining parameters configure the underlying Flutter
  /// [DropdownMenu].
  ZDropdownMenuSimple(
    T fieldKey, {
    // Dropdown menu properties
    required bool? enabled,
    required this.width,
    required this.menuHeight,
    required this.leadingIcon,
    required this.trailingIcon,
    required bool? showTrailingIcon,
    required this.trailingIconFocusNode,
    required this.label,
    required this.hintText,
    required this.helperText,
    required this.selectedTrailingIcon,
    required bool? enableFilter,
    required bool? enableSearch,
    required this.keyboardType,
    required this.textStyle,
    required TextAlign? textAlign,
    required this.inputDecorationTheme,
    required this.decorationBuilder,
    required this.menuStyle,
    required this.requestFocusOnTap,
    required bool? selectOnly,
    required this.expandedInsets,
    required this.filterCallback,
    required this.searchCallback,
    required this.alignmentOffset,
    required this.inputFormatters,
    required DropdownMenuCloseBehavior? closeBehavior,
    required int? maxLines,
    required this.textInputAction,
    required this.cursorHeight,
    required this.menuController,
    required EdgeInsets? scrollPadding,
    // super properties
    required super.dropdownMenuEntries,
    super.initialSelection,
    super.key,
  }) : enabled = enabled ?? true,
       showTrailingIcon = showTrailingIcon ?? true,
       enableFilter = enableFilter ?? false,
       enableSearch = enableSearch ?? true,
       textAlign = textAlign ?? TextAlign.start,
       selectOnly = selectOnly ?? false,
       closeBehavior = closeBehavior ?? DropdownMenuCloseBehavior.all,
       maxLines = maxLines ?? 1,
       scrollPadding = scrollPadding ?? const EdgeInsets.all(20),
       super._(
         fieldKey.name,
       );

  final bool enabled;
  final double? width;
  final double? menuHeight;
  final Widget? leadingIcon;
  final Widget? trailingIcon;
  final bool showTrailingIcon;
  final FocusNode? trailingIconFocusNode;
  final Widget? label;
  final String? hintText;
  final String? helperText;
  final Widget? selectedTrailingIcon;
  final bool enableFilter;
  final bool enableSearch;
  final TextInputType? keyboardType;
  final TextStyle? textStyle;
  final TextAlign textAlign;
  final Object? inputDecorationTheme;
  final DropdownMenuDecorationBuilder? decorationBuilder;
  final MenuStyle? menuStyle;
  final bool? requestFocusOnTap;
  final bool selectOnly;
  final EdgeInsetsGeometry? expandedInsets;
  final FilterCallback<S>? filterCallback;
  final SearchCallback<S>? searchCallback;
  final Offset? alignmentOffset;
  final List<TextInputFormatter>? inputFormatters;
  final DropdownMenuCloseBehavior closeBehavior;
  final int maxLines;
  final TextInputAction? textInputAction;
  final double? cursorHeight;
  final MenuController? menuController;
  final EdgeInsets scrollPadding;

  @override
  State<ZDropdownMenu<T, S>> createState() => _ZDropdownMenuSimpleState();
}

class _ZDropdownMenuSimpleState<T extends Enum, S> extends ZFormDropdownBinderState<S, ZDropdownMenuSimple<T, S>> {
  @override
  Widget builder(
    BuildContext context,
    RootFormController<Object> rootController,
    FormController formController,
    String? errorMessage,
  ) => DropdownMenu<S>(
    // Binder properties
    dropdownMenuEntries: widget.dropdownMenuEntries,
    onSelected: setRawValue,
    initialSelection: widget.initialValue,
    errorText: errorMessage,
    // Dropdown properties
    enabled: widget.enabled,
    width: widget.width,
    menuHeight: widget.menuHeight,
    leadingIcon: widget.leadingIcon,
    trailingIcon: widget.trailingIcon,
    showTrailingIcon: widget.showTrailingIcon,
    trailingIconFocusNode: widget.trailingIconFocusNode,
    label: widget.label,
    hintText: widget.hintText,
    helperText: widget.helperText,
    selectedTrailingIcon: widget.selectedTrailingIcon,
    enableFilter: widget.enableFilter,
    enableSearch: widget.enableSearch,
    keyboardType: widget.keyboardType,
    textStyle: widget.textStyle,
    textAlign: widget.textAlign,
    inputDecorationTheme: widget.inputDecorationTheme,
    decorationBuilder: widget.decorationBuilder,
    menuStyle: widget.menuStyle,
    requestFocusOnTap: widget.requestFocusOnTap,
    selectOnly: widget.selectOnly,
    expandedInsets: widget.expandedInsets,
    filterCallback: widget.filterCallback,
    searchCallback: widget.searchCallback,
    alignmentOffset: widget.alignmentOffset,
    inputFormatters: widget.inputFormatters,
    closeBehavior: widget.closeBehavior,
    maxLines: widget.maxLines,
    textInputAction: widget.textInputAction,
    cursorHeight: widget.cursorHeight,
    menuController: widget.menuController,
    scrollPadding: widget.scrollPadding,
  );
}
