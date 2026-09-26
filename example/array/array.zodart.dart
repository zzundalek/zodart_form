// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// coverage:ignore-file
// ignore_for_file: type=lint

part of 'array.dart';

// **************************************************************************
// ZodArtGenerator
// **************************************************************************

/// Inferred Dart type returned from the schema defined in [ProjectSchema].
///
/// This corresponds to the structure described by [ProjectSchema.schema].
typedef _ProjectSchemaDef = ({ZString id, ZArray<User> users});

/// Enum for fields declared in [ProjectSchema].
///
/// Values mirror the keys of [ProjectSchema.schema].
enum ProjectSchemaProps { id, users }

/// Helper class for [ProjectSchema].
///
/// Wrapper used to access [ProjectSchemaProps] values as getters.
final class _ProjectSchemaPropsWrapper {
  const _ProjectSchemaPropsWrapper();

  ProjectSchemaProps get id => ProjectSchemaProps.id;

  ProjectSchemaProps get users => ProjectSchemaProps.users;
}

/// Mixin used as interface for [Project].
///
/// Providing getters and overriding methods.
mixin _ProjectSchema {
  String get id;
  List<User> get users;
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, const DeepCollectionEquality().hash(users));

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (runtimeType == other.runtimeType &&
            other is Project &&
            (identical(id, other.id) || id == other.id) &&
            (identical(users, other.users) ||
                const DeepCollectionEquality().equals(users, other.users)));
  }

  @override
  String toString() {
    return 'Project(id: $id, users: $users)';
  }
}

/// Class used as implementation for [Project] and [_ProjectSchema].
///
/// Providing fields and a default constructor.
final class _ProjectSchemaImpl with _ProjectSchema implements Project {
  const _ProjectSchemaImpl({required this.id, required this.users});

  @override
  final String id;

  @override
  final List<User> users;
}

/// Instantiates the output class [Project] using [_ProjectSchemaImpl].
Project _instantiateProjectSchema({
  required String id,
  required List<User> users,
}) => _ProjectSchemaImpl(id: id, users: users);

/// Generated utility class for working with the schema defined in [ProjectSchema].
///
/// Provides:
/// - The `ZObject` instance for parsing/validating the schema.
/// - Enum-style access to the schema properties.
/// - Strongly-typed field access
/// - Runtime `Type` of the schema record
final class _ProjectSchemaUtils
    implements ZGenSchemaUtils<_ProjectSchemaPropsWrapper, Project> {
  const _ProjectSchemaUtils();

  static const _props = _ProjectSchemaPropsWrapper();

  static const _keys = ['id', 'users'];

  static final Map<String, ZBase<dynamic>> _schemaMap = {
    'id': ProjectSchema.schema.id,
    'users': ProjectSchema.schema.users,
  };

  @override
  _ProjectSchemaPropsWrapper get props => _props;

  @override
  List<String> get keys => _keys;

  @override
  ZObject<Project> get zObject {
    return ZObject.withTypedCrossFieldValidation(
      _schemaMap,
      fromJson: _toResult,
      crossValidators: <CrossFieldValidator<ProjectSchemaFieldAccessor>>[],
      parsedFieldAccessorFactory: ProjectSchemaFieldAccessor.new,
    );
  }

  @override
  Type get schema => _ProjectSchemaDef;

  Project _toResult(Map<String, dynamic> val) => _instantiateProjectSchema(
    id: val['id'] as String,
    users: val['users'] as List<User>,
  );
}

/// Type-safe parsed fields accessor for [ProjectSchema].
class ProjectSchemaFieldAccessor extends ParsedFieldAccessor {
  ProjectSchemaFieldAccessor(super.schema, super.parsedValues);

  String get id => (this['id'] as String);

  List<User> get users => (this['users'] as List<User>);
}

/// Inferred Dart type returned from the schema defined in [UserSchema].
///
/// This corresponds to the structure described by [UserSchema.schema].
typedef _UserSchemaDef = ({ZString firstName, ZString lastName});

/// Enum for fields declared in [UserSchema].
///
/// Values mirror the keys of [UserSchema.schema].
enum UserSchemaProps { firstName, lastName }

/// Helper class for [UserSchema].
///
/// Wrapper used to access [UserSchemaProps] values as getters.
final class _UserSchemaPropsWrapper {
  const _UserSchemaPropsWrapper();

  UserSchemaProps get firstName => UserSchemaProps.firstName;

  UserSchemaProps get lastName => UserSchemaProps.lastName;
}

/// Mixin used as interface for [User].
///
/// Providing getters and overriding methods.
mixin _UserSchema {
  String get firstName;
  String get lastName;
  @override
  int get hashCode => Object.hash(runtimeType, firstName, lastName);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (runtimeType == other.runtimeType &&
            other is User &&
            (identical(firstName, other.firstName) ||
                firstName == other.firstName) &&
            (identical(lastName, other.lastName) ||
                lastName == other.lastName));
  }

  @override
  String toString() {
    return 'User(firstName: $firstName, lastName: $lastName)';
  }
}

/// Class used as implementation for [User] and [_UserSchema].
///
/// Providing fields and a default constructor.
final class _UserSchemaImpl with _UserSchema implements User {
  const _UserSchemaImpl({required this.firstName, required this.lastName});

  @override
  final String firstName;

  @override
  final String lastName;
}

/// Instantiates the output class [User] using [_UserSchemaImpl].
User _instantiateUserSchema({
  required String firstName,
  required String lastName,
}) => _UserSchemaImpl(firstName: firstName, lastName: lastName);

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

  static const _keys = ['firstName', 'lastName'];

  static final Map<String, ZBase<dynamic>> _schemaMap = {
    'firstName': UserSchema.schema.firstName,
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
    firstName: val['firstName'] as String,
    lastName: val['lastName'] as String,
  );
}

/// Type-safe parsed fields accessor for [UserSchema].
class UserSchemaFieldAccessor extends ParsedFieldAccessor {
  UserSchemaFieldAccessor(super.schema, super.parsedValues);

  String get firstName => (this['firstName'] as String);

  String get lastName => (this['lastName'] as String);
}
