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
typedef _UserSchemaDef = ({
  ZString email,
  ZString firstName,
  ZString id,
  ZString lastName,
});

/// Enum for fields declared in [UserSchema].
///
/// Values mirror the keys of [UserSchema.schema].
enum UserSchemaProps { email, firstName, id, lastName }

/// Helper class for [UserSchema].
///
/// Wrapper used to access [UserSchemaProps] values as getters.
final class _UserSchemaPropsWrapper {
  const _UserSchemaPropsWrapper();

  UserSchemaProps get email => UserSchemaProps.email;

  UserSchemaProps get firstName => UserSchemaProps.firstName;

  UserSchemaProps get id => UserSchemaProps.id;

  UserSchemaProps get lastName => UserSchemaProps.lastName;
}

/// Mixin used as interface for [User].
///
/// Providing getters and overriding methods.
mixin _UserSchema {
  String get email;
  String get firstName;
  String get id;
  String get lastName;
  @override
  int get hashCode => Object.hash(runtimeType, email, firstName, id, lastName);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (runtimeType == other.runtimeType &&
            other is User &&
            (identical(email, other.email) || email == other.email) &&
            (identical(firstName, other.firstName) ||
                firstName == other.firstName) &&
            (identical(id, other.id) || id == other.id) &&
            (identical(lastName, other.lastName) ||
                lastName == other.lastName));
  }

  @override
  String toString() {
    return 'User(email: $email, firstName: $firstName, id: $id, lastName: $lastName)';
  }
}

/// Class used as implementation for [User] and [_UserSchema].
///
/// Providing fields and a default constructor.
final class _UserSchemaImpl with _UserSchema implements User {
  const _UserSchemaImpl({
    required this.email,
    required this.firstName,
    required this.id,
    required this.lastName,
  });

  @override
  final String email;

  @override
  final String firstName;

  @override
  final String id;

  @override
  final String lastName;
}

/// Instantiates the output class [User] using [_UserSchemaImpl].
User _instantiateUserSchema({
  required String email,
  required String firstName,
  required String id,
  required String lastName,
}) => _UserSchemaImpl(
  email: email,
  firstName: firstName,
  id: id,
  lastName: lastName,
);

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

  static const _keys = ['email', 'firstName', 'id', 'lastName'];

  static final Map<String, ZBase<dynamic>> _schemaMap = {
    'email': UserSchema.schema.email,
    'firstName': UserSchema.schema.firstName,
    'id': UserSchema.schema.id,
    'lastName': UserSchema.schema.lastName,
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
    email: val['email'] as String,
    firstName: val['firstName'] as String,
    id: val['id'] as String,
    lastName: val['lastName'] as String,
  );
}

/// Type-safe parsed fields accessor for [UserSchema].
class UserSchemaFieldAccessor extends ParsedFieldAccessor {
  UserSchemaFieldAccessor(super.schema, super.parsedValues);

  String get email => (this['email'] as String);

  String get firstName => (this['firstName'] as String);

  String get id => (this['id'] as String);

  String get lastName => (this['lastName'] as String);
}
