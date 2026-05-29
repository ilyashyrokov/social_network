import '../../../graphql/schema.graphql.dart';
import 'package:gql/ast.dart';

class Variables$Mutation$EditProfile {
  factory Variables$Mutation$EditProfile({
    required Input$EditProfileRequest input,
  }) => Variables$Mutation$EditProfile._({r'input': input});

  Variables$Mutation$EditProfile._(this._$data);

  factory Variables$Mutation$EditProfile.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$input = data['input'];
    result$data['input'] = Input$EditProfileRequest.fromJson(
      (l$input as Map<String, dynamic>),
    );
    return Variables$Mutation$EditProfile._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$EditProfileRequest get input =>
      (_$data['input'] as Input$EditProfileRequest);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$input = input;
    result$data['input'] = l$input.toJson();
    return result$data;
  }

  CopyWith$Variables$Mutation$EditProfile<Variables$Mutation$EditProfile>
  get copyWith => CopyWith$Variables$Mutation$EditProfile(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$EditProfile ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$input = input;
    final lOther$input = other.input;
    if (l$input != lOther$input) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$input = input;
    return Object.hashAll([l$input]);
  }
}

abstract class CopyWith$Variables$Mutation$EditProfile<TRes> {
  factory CopyWith$Variables$Mutation$EditProfile(
    Variables$Mutation$EditProfile instance,
    TRes Function(Variables$Mutation$EditProfile) then,
  ) = _CopyWithImpl$Variables$Mutation$EditProfile;

  factory CopyWith$Variables$Mutation$EditProfile.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$EditProfile;

  TRes call({Input$EditProfileRequest? input});
}

class _CopyWithImpl$Variables$Mutation$EditProfile<TRes>
    implements CopyWith$Variables$Mutation$EditProfile<TRes> {
  _CopyWithImpl$Variables$Mutation$EditProfile(this._instance, this._then);

  final Variables$Mutation$EditProfile _instance;

  final TRes Function(Variables$Mutation$EditProfile) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? input = _undefined}) => _then(
    Variables$Mutation$EditProfile._({
      ..._instance._$data,
      if (input != _undefined && input != null)
        'input': (input as Input$EditProfileRequest),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$EditProfile<TRes>
    implements CopyWith$Variables$Mutation$EditProfile<TRes> {
  _CopyWithStubImpl$Variables$Mutation$EditProfile(this._res);

  TRes _res;

  call({Input$EditProfileRequest? input}) => _res;
}

class Mutation$EditProfile {
  Mutation$EditProfile({
    required this.userEditProfile,
    this.$__typename = 'Mutation',
  });

  factory Mutation$EditProfile.fromJson(Map<String, dynamic> json) {
    final l$userEditProfile = json['userEditProfile'];
    final l$$__typename = json['__typename'];
    return Mutation$EditProfile(
      userEditProfile: Mutation$EditProfile$userEditProfile.fromJson(
        (l$userEditProfile as Map<String, dynamic>),
      ),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$EditProfile$userEditProfile userEditProfile;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$userEditProfile = userEditProfile;
    _resultData['userEditProfile'] = l$userEditProfile.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$userEditProfile = userEditProfile;
    final l$$__typename = $__typename;
    return Object.hashAll([l$userEditProfile, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$EditProfile || runtimeType != other.runtimeType) {
      return false;
    }
    final l$userEditProfile = userEditProfile;
    final lOther$userEditProfile = other.userEditProfile;
    if (l$userEditProfile != lOther$userEditProfile) {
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

extension UtilityExtension$Mutation$EditProfile on Mutation$EditProfile {
  CopyWith$Mutation$EditProfile<Mutation$EditProfile> get copyWith =>
      CopyWith$Mutation$EditProfile(this, (i) => i);
}

abstract class CopyWith$Mutation$EditProfile<TRes> {
  factory CopyWith$Mutation$EditProfile(
    Mutation$EditProfile instance,
    TRes Function(Mutation$EditProfile) then,
  ) = _CopyWithImpl$Mutation$EditProfile;

  factory CopyWith$Mutation$EditProfile.stub(TRes res) =
      _CopyWithStubImpl$Mutation$EditProfile;

  TRes call({
    Mutation$EditProfile$userEditProfile? userEditProfile,
    String? $__typename,
  });
  CopyWith$Mutation$EditProfile$userEditProfile<TRes> get userEditProfile;
}

class _CopyWithImpl$Mutation$EditProfile<TRes>
    implements CopyWith$Mutation$EditProfile<TRes> {
  _CopyWithImpl$Mutation$EditProfile(this._instance, this._then);

  final Mutation$EditProfile _instance;

  final TRes Function(Mutation$EditProfile) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? userEditProfile = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$EditProfile(
      userEditProfile: userEditProfile == _undefined || userEditProfile == null
          ? _instance.userEditProfile
          : (userEditProfile as Mutation$EditProfile$userEditProfile),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$EditProfile$userEditProfile<TRes> get userEditProfile {
    final local$userEditProfile = _instance.userEditProfile;
    return CopyWith$Mutation$EditProfile$userEditProfile(
      local$userEditProfile,
      (e) => call(userEditProfile: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$EditProfile<TRes>
    implements CopyWith$Mutation$EditProfile<TRes> {
  _CopyWithStubImpl$Mutation$EditProfile(this._res);

  TRes _res;

  call({
    Mutation$EditProfile$userEditProfile? userEditProfile,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$EditProfile$userEditProfile<TRes> get userEditProfile =>
      CopyWith$Mutation$EditProfile$userEditProfile.stub(_res);
}

const documentNodeMutationEditProfile = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'EditProfile'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'input')),
          type: NamedTypeNode(
            name: NameNode(value: 'EditProfileRequest'),
            isNonNull: true,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'userEditProfile'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'input'),
                value: VariableNode(name: NameNode(value: 'input')),
              ),
            ],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'user'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'avatarUrl'),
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
                        name: NameNode(value: 'createdAt'),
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
                        name: NameNode(value: 'gender'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'id'),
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
                  name: NameNode(value: 'problem'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      InlineFragmentNode(
                        typeCondition: TypeConditionNode(
                          on: NamedTypeNode(
                            name: NameNode(value: 'EmailAlreadyUsedProblem'),
                            isNonNull: false,
                          ),
                        ),
                        directives: [],
                        selectionSet: SelectionSetNode(
                          selections: [
                            FieldNode(
                              name: NameNode(value: 'message'),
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
                      InlineFragmentNode(
                        typeCondition: TypeConditionNode(
                          on: NamedTypeNode(
                            name: NameNode(value: 'PhoneAlreadyUsedProblem'),
                            isNonNull: false,
                          ),
                        ),
                        directives: [],
                        selectionSet: SelectionSetNode(
                          selections: [
                            FieldNode(
                              name: NameNode(value: 'message'),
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

class Mutation$EditProfile$userEditProfile {
  Mutation$EditProfile$userEditProfile({
    this.user,
    this.problem,
    this.$__typename = 'EditProfileResponse',
  });

  factory Mutation$EditProfile$userEditProfile.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$user = json['user'];
    final l$problem = json['problem'];
    final l$$__typename = json['__typename'];
    return Mutation$EditProfile$userEditProfile(
      user: l$user == null
          ? null
          : Mutation$EditProfile$userEditProfile$user.fromJson(
              (l$user as Map<String, dynamic>),
            ),
      problem: l$problem == null
          ? null
          : Mutation$EditProfile$userEditProfile$problem.fromJson(
              (l$problem as Map<String, dynamic>),
            ),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$EditProfile$userEditProfile$user? user;

  final Mutation$EditProfile$userEditProfile$problem? problem;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$user = user;
    _resultData['user'] = l$user?.toJson();
    final l$problem = problem;
    _resultData['problem'] = l$problem?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$user = user;
    final l$problem = problem;
    final l$$__typename = $__typename;
    return Object.hashAll([l$user, l$problem, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$EditProfile$userEditProfile ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$user = user;
    final lOther$user = other.user;
    if (l$user != lOther$user) {
      return false;
    }
    final l$problem = problem;
    final lOther$problem = other.problem;
    if (l$problem != lOther$problem) {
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

extension UtilityExtension$Mutation$EditProfile$userEditProfile
    on Mutation$EditProfile$userEditProfile {
  CopyWith$Mutation$EditProfile$userEditProfile<
    Mutation$EditProfile$userEditProfile
  >
  get copyWith => CopyWith$Mutation$EditProfile$userEditProfile(this, (i) => i);
}

abstract class CopyWith$Mutation$EditProfile$userEditProfile<TRes> {
  factory CopyWith$Mutation$EditProfile$userEditProfile(
    Mutation$EditProfile$userEditProfile instance,
    TRes Function(Mutation$EditProfile$userEditProfile) then,
  ) = _CopyWithImpl$Mutation$EditProfile$userEditProfile;

  factory CopyWith$Mutation$EditProfile$userEditProfile.stub(TRes res) =
      _CopyWithStubImpl$Mutation$EditProfile$userEditProfile;

  TRes call({
    Mutation$EditProfile$userEditProfile$user? user,
    Mutation$EditProfile$userEditProfile$problem? problem,
    String? $__typename,
  });
  CopyWith$Mutation$EditProfile$userEditProfile$user<TRes> get user;
  CopyWith$Mutation$EditProfile$userEditProfile$problem<TRes> get problem;
}

class _CopyWithImpl$Mutation$EditProfile$userEditProfile<TRes>
    implements CopyWith$Mutation$EditProfile$userEditProfile<TRes> {
  _CopyWithImpl$Mutation$EditProfile$userEditProfile(
    this._instance,
    this._then,
  );

  final Mutation$EditProfile$userEditProfile _instance;

  final TRes Function(Mutation$EditProfile$userEditProfile) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? user = _undefined,
    Object? problem = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$EditProfile$userEditProfile(
      user: user == _undefined
          ? _instance.user
          : (user as Mutation$EditProfile$userEditProfile$user?),
      problem: problem == _undefined
          ? _instance.problem
          : (problem as Mutation$EditProfile$userEditProfile$problem?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$EditProfile$userEditProfile$user<TRes> get user {
    final local$user = _instance.user;
    return local$user == null
        ? CopyWith$Mutation$EditProfile$userEditProfile$user.stub(
            _then(_instance),
          )
        : CopyWith$Mutation$EditProfile$userEditProfile$user(
            local$user,
            (e) => call(user: e),
          );
  }

  CopyWith$Mutation$EditProfile$userEditProfile$problem<TRes> get problem {
    final local$problem = _instance.problem;
    return local$problem == null
        ? CopyWith$Mutation$EditProfile$userEditProfile$problem.stub(
            _then(_instance),
          )
        : CopyWith$Mutation$EditProfile$userEditProfile$problem(
            local$problem,
            (e) => call(problem: e),
          );
  }
}

class _CopyWithStubImpl$Mutation$EditProfile$userEditProfile<TRes>
    implements CopyWith$Mutation$EditProfile$userEditProfile<TRes> {
  _CopyWithStubImpl$Mutation$EditProfile$userEditProfile(this._res);

  TRes _res;

  call({
    Mutation$EditProfile$userEditProfile$user? user,
    Mutation$EditProfile$userEditProfile$problem? problem,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$EditProfile$userEditProfile$user<TRes> get user =>
      CopyWith$Mutation$EditProfile$userEditProfile$user.stub(_res);

  CopyWith$Mutation$EditProfile$userEditProfile$problem<TRes> get problem =>
      CopyWith$Mutation$EditProfile$userEditProfile$problem.stub(_res);
}

class Mutation$EditProfile$userEditProfile$user {
  Mutation$EditProfile$userEditProfile$user({
    this.avatarUrl,
    this.birthDate,
    this.country,
    required this.createdAt,
    required this.email,
    this.firstName,
    this.gender,
    required this.id,
    this.lastName,
    this.middleName,
    this.phone,
    required this.updatedAt,
    this.$__typename = 'UserModel',
  });

  factory Mutation$EditProfile$userEditProfile$user.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$avatarUrl = json['avatarUrl'];
    final l$birthDate = json['birthDate'];
    final l$country = json['country'];
    final l$createdAt = json['createdAt'];
    final l$email = json['email'];
    final l$firstName = json['firstName'];
    final l$gender = json['gender'];
    final l$id = json['id'];
    final l$lastName = json['lastName'];
    final l$middleName = json['middleName'];
    final l$phone = json['phone'];
    final l$updatedAt = json['updatedAt'];
    final l$$__typename = json['__typename'];
    return Mutation$EditProfile$userEditProfile$user(
      avatarUrl: (l$avatarUrl as String?),
      birthDate: (l$birthDate as String?),
      country: (l$country as String?),
      createdAt: (l$createdAt as String),
      email: (l$email as String),
      firstName: (l$firstName as String?),
      gender: (l$gender as String?),
      id: (l$id as String),
      lastName: (l$lastName as String?),
      middleName: (l$middleName as String?),
      phone: (l$phone as String?),
      updatedAt: (l$updatedAt as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String? avatarUrl;

  final String? birthDate;

  final String? country;

  final String createdAt;

  final String email;

  final String? firstName;

  final String? gender;

  final String id;

  final String? lastName;

  final String? middleName;

  final String? phone;

  final String updatedAt;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$avatarUrl = avatarUrl;
    _resultData['avatarUrl'] = l$avatarUrl;
    final l$birthDate = birthDate;
    _resultData['birthDate'] = l$birthDate;
    final l$country = country;
    _resultData['country'] = l$country;
    final l$createdAt = createdAt;
    _resultData['createdAt'] = l$createdAt;
    final l$email = email;
    _resultData['email'] = l$email;
    final l$firstName = firstName;
    _resultData['firstName'] = l$firstName;
    final l$gender = gender;
    _resultData['gender'] = l$gender;
    final l$id = id;
    _resultData['id'] = l$id;
    final l$lastName = lastName;
    _resultData['lastName'] = l$lastName;
    final l$middleName = middleName;
    _resultData['middleName'] = l$middleName;
    final l$phone = phone;
    _resultData['phone'] = l$phone;
    final l$updatedAt = updatedAt;
    _resultData['updatedAt'] = l$updatedAt;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$avatarUrl = avatarUrl;
    final l$birthDate = birthDate;
    final l$country = country;
    final l$createdAt = createdAt;
    final l$email = email;
    final l$firstName = firstName;
    final l$gender = gender;
    final l$id = id;
    final l$lastName = lastName;
    final l$middleName = middleName;
    final l$phone = phone;
    final l$updatedAt = updatedAt;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$avatarUrl,
      l$birthDate,
      l$country,
      l$createdAt,
      l$email,
      l$firstName,
      l$gender,
      l$id,
      l$lastName,
      l$middleName,
      l$phone,
      l$updatedAt,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$EditProfile$userEditProfile$user ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$avatarUrl = avatarUrl;
    final lOther$avatarUrl = other.avatarUrl;
    if (l$avatarUrl != lOther$avatarUrl) {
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
    final l$createdAt = createdAt;
    final lOther$createdAt = other.createdAt;
    if (l$createdAt != lOther$createdAt) {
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
    final l$gender = gender;
    final lOther$gender = other.gender;
    if (l$gender != lOther$gender) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$lastName = lastName;
    final lOther$lastName = other.lastName;
    if (l$lastName != lOther$lastName) {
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

extension UtilityExtension$Mutation$EditProfile$userEditProfile$user
    on Mutation$EditProfile$userEditProfile$user {
  CopyWith$Mutation$EditProfile$userEditProfile$user<
    Mutation$EditProfile$userEditProfile$user
  >
  get copyWith =>
      CopyWith$Mutation$EditProfile$userEditProfile$user(this, (i) => i);
}

abstract class CopyWith$Mutation$EditProfile$userEditProfile$user<TRes> {
  factory CopyWith$Mutation$EditProfile$userEditProfile$user(
    Mutation$EditProfile$userEditProfile$user instance,
    TRes Function(Mutation$EditProfile$userEditProfile$user) then,
  ) = _CopyWithImpl$Mutation$EditProfile$userEditProfile$user;

  factory CopyWith$Mutation$EditProfile$userEditProfile$user.stub(TRes res) =
      _CopyWithStubImpl$Mutation$EditProfile$userEditProfile$user;

  TRes call({
    String? avatarUrl,
    String? birthDate,
    String? country,
    String? createdAt,
    String? email,
    String? firstName,
    String? gender,
    String? id,
    String? lastName,
    String? middleName,
    String? phone,
    String? updatedAt,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$EditProfile$userEditProfile$user<TRes>
    implements CopyWith$Mutation$EditProfile$userEditProfile$user<TRes> {
  _CopyWithImpl$Mutation$EditProfile$userEditProfile$user(
    this._instance,
    this._then,
  );

  final Mutation$EditProfile$userEditProfile$user _instance;

  final TRes Function(Mutation$EditProfile$userEditProfile$user) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? avatarUrl = _undefined,
    Object? birthDate = _undefined,
    Object? country = _undefined,
    Object? createdAt = _undefined,
    Object? email = _undefined,
    Object? firstName = _undefined,
    Object? gender = _undefined,
    Object? id = _undefined,
    Object? lastName = _undefined,
    Object? middleName = _undefined,
    Object? phone = _undefined,
    Object? updatedAt = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$EditProfile$userEditProfile$user(
      avatarUrl: avatarUrl == _undefined
          ? _instance.avatarUrl
          : (avatarUrl as String?),
      birthDate: birthDate == _undefined
          ? _instance.birthDate
          : (birthDate as String?),
      country: country == _undefined ? _instance.country : (country as String?),
      createdAt: createdAt == _undefined || createdAt == null
          ? _instance.createdAt
          : (createdAt as String),
      email: email == _undefined || email == null
          ? _instance.email
          : (email as String),
      firstName: firstName == _undefined
          ? _instance.firstName
          : (firstName as String?),
      gender: gender == _undefined ? _instance.gender : (gender as String?),
      id: id == _undefined || id == null ? _instance.id : (id as String),
      lastName: lastName == _undefined
          ? _instance.lastName
          : (lastName as String?),
      middleName: middleName == _undefined
          ? _instance.middleName
          : (middleName as String?),
      phone: phone == _undefined ? _instance.phone : (phone as String?),
      updatedAt: updatedAt == _undefined || updatedAt == null
          ? _instance.updatedAt
          : (updatedAt as String),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Mutation$EditProfile$userEditProfile$user<TRes>
    implements CopyWith$Mutation$EditProfile$userEditProfile$user<TRes> {
  _CopyWithStubImpl$Mutation$EditProfile$userEditProfile$user(this._res);

  TRes _res;

  call({
    String? avatarUrl,
    String? birthDate,
    String? country,
    String? createdAt,
    String? email,
    String? firstName,
    String? gender,
    String? id,
    String? lastName,
    String? middleName,
    String? phone,
    String? updatedAt,
    String? $__typename,
  }) => _res;
}

class Mutation$EditProfile$userEditProfile$problem {
  Mutation$EditProfile$userEditProfile$problem({required this.$__typename});

  factory Mutation$EditProfile$userEditProfile$problem.fromJson(
    Map<String, dynamic> json,
  ) {
    switch (json["__typename"] as String) {
      case "EmailAlreadyUsedProblem":
        return Mutation$EditProfile$userEditProfile$problem$$EmailAlreadyUsedProblem.fromJson(
          json,
        );

      case "PhoneAlreadyUsedProblem":
        return Mutation$EditProfile$userEditProfile$problem$$PhoneAlreadyUsedProblem.fromJson(
          json,
        );

      default:
        final l$$__typename = json['__typename'];
        return Mutation$EditProfile$userEditProfile$problem(
          $__typename: (l$$__typename as String),
        );
    }
  }

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$$__typename = $__typename;
    return Object.hashAll([l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$EditProfile$userEditProfile$problem ||
        runtimeType != other.runtimeType) {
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

extension UtilityExtension$Mutation$EditProfile$userEditProfile$problem
    on Mutation$EditProfile$userEditProfile$problem {
  CopyWith$Mutation$EditProfile$userEditProfile$problem<
    Mutation$EditProfile$userEditProfile$problem
  >
  get copyWith =>
      CopyWith$Mutation$EditProfile$userEditProfile$problem(this, (i) => i);

  _T when<_T>({
    required _T Function(
      Mutation$EditProfile$userEditProfile$problem$$EmailAlreadyUsedProblem,
    )
    emailAlreadyUsedProblem,
    required _T Function(
      Mutation$EditProfile$userEditProfile$problem$$PhoneAlreadyUsedProblem,
    )
    phoneAlreadyUsedProblem,
    required _T Function() orElse,
  }) {
    switch ($__typename) {
      case "EmailAlreadyUsedProblem":
        return emailAlreadyUsedProblem(
          this
              as Mutation$EditProfile$userEditProfile$problem$$EmailAlreadyUsedProblem,
        );

      case "PhoneAlreadyUsedProblem":
        return phoneAlreadyUsedProblem(
          this
              as Mutation$EditProfile$userEditProfile$problem$$PhoneAlreadyUsedProblem,
        );

      default:
        return orElse();
    }
  }

  _T maybeWhen<_T>({
    _T Function(
      Mutation$EditProfile$userEditProfile$problem$$EmailAlreadyUsedProblem,
    )?
    emailAlreadyUsedProblem,
    _T Function(
      Mutation$EditProfile$userEditProfile$problem$$PhoneAlreadyUsedProblem,
    )?
    phoneAlreadyUsedProblem,
    required _T Function() orElse,
  }) {
    switch ($__typename) {
      case "EmailAlreadyUsedProblem":
        if (emailAlreadyUsedProblem != null) {
          return emailAlreadyUsedProblem(
            this
                as Mutation$EditProfile$userEditProfile$problem$$EmailAlreadyUsedProblem,
          );
        } else {
          return orElse();
        }

      case "PhoneAlreadyUsedProblem":
        if (phoneAlreadyUsedProblem != null) {
          return phoneAlreadyUsedProblem(
            this
                as Mutation$EditProfile$userEditProfile$problem$$PhoneAlreadyUsedProblem,
          );
        } else {
          return orElse();
        }

      default:
        return orElse();
    }
  }
}

abstract class CopyWith$Mutation$EditProfile$userEditProfile$problem<TRes> {
  factory CopyWith$Mutation$EditProfile$userEditProfile$problem(
    Mutation$EditProfile$userEditProfile$problem instance,
    TRes Function(Mutation$EditProfile$userEditProfile$problem) then,
  ) = _CopyWithImpl$Mutation$EditProfile$userEditProfile$problem;

  factory CopyWith$Mutation$EditProfile$userEditProfile$problem.stub(TRes res) =
      _CopyWithStubImpl$Mutation$EditProfile$userEditProfile$problem;

  TRes call({String? $__typename});
}

class _CopyWithImpl$Mutation$EditProfile$userEditProfile$problem<TRes>
    implements CopyWith$Mutation$EditProfile$userEditProfile$problem<TRes> {
  _CopyWithImpl$Mutation$EditProfile$userEditProfile$problem(
    this._instance,
    this._then,
  );

  final Mutation$EditProfile$userEditProfile$problem _instance;

  final TRes Function(Mutation$EditProfile$userEditProfile$problem) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? $__typename = _undefined}) => _then(
    Mutation$EditProfile$userEditProfile$problem(
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Mutation$EditProfile$userEditProfile$problem<TRes>
    implements CopyWith$Mutation$EditProfile$userEditProfile$problem<TRes> {
  _CopyWithStubImpl$Mutation$EditProfile$userEditProfile$problem(this._res);

  TRes _res;

  call({String? $__typename}) => _res;
}

class Mutation$EditProfile$userEditProfile$problem$$EmailAlreadyUsedProblem
    implements Mutation$EditProfile$userEditProfile$problem {
  Mutation$EditProfile$userEditProfile$problem$$EmailAlreadyUsedProblem({
    required this.message,
    this.$__typename = 'EmailAlreadyUsedProblem',
  });

  factory Mutation$EditProfile$userEditProfile$problem$$EmailAlreadyUsedProblem.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$message = json['message'];
    final l$$__typename = json['__typename'];
    return Mutation$EditProfile$userEditProfile$problem$$EmailAlreadyUsedProblem(
      message: (l$message as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String message;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$message = message;
    _resultData['message'] = l$message;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$message = message;
    final l$$__typename = $__typename;
    return Object.hashAll([l$message, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Mutation$EditProfile$userEditProfile$problem$$EmailAlreadyUsedProblem ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$message = message;
    final lOther$message = other.message;
    if (l$message != lOther$message) {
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

extension UtilityExtension$Mutation$EditProfile$userEditProfile$problem$$EmailAlreadyUsedProblem
    on Mutation$EditProfile$userEditProfile$problem$$EmailAlreadyUsedProblem {
  CopyWith$Mutation$EditProfile$userEditProfile$problem$$EmailAlreadyUsedProblem<
    Mutation$EditProfile$userEditProfile$problem$$EmailAlreadyUsedProblem
  >
  get copyWith =>
      CopyWith$Mutation$EditProfile$userEditProfile$problem$$EmailAlreadyUsedProblem(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Mutation$EditProfile$userEditProfile$problem$$EmailAlreadyUsedProblem<
  TRes
> {
  factory CopyWith$Mutation$EditProfile$userEditProfile$problem$$EmailAlreadyUsedProblem(
    Mutation$EditProfile$userEditProfile$problem$$EmailAlreadyUsedProblem
    instance,
    TRes Function(
      Mutation$EditProfile$userEditProfile$problem$$EmailAlreadyUsedProblem,
    )
    then,
  ) = _CopyWithImpl$Mutation$EditProfile$userEditProfile$problem$$EmailAlreadyUsedProblem;

  factory CopyWith$Mutation$EditProfile$userEditProfile$problem$$EmailAlreadyUsedProblem.stub(
    TRes res,
  ) = _CopyWithStubImpl$Mutation$EditProfile$userEditProfile$problem$$EmailAlreadyUsedProblem;

  TRes call({String? message, String? $__typename});
}

class _CopyWithImpl$Mutation$EditProfile$userEditProfile$problem$$EmailAlreadyUsedProblem<
  TRes
>
    implements
        CopyWith$Mutation$EditProfile$userEditProfile$problem$$EmailAlreadyUsedProblem<
          TRes
        > {
  _CopyWithImpl$Mutation$EditProfile$userEditProfile$problem$$EmailAlreadyUsedProblem(
    this._instance,
    this._then,
  );

  final Mutation$EditProfile$userEditProfile$problem$$EmailAlreadyUsedProblem
  _instance;

  final TRes Function(
    Mutation$EditProfile$userEditProfile$problem$$EmailAlreadyUsedProblem,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? message = _undefined, Object? $__typename = _undefined}) =>
      _then(
        Mutation$EditProfile$userEditProfile$problem$$EmailAlreadyUsedProblem(
          message: message == _undefined || message == null
              ? _instance.message
              : (message as String),
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String),
        ),
      );
}

class _CopyWithStubImpl$Mutation$EditProfile$userEditProfile$problem$$EmailAlreadyUsedProblem<
  TRes
>
    implements
        CopyWith$Mutation$EditProfile$userEditProfile$problem$$EmailAlreadyUsedProblem<
          TRes
        > {
  _CopyWithStubImpl$Mutation$EditProfile$userEditProfile$problem$$EmailAlreadyUsedProblem(
    this._res,
  );

  TRes _res;

  call({String? message, String? $__typename}) => _res;
}

class Mutation$EditProfile$userEditProfile$problem$$PhoneAlreadyUsedProblem
    implements Mutation$EditProfile$userEditProfile$problem {
  Mutation$EditProfile$userEditProfile$problem$$PhoneAlreadyUsedProblem({
    required this.message,
    this.$__typename = 'PhoneAlreadyUsedProblem',
  });

  factory Mutation$EditProfile$userEditProfile$problem$$PhoneAlreadyUsedProblem.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$message = json['message'];
    final l$$__typename = json['__typename'];
    return Mutation$EditProfile$userEditProfile$problem$$PhoneAlreadyUsedProblem(
      message: (l$message as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String message;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$message = message;
    _resultData['message'] = l$message;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$message = message;
    final l$$__typename = $__typename;
    return Object.hashAll([l$message, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Mutation$EditProfile$userEditProfile$problem$$PhoneAlreadyUsedProblem ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$message = message;
    final lOther$message = other.message;
    if (l$message != lOther$message) {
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

extension UtilityExtension$Mutation$EditProfile$userEditProfile$problem$$PhoneAlreadyUsedProblem
    on Mutation$EditProfile$userEditProfile$problem$$PhoneAlreadyUsedProblem {
  CopyWith$Mutation$EditProfile$userEditProfile$problem$$PhoneAlreadyUsedProblem<
    Mutation$EditProfile$userEditProfile$problem$$PhoneAlreadyUsedProblem
  >
  get copyWith =>
      CopyWith$Mutation$EditProfile$userEditProfile$problem$$PhoneAlreadyUsedProblem(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Mutation$EditProfile$userEditProfile$problem$$PhoneAlreadyUsedProblem<
  TRes
> {
  factory CopyWith$Mutation$EditProfile$userEditProfile$problem$$PhoneAlreadyUsedProblem(
    Mutation$EditProfile$userEditProfile$problem$$PhoneAlreadyUsedProblem
    instance,
    TRes Function(
      Mutation$EditProfile$userEditProfile$problem$$PhoneAlreadyUsedProblem,
    )
    then,
  ) = _CopyWithImpl$Mutation$EditProfile$userEditProfile$problem$$PhoneAlreadyUsedProblem;

  factory CopyWith$Mutation$EditProfile$userEditProfile$problem$$PhoneAlreadyUsedProblem.stub(
    TRes res,
  ) = _CopyWithStubImpl$Mutation$EditProfile$userEditProfile$problem$$PhoneAlreadyUsedProblem;

  TRes call({String? message, String? $__typename});
}

class _CopyWithImpl$Mutation$EditProfile$userEditProfile$problem$$PhoneAlreadyUsedProblem<
  TRes
>
    implements
        CopyWith$Mutation$EditProfile$userEditProfile$problem$$PhoneAlreadyUsedProblem<
          TRes
        > {
  _CopyWithImpl$Mutation$EditProfile$userEditProfile$problem$$PhoneAlreadyUsedProblem(
    this._instance,
    this._then,
  );

  final Mutation$EditProfile$userEditProfile$problem$$PhoneAlreadyUsedProblem
  _instance;

  final TRes Function(
    Mutation$EditProfile$userEditProfile$problem$$PhoneAlreadyUsedProblem,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? message = _undefined, Object? $__typename = _undefined}) =>
      _then(
        Mutation$EditProfile$userEditProfile$problem$$PhoneAlreadyUsedProblem(
          message: message == _undefined || message == null
              ? _instance.message
              : (message as String),
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String),
        ),
      );
}

class _CopyWithStubImpl$Mutation$EditProfile$userEditProfile$problem$$PhoneAlreadyUsedProblem<
  TRes
>
    implements
        CopyWith$Mutation$EditProfile$userEditProfile$problem$$PhoneAlreadyUsedProblem<
          TRes
        > {
  _CopyWithStubImpl$Mutation$EditProfile$userEditProfile$problem$$PhoneAlreadyUsedProblem(
    this._res,
  );

  TRes _res;

  call({String? message, String? $__typename}) => _res;
}
