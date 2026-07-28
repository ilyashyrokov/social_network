import 'package:gql/ast.dart';

class Query$userMe {
  Query$userMe({required this.userMe, this.$__typename = 'Query'});

  factory Query$userMe.fromJson(Map<String, dynamic> json) {
    final l$userMe = json['userMe'];
    final l$$__typename = json['__typename'];
    return Query$userMe(
      userMe: Query$userMe$userMe.fromJson((l$userMe as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$userMe$userMe userMe;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$userMe = userMe;
    _resultData['userMe'] = l$userMe.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$userMe = userMe;
    final l$$__typename = $__typename;
    return Object.hashAll([l$userMe, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$userMe || runtimeType != other.runtimeType) {
      return false;
    }
    final l$userMe = userMe;
    final lOther$userMe = other.userMe;
    if (l$userMe != lOther$userMe) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Query$userMe on Query$userMe {
  CopyWith$Query$userMe<Query$userMe> get copyWith =>
      CopyWith$Query$userMe(this, (i) => i);
}

abstract class CopyWith$Query$userMe<TRes> {
  factory CopyWith$Query$userMe(
    Query$userMe instance,
    TRes Function(Query$userMe) then,
  ) = _CopyWithImpl$Query$userMe;

  factory CopyWith$Query$userMe.stub(TRes res) = _CopyWithStubImpl$Query$userMe;

  TRes call({Query$userMe$userMe? userMe, String? $__typename});
  CopyWith$Query$userMe$userMe<TRes> get userMe;
}

class _CopyWithImpl$Query$userMe<TRes> implements CopyWith$Query$userMe<TRes> {
  _CopyWithImpl$Query$userMe(this._instance, this._then);

  final Query$userMe _instance;

  final TRes Function(Query$userMe) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? userMe = _undefined, Object? $__typename = _undefined}) =>
      _then(
        Query$userMe(
          userMe: userMe == _undefined || userMe == null
              ? _instance.userMe
              : (userMe as Query$userMe$userMe),
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String),
        ),
      );

  CopyWith$Query$userMe$userMe<TRes> get userMe {
    final local$userMe = _instance.userMe;
    return CopyWith$Query$userMe$userMe(local$userMe, (e) => call(userMe: e));
  }
}

class _CopyWithStubImpl$Query$userMe<TRes>
    implements CopyWith$Query$userMe<TRes> {
  _CopyWithStubImpl$Query$userMe(this._res);

  TRes _res;

  call({Query$userMe$userMe? userMe, String? $__typename}) => _res;

  CopyWith$Query$userMe$userMe<TRes> get userMe =>
      CopyWith$Query$userMe$userMe.stub(_res);
}

const documentNodeQueryuserMe = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'userMe'),
      variableDefinitions: [],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'userMe'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'id'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'email'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'firstName'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'lastName'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'avatarUrl'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'middleName'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'phone'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'birthDate'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'country'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'gender'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'createdAt'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'updatedAt'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: '__typename'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
              ],
            ),
          ),
          FieldNode(
            name: NameNode(value: '__typename'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
        ],
      ),
    ),
  ],
);

class Query$userMe$userMe {
  Query$userMe$userMe({
    required this.id,
    required this.email,
    this.firstName,
    this.lastName,
    this.avatarUrl,
    this.middleName,
    this.phone,
    this.birthDate,
    this.country,
    this.gender,
    required this.createdAt,
    required this.updatedAt,
    this.$__typename = 'UserModel',
  });

  factory Query$userMe$userMe.fromJson(Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$email = json['email'];
    final l$firstName = json['firstName'];
    final l$lastName = json['lastName'];
    final l$avatarUrl = json['avatarUrl'];
    final l$middleName = json['middleName'];
    final l$phone = json['phone'];
    final l$birthDate = json['birthDate'];
    final l$country = json['country'];
    final l$gender = json['gender'];
    final l$createdAt = json['createdAt'];
    final l$updatedAt = json['updatedAt'];
    final l$$__typename = json['__typename'];
    return Query$userMe$userMe(
      id: (l$id as String),
      email: (l$email as String),
      firstName: (l$firstName as String?),
      lastName: (l$lastName as String?),
      avatarUrl: (l$avatarUrl as String?),
      middleName: (l$middleName as String?),
      phone: (l$phone as String?),
      birthDate: (l$birthDate as String?),
      country: (l$country as String?),
      gender: (l$gender as String?),
      createdAt: (l$createdAt as String),
      updatedAt: (l$updatedAt as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String email;

  final String? firstName;

  final String? lastName;

  final String? avatarUrl;

  final String? middleName;

  final String? phone;

  final String? birthDate;

  final String? country;

  final String? gender;

  final String createdAt;

  final String updatedAt;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$email = email;
    _resultData['email'] = l$email;
    final l$firstName = firstName;
    _resultData['firstName'] = l$firstName;
    final l$lastName = lastName;
    _resultData['lastName'] = l$lastName;
    final l$avatarUrl = avatarUrl;
    _resultData['avatarUrl'] = l$avatarUrl;
    final l$middleName = middleName;
    _resultData['middleName'] = l$middleName;
    final l$phone = phone;
    _resultData['phone'] = l$phone;
    final l$birthDate = birthDate;
    _resultData['birthDate'] = l$birthDate;
    final l$country = country;
    _resultData['country'] = l$country;
    final l$gender = gender;
    _resultData['gender'] = l$gender;
    final l$createdAt = createdAt;
    _resultData['createdAt'] = l$createdAt;
    final l$updatedAt = updatedAt;
    _resultData['updatedAt'] = l$updatedAt;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$email = email;
    final l$firstName = firstName;
    final l$lastName = lastName;
    final l$avatarUrl = avatarUrl;
    final l$middleName = middleName;
    final l$phone = phone;
    final l$birthDate = birthDate;
    final l$country = country;
    final l$gender = gender;
    final l$createdAt = createdAt;
    final l$updatedAt = updatedAt;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$email,
      l$firstName,
      l$lastName,
      l$avatarUrl,
      l$middleName,
      l$phone,
      l$birthDate,
      l$country,
      l$gender,
      l$createdAt,
      l$updatedAt,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$userMe$userMe || runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$email = email;
    final lOther$email = other.email;
    if (l$email != lOther$email) {
      return false;
    }
    final l$firstName = firstName;
    final lOther$firstName = other.firstName;
    if (l$firstName != lOther$firstName) {
      return false;
    }
    final l$lastName = lastName;
    final lOther$lastName = other.lastName;
    if (l$lastName != lOther$lastName) {
      return false;
    }
    final l$avatarUrl = avatarUrl;
    final lOther$avatarUrl = other.avatarUrl;
    if (l$avatarUrl != lOther$avatarUrl) {
      return false;
    }
    final l$middleName = middleName;
    final lOther$middleName = other.middleName;
    if (l$middleName != lOther$middleName) {
      return false;
    }
    final l$phone = phone;
    final lOther$phone = other.phone;
    if (l$phone != lOther$phone) {
      return false;
    }
    final l$birthDate = birthDate;
    final lOther$birthDate = other.birthDate;
    if (l$birthDate != lOther$birthDate) {
      return false;
    }
    final l$country = country;
    final lOther$country = other.country;
    if (l$country != lOther$country) {
      return false;
    }
    final l$gender = gender;
    final lOther$gender = other.gender;
    if (l$gender != lOther$gender) {
      return false;
    }
    final l$createdAt = createdAt;
    final lOther$createdAt = other.createdAt;
    if (l$createdAt != lOther$createdAt) {
      return false;
    }
    final l$updatedAt = updatedAt;
    final lOther$updatedAt = other.updatedAt;
    if (l$updatedAt != lOther$updatedAt) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Query$userMe$userMe on Query$userMe$userMe {
  CopyWith$Query$userMe$userMe<Query$userMe$userMe> get copyWith =>
      CopyWith$Query$userMe$userMe(this, (i) => i);
}

abstract class CopyWith$Query$userMe$userMe<TRes> {
  factory CopyWith$Query$userMe$userMe(
    Query$userMe$userMe instance,
    TRes Function(Query$userMe$userMe) then,
  ) = _CopyWithImpl$Query$userMe$userMe;

  factory CopyWith$Query$userMe$userMe.stub(TRes res) =
      _CopyWithStubImpl$Query$userMe$userMe;

  TRes call({
    String? id,
    String? email,
    String? firstName,
    String? lastName,
    String? avatarUrl,
    String? middleName,
    String? phone,
    String? birthDate,
    String? country,
    String? gender,
    String? createdAt,
    String? updatedAt,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$userMe$userMe<TRes>
    implements CopyWith$Query$userMe$userMe<TRes> {
  _CopyWithImpl$Query$userMe$userMe(this._instance, this._then);

  final Query$userMe$userMe _instance;

  final TRes Function(Query$userMe$userMe) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? email = _undefined,
    Object? firstName = _undefined,
    Object? lastName = _undefined,
    Object? avatarUrl = _undefined,
    Object? middleName = _undefined,
    Object? phone = _undefined,
    Object? birthDate = _undefined,
    Object? country = _undefined,
    Object? gender = _undefined,
    Object? createdAt = _undefined,
    Object? updatedAt = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$userMe$userMe(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      email: email == _undefined || email == null
          ? _instance.email
          : (email as String),
      firstName: firstName == _undefined
          ? _instance.firstName
          : (firstName as String?),
      lastName: lastName == _undefined
          ? _instance.lastName
          : (lastName as String?),
      avatarUrl: avatarUrl == _undefined
          ? _instance.avatarUrl
          : (avatarUrl as String?),
      middleName: middleName == _undefined
          ? _instance.middleName
          : (middleName as String?),
      phone: phone == _undefined ? _instance.phone : (phone as String?),
      birthDate: birthDate == _undefined
          ? _instance.birthDate
          : (birthDate as String?),
      country: country == _undefined ? _instance.country : (country as String?),
      gender: gender == _undefined ? _instance.gender : (gender as String?),
      createdAt: createdAt == _undefined || createdAt == null
          ? _instance.createdAt
          : (createdAt as String),
      updatedAt: updatedAt == _undefined || updatedAt == null
          ? _instance.updatedAt
          : (updatedAt as String),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$userMe$userMe<TRes>
    implements CopyWith$Query$userMe$userMe<TRes> {
  _CopyWithStubImpl$Query$userMe$userMe(this._res);

  TRes _res;

  call({
    String? id,
    String? email,
    String? firstName,
    String? lastName,
    String? avatarUrl,
    String? middleName,
    String? phone,
    String? birthDate,
    String? country,
    String? gender,
    String? createdAt,
    String? updatedAt,
    String? $__typename,
  }) => _res;
}
