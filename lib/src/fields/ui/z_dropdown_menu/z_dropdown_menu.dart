import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../form/controllers/form_controller.dart';
import '../../../form/controllers/root_form_controller.dart';
import '../../binders/z_form_dropdown_binder.dart';

part 'z_dropdown_menu_custom.dart';
part 'z_dropdown_menu_simple.dart';

/// Builds the widget used to render a custom [ZDropdownMenu].
///
/// The [errorMessage] is the validation error currently exposed by the form
/// lifecycle. The [onSelected] callback must be called whenever the selected
/// value changes.
///
/// The [T] type represents the type of values available in the dropdown.
typedef ZDropdownMenuBuilder<T> =
    Widget Function(
      BuildContext context,
      String? errorMessage,
      void Function(T?) onSelected,
    );

/// Base class for typed dropdown menus bound to a ZodArt form field.
///
/// A [ZDropdownMenu] connects a typed enum field key to the form controller
/// and manages value and validation state.
///
/// Use [ZDropdownMenu.new] for a standard Flutter [DropdownMenu], or
/// [ZDropdownMenu.custom] when a custom dropdown widget or rendering is
/// required.
///
/// The [T] type represents the generated enum containing the schema's field
/// keys, while [S] represents the type of values available in the dropdown.
///
/// The consumer is responsible for ensuring that the current selected value,
/// when non-null, is present in [dropdownMenuEntries].
sealed class ZDropdownMenu<T extends Enum, S> extends ZFormDropdownBinder<S> {
  /// Creates a standard dropdown menu bound to the typed [fieldKey].
  ///
  /// This is the recommended constructor for common dropdown selection use
  /// cases. It exposes the configuration options provided by Flutter's
  /// [DropdownMenu] while keeping the selected value and validation state
  /// managed by the form.
  ///
  /// The [dropdownMenuEntries] define the available options, and
  /// [initialSelection] optionally specifies the initially selected value.
  ///
  /// Validation errors are managed internally and passed to the underlying
  /// [DropdownMenu] through its `errorText` property.
  ///
  /// For rare cases requiring more granular control over the rendered
  /// dropdown, use the [ZDropdownMenu.custom] constructor instead.
  factory ZDropdownMenu(
    T fieldKey, {
    required List<DropdownMenuEntry<S>> dropdownMenuEntries,
    S? initialSelection,
    // Dropdown menu properties
    bool? enabled,
    double? width,
    double? menuHeight,
    Widget? leadingIcon,
    Widget? trailingIcon,
    bool? showTrailingIcon,
    FocusNode? trailingIconFocusNode,
    Widget? label,
    String? hintText,
    String? helperText,
    Widget? selectedTrailingIcon,
    bool? enableFilter,
    bool? enableSearch,
    TextInputType? keyboardType,
    TextStyle? textStyle,
    TextAlign? textAlign,
    Object? inputDecorationTheme,
    DropdownMenuDecorationBuilder? decorationBuilder,
    MenuStyle? menuStyle,
    bool? requestFocusOnTap,
    bool? selectOnly,
    EdgeInsetsGeometry? expandedInsets,
    FilterCallback<S>? filterCallback,
    SearchCallback<S>? searchCallback,
    Offset? alignmentOffset,
    List<TextInputFormatter>? inputFormatters,
    DropdownMenuCloseBehavior? closeBehavior,
    int? maxLines,
    TextInputAction? textInputAction,
    double? cursorHeight,
    MenuController? menuController,
    EdgeInsets? scrollPadding,
    // Other properties
    Key? key,
  }) => ZDropdownMenuSimple(
    fieldKey,
    dropdownMenuEntries: dropdownMenuEntries,
    initialSelection: initialSelection,
    // Dropdown menu properties
    enabled: enabled,
    width: width,
    menuHeight: menuHeight,
    leadingIcon: leadingIcon,
    trailingIcon: trailingIcon,
    showTrailingIcon: showTrailingIcon,
    trailingIconFocusNode: trailingIconFocusNode,
    label: label,
    hintText: hintText,
    helperText: helperText,
    selectedTrailingIcon: selectedTrailingIcon,
    enableFilter: enableFilter,
    enableSearch: enableSearch,
    keyboardType: keyboardType,
    textStyle: textStyle,
    textAlign: textAlign,
    inputDecorationTheme: inputDecorationTheme,
    decorationBuilder: decorationBuilder,
    menuStyle: menuStyle,
    requestFocusOnTap: requestFocusOnTap,
    selectOnly: selectOnly,
    expandedInsets: expandedInsets,
    filterCallback: filterCallback,
    searchCallback: searchCallback,
    alignmentOffset: alignmentOffset,
    inputFormatters: inputFormatters,
    closeBehavior: closeBehavior,
    maxLines: maxLines,
    textInputAction: textInputAction,
    cursorHeight: cursorHeight,
    menuController: menuController,
    scrollPadding: scrollPadding,
    // Other properties
    key: key,
  );

  ZDropdownMenu._(
    super.fieldKey, {
    required super.dropdownMenuEntries,
    required super.initialSelection,
    required super.key,
  }) : super(errorPropagationType: .submitted);

  factory ZDropdownMenu.custom(
    T fieldKey, {
    required ZDropdownMenuBuilder<S> builder,
    required List<DropdownMenuEntry<S>> dropdownMenuEntries,
    S? initialSelection,
    Key? key,
  }) => ZDropdownMenuCustom(
    fieldKey,
    dropdownMenuEntries: dropdownMenuEntries,
    builder: builder,
    initialSelection: initialSelection,
    key: key,
  );

  /// Creates a dropdown menu with a custom widget builder bound to the typed
  /// [fieldKey].
  ///
  /// Use this constructor when [ZDropdownMenu.new] does not provide enough
  /// control over the dropdown widget or its appearance.
  ///
  /// The [builder] receives the current validation `errorMessage` and an
  /// `onSelected` callback that must be called when the selected value
  /// changes.
  factory ZDropdownMenu.customUnsafe(
    String fieldKey, {
    required ZDropdownMenuBuilder<S> builder,
    required List<DropdownMenuEntry<S>> dropdownMenuEntries,
    S? initialSelection,
    Key? key,
  }) => ZDropdownMenuCustom.unsafe(
    fieldKey,
    dropdownMenuEntries: dropdownMenuEntries,
    builder: builder,
    initialSelection: initialSelection,
    key: key,
  );
}
