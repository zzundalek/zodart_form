// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// coverage:ignore-file
// ignore_for_file: type=lint

part of 'main.dart';

// **************************************************************************
// ZodArtGenerator
// **************************************************************************

/// Inferred Dart type returned from the schema defined in [UserSchema].
///
/// This corresponds to the structure described by [UserSchema.schema].
typedef _UserSchemaDef = ({ZString id, ZString name});

/// Enum for fields declared in [UserSchema].
///
/// Values mirror the keys of [UserSchema.schema].
enum UserSchemaProps { id, name }

/// Helper class for [UserSchema].
///
/// Wrapper used to access [UserSchemaProps] values as getters.
final class _UserSchemaPropsWrapper {
  const _UserSchemaPropsWrapper();

  UserSchemaProps get id => UserSchemaProps.id;

  UserSchemaProps get name => UserSchemaProps.name;
}

/// Mixin used as interface for [User].
///
/// Providing getters and overriding methods.
mixin _UserSchema {
  String get id;
  String get name;
  @override
  int get hashCode => Object.hash(runtimeType, id, name);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (runtimeType == other.runtimeType &&
            other is User &&
            (identical(id, other.id) || id == other.id) &&
            (identical(name, other.name) || name == other.name));
  }

  @override
  String toString() {
    return 'User(id: $id, name: $name)';
  }
}

/// Class used as implementation for [User] and [_UserSchema].
///
/// Providing fields and a default constructor.
final class _UserSchemaImpl with _UserSchema implements User {
  const _UserSchemaImpl({required this.id, required this.name});

  @override
  final String id;

  @override
  final String name;
}

/// Instantiates the output class [User] using [_UserSchemaImpl].
User _instantiateUserSchema({required String id, required String name}) =>
    _UserSchemaImpl(id: id, name: name);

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

  static const _keys = ['id', 'name'];

  static final Map<String, ZBase<dynamic>> _schemaMap = {
    'id': UserSchema.schema.id,
    'name': UserSchema.schema.name,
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

  User _toResult(Map<String, dynamic> val) => _instantiateUserSchema(
    id: val['id'] as String,
    name: val['name'] as String,
  );
}

/// Type-safe parsed fields accessor for [UserSchema].
class UserSchemaFieldAccessor extends ParsedFieldAccessor {
  UserSchemaFieldAccessor(super.schema, super.parsedValues);

  String get id => (this['id'] as String);

  String get name => (this['name'] as String);
}
