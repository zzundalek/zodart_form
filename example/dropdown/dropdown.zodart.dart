// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// coverage:ignore-file
// ignore_for_file: type=lint

part of 'dropdown.dart';

// **************************************************************************
// ZodArtGenerator
// **************************************************************************

/// Inferred Dart type returned from the schema defined in [UserSchema].
///
/// This corresponds to the structure described by [UserSchema.schema].
typedef _UserSchemaDef = ({ZString userType});

/// Enum for fields declared in [UserSchema].
///
/// Values mirror the keys of [UserSchema.schema].
enum UserSchemaProps { userType }

/// Helper class for [UserSchema].
///
/// Wrapper used to access [UserSchemaProps] values as getters.
final class _UserSchemaPropsWrapper {
  const _UserSchemaPropsWrapper();

  UserSchemaProps get userType => UserSchemaProps.userType;
}

/// Mixin used as interface for [User].
///
/// Providing getters and overriding methods.
mixin _UserSchema {
  String get userType;
  @override
  int get hashCode => Object.hash(runtimeType, userType);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (runtimeType == other.runtimeType &&
            other is User &&
            (identical(userType, other.userType) ||
                userType == other.userType));
  }

  @override
  String toString() {
    return 'User(userType: $userType)';
  }
}

/// Class used as implementation for [User] and [_UserSchema].
///
/// Providing fields and a default constructor.
final class _UserSchemaImpl with _UserSchema implements User {
  const _UserSchemaImpl({required this.userType});

  @override
  final String userType;
}

/// Instantiates the output class [User] using [_UserSchemaImpl].
User _instantiateUserSchema({required String userType}) =>
    _UserSchemaImpl(userType: userType);

/// Generated utility class for working with the schema defined in [UserSchema].
///
/// Provides:
/// - The `ZObject` instance for parsing/validating the schema.
/// - Enum-style access to the schema properties.
/// - Strongly-typed field access
/// - Runtime `Type` of the schema record
final class _UserSchemaUtils
    implements ZGenSchemaUtils<_UserSchemaPropsWrapper, User> {
  const _UserSchemaUtils();

  static const _props = _UserSchemaPropsWrapper();

  static const _keys = ['userType'];

  static final Map<String, ZBase<dynamic>> _schemaMap = {
    'userType': UserSchema.schema.userType,
  };

  @override
  _UserSchemaPropsWrapper get props => _props;

  @override
  List<String> get keys => _keys;

  @override
  ZObject<User> get zObject {
    return ZObject.withTypedCrossFieldValidation(
      _schemaMap,
      fromJson: _toResult,
      crossValidators: <CrossFieldValidator<UserSchemaFieldAccessor>>[],
      parsedFieldAccessorFactory: UserSchemaFieldAccessor.new,
    );
  }

  @override
  Type get schema => _UserSchemaDef;

  User _toResult(Map<String, dynamic> val) =>
      _instantiateUserSchema(userType: val['userType'] as String);
}

/// Type-safe parsed fields accessor for [UserSchema].
class UserSchemaFieldAccessor extends ParsedFieldAccessor {
  UserSchemaFieldAccessor(super.schema, super.parsedValues);

  String get userType => (this['userType'] as String);
}
