import 'package:flutter/foundation.dart';
import 'package:zodart/zodart.dart';

/// Extension of ZodArt [ZString] type to be used in forms.
final class ZFormString extends ZString {
  /// Creates a form-oriented [ZString] schema.
  ///
  /// {@template ztype_extension_pre-parsing}
  /// Normalizes values before parsing;
  /// - Trims the [String] input
  /// - Converts the value to `null` for empty strings
  /// {@endtemplate}
  ZFormString() : super(preParsers: const [normalizeFormStringPreParser]);
}

/// Extension of ZodArt [ZInt] type to be used in forms.
final class ZFormInt extends ZInt {
  /// Creates a form-oriented [ZInt] schema.
  ///
  /// {@macro ztype_extension_pre-parsing}
  /// {@template ztype_extension_coercion}
  /// - Tries to convert the input type using ZodArt `coercion`
  /// {@endtemplate}
  ZFormInt() : super(coercion: true, preParsers: const [normalizeFormStringPreParser]);
}

/// Extension of ZodArt [ZDouble] type to be used in forms.
final class ZFormDouble extends ZDouble {
  /// Creates a form-oriented [ZDouble] schema.
  ///
  /// {@macro ztype_extension_pre-parsing}
  /// {@macro ztype_extension_coercion}
  ZFormDouble() : super(coercion: true, preParsers: const [normalizeFormStringPreParser]);
}

/// Extension of ZodArt [ZDateTime] type to be used in forms.
final class ZFormDateTime extends ZDateTime {
  /// Creates a form-oriented [ZDateTime] schema.
  ///
  /// {@macro ztype_extension_pre-parsing}
  /// {@macro ztype_extension_coercion}
  ZFormDateTime() : super(coercion: true, preParsers: const [normalizeFormStringPreParser]);
}

@visibleForTesting
ZRes<Object?> normalizeFormStringPreParser(Object? val) {
  final normalizedVal = val is String ? normalizeFormString(val) : val;
  return ZRes.success(normalizedVal);
}

@visibleForTesting
String? normalizeFormString(String val) {
  final trimmed = val.trim();
  return trimmed.isNotEmpty ? trimmed : null;
}
