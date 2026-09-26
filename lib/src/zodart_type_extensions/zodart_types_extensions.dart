import 'package:flutter/foundation.dart';
import 'package:zodart/zodart.dart';

/// Extension of ZodArt types to be used in forms.
abstract interface class ZForm {
  /// Creates a form-oriented [ZString] schema.
  ///
  /// {@template ztype_extension_pre-parsing}
  /// Normalizes values before parsing;
  /// - Trims the [String] input
  /// - Converts the value to `null` for empty strings
  /// {@endtemplate}
  static ZString get string => ZString(preParsers: const [normalizeFormStringPreParser]);

  /// Creates a form-oriented [ZInt] schema.
  ///
  /// {@macro ztype_extension_pre-parsing}
  /// {@template ztype_extension_coercion}
  /// - Tries to convert the input type using ZodArt `coercion`
  /// {@endtemplate}
  static ZInt get int => ZInt(coercion: true, preParsers: const [normalizeFormStringPreParser]);

  /// Creates a form-oriented [ZDouble] schema.
  ///
  /// {@macro ztype_extension_pre-parsing}
  /// {@macro ztype_extension_coercion}
  static ZDouble get double => ZDouble(coercion: true, preParsers: const [normalizeFormStringPreParser]);

  /// Creates a form-oriented [ZDateTime] schema.
  ///
  /// {@macro ztype_extension_pre-parsing}
  /// {@macro ztype_extension_coercion}
  static ZDateTime get dateTime => ZDateTime(coercion: true, preParsers: const [normalizeFormStringPreParser]);
}

/// Pre-parser that normalizes string values for form input.
///
/// If [val] is a [String], it is passed through [normalizeFormString],
/// which trims leading and trailing whitespace and converts empty strings
/// to `null`.
///
/// Non-string values are returned unchanged.
///
/// This function is exposed for testing purposes.
@visibleForTesting
ZRes<Object?> normalizeFormStringPreParser(Object? val) {
  final normalizedVal = val is String ? normalizeFormString(val) : val;
  return ZRes.success(normalizedVal);
}

/// Normalizes a string value for form input.
///
/// Leading and trailing whitespace is removed. If the resulting string is
/// empty, `null` is returned.
///
/// For example:
/// ```dart
/// normalizeFormString('  hello  '); // 'hello'
/// normalizeFormString('   '); // null
/// normalizeFormString('hello'); // 'hello'
/// ```
///
/// This function is exposed for testing purposes.
@visibleForTesting
String? normalizeFormString(String val) {
  final trimmed = val.trim();
  return trimmed.isNotEmpty ? trimmed : null;
}
