import '../../../graphql/schema.graphql.dart';
import 'package:gql/ast.dart';

class Variables$Mutation$SignIn {
  factory Variables$Mutation$SignIn({required Input$SignInRequest input}) =>
      Variables$Mutation$SignIn._({r'input': input});

  Variables$Mutation$SignIn._(this._$data);

  factory Variables$Mutation$SignIn.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$input = data['input'];
    result$data['input'] = Input$SignInRequest.fromJson(
      (l$input as Map<String, dynamic>),
    );
    return Variables$Mutation$SignIn._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$SignInRequest get input => (_$data['input'] as Input$SignInRequest);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$input = input;
    result$data['input'] = l$input.toJson();
    return result$data;
  }

  CopyWith$Variables$Mutation$SignIn<Variables$Mutation$SignIn> get copyWith =>
      CopyWith$Variables$Mutation$SignIn(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$SignIn ||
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

abstract class CopyWith$Variables$Mutation$SignIn<TRes> {
  factory CopyWith$Variables$Mutation$SignIn(
    Variables$Mutation$SignIn instance,
    TRes Function(Variables$Mutation$SignIn) then,
  ) = _CopyWithImpl$Variables$Mutation$SignIn;

  factory CopyWith$Variables$Mutation$SignIn.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$SignIn;

  TRes call({Input$SignInRequest? input});
}

class _CopyWithImpl$Variables$Mutation$SignIn<TRes>
    implements CopyWith$Variables$Mutation$SignIn<TRes> {
  _CopyWithImpl$Variables$Mutation$SignIn(this._instance, this._then);

  final Variables$Mutation$SignIn _instance;

  final TRes Function(Variables$Mutation$SignIn) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? input = _undefined}) => _then(
    Variables$Mutation$SignIn._({
      ..._instance._$data,
      if (input != _undefined && input != null)
        'input': (input as Input$SignInRequest),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$SignIn<TRes>
    implements CopyWith$Variables$Mutation$SignIn<TRes> {
  _CopyWithStubImpl$Variables$Mutation$SignIn(this._res);

  TRes _res;

  call({Input$SignInRequest? input}) => _res;
}

class Mutation$SignIn {
  Mutation$SignIn({required this.userSignIn, this.$__typename = 'Mutation'});

  factory Mutation$SignIn.fromJson(Map<String, dynamic> json) {
    final l$userSignIn = json['userSignIn'];
    final l$$__typename = json['__typename'];
    return Mutation$SignIn(
      userSignIn: Mutation$SignIn$userSignIn.fromJson(
        (l$userSignIn as Map<String, dynamic>),
      ),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$SignIn$userSignIn userSignIn;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$userSignIn = userSignIn;
    _resultData['userSignIn'] = l$userSignIn.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$userSignIn = userSignIn;
    final l$$__typename = $__typename;
    return Object.hashAll([l$userSignIn, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$SignIn || runtimeType != other.runtimeType) {
      return false;
    }
    final l$userSignIn = userSignIn;
    final lOther$userSignIn = other.userSignIn;
    if (l$userSignIn != lOther$userSignIn) {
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

extension UtilityExtension$Mutation$SignIn on Mutation$SignIn {
  CopyWith$Mutation$SignIn<Mutation$SignIn> get copyWith =>
      CopyWith$Mutation$SignIn(this, (i) => i);
}

abstract class CopyWith$Mutation$SignIn<TRes> {
  factory CopyWith$Mutation$SignIn(
    Mutation$SignIn instance,
    TRes Function(Mutation$SignIn) then,
  ) = _CopyWithImpl$Mutation$SignIn;

  factory CopyWith$Mutation$SignIn.stub(TRes res) =
      _CopyWithStubImpl$Mutation$SignIn;

  TRes call({Mutation$SignIn$userSignIn? userSignIn, String? $__typename});
  CopyWith$Mutation$SignIn$userSignIn<TRes> get userSignIn;
}

class _CopyWithImpl$Mutation$SignIn<TRes>
    implements CopyWith$Mutation$SignIn<TRes> {
  _CopyWithImpl$Mutation$SignIn(this._instance, this._then);

  final Mutation$SignIn _instance;

  final TRes Function(Mutation$SignIn) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? userSignIn = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$SignIn(
      userSignIn: userSignIn == _undefined || userSignIn == null
          ? _instance.userSignIn
          : (userSignIn as Mutation$SignIn$userSignIn),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$SignIn$userSignIn<TRes> get userSignIn {
    final local$userSignIn = _instance.userSignIn;
    return CopyWith$Mutation$SignIn$userSignIn(
      local$userSignIn,
      (e) => call(userSignIn: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$SignIn<TRes>
    implements CopyWith$Mutation$SignIn<TRes> {
  _CopyWithStubImpl$Mutation$SignIn(this._res);

  TRes _res;

  call({Mutation$SignIn$userSignIn? userSignIn, String? $__typename}) => _res;

  CopyWith$Mutation$SignIn$userSignIn<TRes> get userSignIn =>
      CopyWith$Mutation$SignIn$userSignIn.stub(_res);
}

const documentNodeMutationSignIn = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'SignIn'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'input')),
          type: NamedTypeNode(
            name: NameNode(value: 'SignInRequest'),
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
            name: NameNode(value: 'userSignIn'),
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
                  name: NameNode(value: 'token'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'user'),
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
  ],
);

class Mutation$SignIn$userSignIn {
  Mutation$SignIn$userSignIn({
    this.token,
    this.user,
    this.problem,
    this.$__typename = 'SignInResponse',
  });

  factory Mutation$SignIn$userSignIn.fromJson(Map<String, dynamic> json) {
    final l$token = json['token'];
    final l$user = json['user'];
    final l$problem = json['problem'];
    final l$$__typename = json['__typename'];
    return Mutation$SignIn$userSignIn(
      token: (l$token as String?),
      user: l$user == null
          ? null
          : Mutation$SignIn$userSignIn$user.fromJson(
              (l$user as Map<String, dynamic>),
            ),
      problem: l$problem == null
          ? null
          : Mutation$SignIn$userSignIn$problem.fromJson(
              (l$problem as Map<String, dynamic>),
            ),
      $__typename: (l$$__typename as String),
    );
  }

  final String? token;

  final Mutation$SignIn$userSignIn$user? user;

  final Mutation$SignIn$userSignIn$problem? problem;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$token = token;
    _resultData['token'] = l$token;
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
    final l$token = token;
    final l$user = user;
    final l$problem = problem;
    final l$$__typename = $__typename;
    return Object.hashAll([l$token, l$user, l$problem, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$SignIn$userSignIn ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$token = token;
    final lOther$token = other.token;
    if (l$token != lOther$token) {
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

extension UtilityExtension$Mutation$SignIn$userSignIn
    on Mutation$SignIn$userSignIn {
  CopyWith$Mutation$SignIn$userSignIn<Mutation$SignIn$userSignIn>
  get copyWith => CopyWith$Mutation$SignIn$userSignIn(this, (i) => i);
}

abstract class CopyWith$Mutation$SignIn$userSignIn<TRes> {
  factory CopyWith$Mutation$SignIn$userSignIn(
    Mutation$SignIn$userSignIn instance,
    TRes Function(Mutation$SignIn$userSignIn) then,
  ) = _CopyWithImpl$Mutation$SignIn$userSignIn;

  factory CopyWith$Mutation$SignIn$userSignIn.stub(TRes res) =
      _CopyWithStubImpl$Mutation$SignIn$userSignIn;

  TRes call({
    String? token,
    Mutation$SignIn$userSignIn$user? user,
    Mutation$SignIn$userSignIn$problem? problem,
    String? $__typename,
  });
  CopyWith$Mutation$SignIn$userSignIn$user<TRes> get user;
  CopyWith$Mutation$SignIn$userSignIn$problem<TRes> get problem;
}

class _CopyWithImpl$Mutation$SignIn$userSignIn<TRes>
    implements CopyWith$Mutation$SignIn$userSignIn<TRes> {
  _CopyWithImpl$Mutation$SignIn$userSignIn(this._instance, this._then);

  final Mutation$SignIn$userSignIn _instance;

  final TRes Function(Mutation$SignIn$userSignIn) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? token = _undefined,
    Object? user = _undefined,
    Object? problem = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$SignIn$userSignIn(
      token: token == _undefined ? _instance.token : (token as String?),
      user: user == _undefined
          ? _instance.user
          : (user as Mutation$SignIn$userSignIn$user?),
      problem: problem == _undefined
          ? _instance.problem
          : (problem as Mutation$SignIn$userSignIn$problem?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$SignIn$userSignIn$user<TRes> get user {
    final local$user = _instance.user;
    return local$user == null
        ? CopyWith$Mutation$SignIn$userSignIn$user.stub(_then(_instance))
        : CopyWith$Mutation$SignIn$userSignIn$user(
            local$user,
            (e) => call(user: e),
          );
  }

  CopyWith$Mutation$SignIn$userSignIn$problem<TRes> get problem {
    final local$problem = _instance.problem;
    return local$problem == null
        ? CopyWith$Mutation$SignIn$userSignIn$problem.stub(_then(_instance))
        : CopyWith$Mutation$SignIn$userSignIn$problem(
            local$problem,
            (e) => call(problem: e),
          );
  }
}

class _CopyWithStubImpl$Mutation$SignIn$userSignIn<TRes>
    implements CopyWith$Mutation$SignIn$userSignIn<TRes> {
  _CopyWithStubImpl$Mutation$SignIn$userSignIn(this._res);

  TRes _res;

  call({
    String? token,
    Mutation$SignIn$userSignIn$user? user,
    Mutation$SignIn$userSignIn$problem? problem,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$SignIn$userSignIn$user<TRes> get user =>
      CopyWith$Mutation$SignIn$userSignIn$user.stub(_res);

  CopyWith$Mutation$SignIn$userSignIn$problem<TRes> get problem =>
      CopyWith$Mutation$SignIn$userSignIn$problem.stub(_res);
}

class Mutation$SignIn$userSignIn$user {
  Mutation$SignIn$userSignIn$user({
    required this.id,
    required this.email,
    this.$__typename = 'UserModel',
  });

  factory Mutation$SignIn$userSignIn$user.fromJson(Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$email = json['email'];
    final l$$__typename = json['__typename'];
    return Mutation$SignIn$userSignIn$user(
      id: (l$id as String),
      email: (l$email as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String email;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$email = email;
    _resultData['email'] = l$email;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$email = email;
    final l$$__typename = $__typename;
    return Object.hashAll([l$id, l$email, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$SignIn$userSignIn$user ||
        runtimeType != other.runtimeType) {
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
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Mutation$SignIn$userSignIn$user
    on Mutation$SignIn$userSignIn$user {
  CopyWith$Mutation$SignIn$userSignIn$user<Mutation$SignIn$userSignIn$user>
  get copyWith => CopyWith$Mutation$SignIn$userSignIn$user(this, (i) => i);
}

abstract class CopyWith$Mutation$SignIn$userSignIn$user<TRes> {
  factory CopyWith$Mutation$SignIn$userSignIn$user(
    Mutation$SignIn$userSignIn$user instance,
    TRes Function(Mutation$SignIn$userSignIn$user) then,
  ) = _CopyWithImpl$Mutation$SignIn$userSignIn$user;

  factory CopyWith$Mutation$SignIn$userSignIn$user.stub(TRes res) =
      _CopyWithStubImpl$Mutation$SignIn$userSignIn$user;

  TRes call({String? id, String? email, String? $__typename});
}

class _CopyWithImpl$Mutation$SignIn$userSignIn$user<TRes>
    implements CopyWith$Mutation$SignIn$userSignIn$user<TRes> {
  _CopyWithImpl$Mutation$SignIn$userSignIn$user(this._instance, this._then);

  final Mutation$SignIn$userSignIn$user _instance;

  final TRes Function(Mutation$SignIn$userSignIn$user) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? email = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$SignIn$userSignIn$user(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      email: email == _undefined || email == null
          ? _instance.email
          : (email as String),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Mutation$SignIn$userSignIn$user<TRes>
    implements CopyWith$Mutation$SignIn$userSignIn$user<TRes> {
  _CopyWithStubImpl$Mutation$SignIn$userSignIn$user(this._res);

  TRes _res;

  call({String? id, String? email, String? $__typename}) => _res;
}

class Mutation$SignIn$userSignIn$problem {
  Mutation$SignIn$userSignIn$problem({
    required this.message,
    this.$__typename = 'EmailOrPasswordIncorrectProblem',
  });

  factory Mutation$SignIn$userSignIn$problem.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$message = json['message'];
    final l$$__typename = json['__typename'];
    return Mutation$SignIn$userSignIn$problem(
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
    if (other is! Mutation$SignIn$userSignIn$problem ||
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

extension UtilityExtension$Mutation$SignIn$userSignIn$problem
    on Mutation$SignIn$userSignIn$problem {
  CopyWith$Mutation$SignIn$userSignIn$problem<
    Mutation$SignIn$userSignIn$problem
  >
  get copyWith => CopyWith$Mutation$SignIn$userSignIn$problem(this, (i) => i);
}

abstract class CopyWith$Mutation$SignIn$userSignIn$problem<TRes> {
  factory CopyWith$Mutation$SignIn$userSignIn$problem(
    Mutation$SignIn$userSignIn$problem instance,
    TRes Function(Mutation$SignIn$userSignIn$problem) then,
  ) = _CopyWithImpl$Mutation$SignIn$userSignIn$problem;

  factory CopyWith$Mutation$SignIn$userSignIn$problem.stub(TRes res) =
      _CopyWithStubImpl$Mutation$SignIn$userSignIn$problem;

  TRes call({String? message, String? $__typename});
}

class _CopyWithImpl$Mutation$SignIn$userSignIn$problem<TRes>
    implements CopyWith$Mutation$SignIn$userSignIn$problem<TRes> {
  _CopyWithImpl$Mutation$SignIn$userSignIn$problem(this._instance, this._then);

  final Mutation$SignIn$userSignIn$problem _instance;

  final TRes Function(Mutation$SignIn$userSignIn$problem) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? message = _undefined, Object? $__typename = _undefined}) =>
      _then(
        Mutation$SignIn$userSignIn$problem(
          message: message == _undefined || message == null
              ? _instance.message
              : (message as String),
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String),
        ),
      );
}

class _CopyWithStubImpl$Mutation$SignIn$userSignIn$problem<TRes>
    implements CopyWith$Mutation$SignIn$userSignIn$problem<TRes> {
  _CopyWithStubImpl$Mutation$SignIn$userSignIn$problem(this._res);

  TRes _res;

  call({String? message, String? $__typename}) => _res;
}

class Variables$Mutation$SignUp {
  factory Variables$Mutation$SignUp({required Input$SignUpRequest input}) =>
      Variables$Mutation$SignUp._({r'input': input});

  Variables$Mutation$SignUp._(this._$data);

  factory Variables$Mutation$SignUp.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$input = data['input'];
    result$data['input'] = Input$SignUpRequest.fromJson(
      (l$input as Map<String, dynamic>),
    );
    return Variables$Mutation$SignUp._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$SignUpRequest get input => (_$data['input'] as Input$SignUpRequest);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$input = input;
    result$data['input'] = l$input.toJson();
    return result$data;
  }

  CopyWith$Variables$Mutation$SignUp<Variables$Mutation$SignUp> get copyWith =>
      CopyWith$Variables$Mutation$SignUp(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$SignUp ||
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

abstract class CopyWith$Variables$Mutation$SignUp<TRes> {
  factory CopyWith$Variables$Mutation$SignUp(
    Variables$Mutation$SignUp instance,
    TRes Function(Variables$Mutation$SignUp) then,
  ) = _CopyWithImpl$Variables$Mutation$SignUp;

  factory CopyWith$Variables$Mutation$SignUp.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$SignUp;

  TRes call({Input$SignUpRequest? input});
}

class _CopyWithImpl$Variables$Mutation$SignUp<TRes>
    implements CopyWith$Variables$Mutation$SignUp<TRes> {
  _CopyWithImpl$Variables$Mutation$SignUp(this._instance, this._then);

  final Variables$Mutation$SignUp _instance;

  final TRes Function(Variables$Mutation$SignUp) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? input = _undefined}) => _then(
    Variables$Mutation$SignUp._({
      ..._instance._$data,
      if (input != _undefined && input != null)
        'input': (input as Input$SignUpRequest),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$SignUp<TRes>
    implements CopyWith$Variables$Mutation$SignUp<TRes> {
  _CopyWithStubImpl$Variables$Mutation$SignUp(this._res);

  TRes _res;

  call({Input$SignUpRequest? input}) => _res;
}

class Mutation$SignUp {
  Mutation$SignUp({required this.userSignUp, this.$__typename = 'Mutation'});

  factory Mutation$SignUp.fromJson(Map<String, dynamic> json) {
    final l$userSignUp = json['userSignUp'];
    final l$$__typename = json['__typename'];
    return Mutation$SignUp(
      userSignUp: Mutation$SignUp$userSignUp.fromJson(
        (l$userSignUp as Map<String, dynamic>),
      ),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$SignUp$userSignUp userSignUp;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$userSignUp = userSignUp;
    _resultData['userSignUp'] = l$userSignUp.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$userSignUp = userSignUp;
    final l$$__typename = $__typename;
    return Object.hashAll([l$userSignUp, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$SignUp || runtimeType != other.runtimeType) {
      return false;
    }
    final l$userSignUp = userSignUp;
    final lOther$userSignUp = other.userSignUp;
    if (l$userSignUp != lOther$userSignUp) {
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

extension UtilityExtension$Mutation$SignUp on Mutation$SignUp {
  CopyWith$Mutation$SignUp<Mutation$SignUp> get copyWith =>
      CopyWith$Mutation$SignUp(this, (i) => i);
}

abstract class CopyWith$Mutation$SignUp<TRes> {
  factory CopyWith$Mutation$SignUp(
    Mutation$SignUp instance,
    TRes Function(Mutation$SignUp) then,
  ) = _CopyWithImpl$Mutation$SignUp;

  factory CopyWith$Mutation$SignUp.stub(TRes res) =
      _CopyWithStubImpl$Mutation$SignUp;

  TRes call({Mutation$SignUp$userSignUp? userSignUp, String? $__typename});
  CopyWith$Mutation$SignUp$userSignUp<TRes> get userSignUp;
}

class _CopyWithImpl$Mutation$SignUp<TRes>
    implements CopyWith$Mutation$SignUp<TRes> {
  _CopyWithImpl$Mutation$SignUp(this._instance, this._then);

  final Mutation$SignUp _instance;

  final TRes Function(Mutation$SignUp) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? userSignUp = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$SignUp(
      userSignUp: userSignUp == _undefined || userSignUp == null
          ? _instance.userSignUp
          : (userSignUp as Mutation$SignUp$userSignUp),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$SignUp$userSignUp<TRes> get userSignUp {
    final local$userSignUp = _instance.userSignUp;
    return CopyWith$Mutation$SignUp$userSignUp(
      local$userSignUp,
      (e) => call(userSignUp: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$SignUp<TRes>
    implements CopyWith$Mutation$SignUp<TRes> {
  _CopyWithStubImpl$Mutation$SignUp(this._res);

  TRes _res;

  call({Mutation$SignUp$userSignUp? userSignUp, String? $__typename}) => _res;

  CopyWith$Mutation$SignUp$userSignUp<TRes> get userSignUp =>
      CopyWith$Mutation$SignUp$userSignUp.stub(_res);
}

const documentNodeMutationSignUp = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'SignUp'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'input')),
          type: NamedTypeNode(
            name: NameNode(value: 'SignUpRequest'),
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
            name: NameNode(value: 'userSignUp'),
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
                  name: NameNode(value: 'token'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'user'),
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
  ],
);

class Mutation$SignUp$userSignUp {
  Mutation$SignUp$userSignUp({
    this.token,
    this.user,
    this.problem,
    this.$__typename = 'SignUpResponse',
  });

  factory Mutation$SignUp$userSignUp.fromJson(Map<String, dynamic> json) {
    final l$token = json['token'];
    final l$user = json['user'];
    final l$problem = json['problem'];
    final l$$__typename = json['__typename'];
    return Mutation$SignUp$userSignUp(
      token: (l$token as String?),
      user: l$user == null
          ? null
          : Mutation$SignUp$userSignUp$user.fromJson(
              (l$user as Map<String, dynamic>),
            ),
      problem: l$problem == null
          ? null
          : Mutation$SignUp$userSignUp$problem.fromJson(
              (l$problem as Map<String, dynamic>),
            ),
      $__typename: (l$$__typename as String),
    );
  }

  final String? token;

  final Mutation$SignUp$userSignUp$user? user;

  final Mutation$SignUp$userSignUp$problem? problem;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$token = token;
    _resultData['token'] = l$token;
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
    final l$token = token;
    final l$user = user;
    final l$problem = problem;
    final l$$__typename = $__typename;
    return Object.hashAll([l$token, l$user, l$problem, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$SignUp$userSignUp ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$token = token;
    final lOther$token = other.token;
    if (l$token != lOther$token) {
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

extension UtilityExtension$Mutation$SignUp$userSignUp
    on Mutation$SignUp$userSignUp {
  CopyWith$Mutation$SignUp$userSignUp<Mutation$SignUp$userSignUp>
  get copyWith => CopyWith$Mutation$SignUp$userSignUp(this, (i) => i);
}

abstract class CopyWith$Mutation$SignUp$userSignUp<TRes> {
  factory CopyWith$Mutation$SignUp$userSignUp(
    Mutation$SignUp$userSignUp instance,
    TRes Function(Mutation$SignUp$userSignUp) then,
  ) = _CopyWithImpl$Mutation$SignUp$userSignUp;

  factory CopyWith$Mutation$SignUp$userSignUp.stub(TRes res) =
      _CopyWithStubImpl$Mutation$SignUp$userSignUp;

  TRes call({
    String? token,
    Mutation$SignUp$userSignUp$user? user,
    Mutation$SignUp$userSignUp$problem? problem,
    String? $__typename,
  });
  CopyWith$Mutation$SignUp$userSignUp$user<TRes> get user;
  CopyWith$Mutation$SignUp$userSignUp$problem<TRes> get problem;
}

class _CopyWithImpl$Mutation$SignUp$userSignUp<TRes>
    implements CopyWith$Mutation$SignUp$userSignUp<TRes> {
  _CopyWithImpl$Mutation$SignUp$userSignUp(this._instance, this._then);

  final Mutation$SignUp$userSignUp _instance;

  final TRes Function(Mutation$SignUp$userSignUp) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? token = _undefined,
    Object? user = _undefined,
    Object? problem = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$SignUp$userSignUp(
      token: token == _undefined ? _instance.token : (token as String?),
      user: user == _undefined
          ? _instance.user
          : (user as Mutation$SignUp$userSignUp$user?),
      problem: problem == _undefined
          ? _instance.problem
          : (problem as Mutation$SignUp$userSignUp$problem?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$SignUp$userSignUp$user<TRes> get user {
    final local$user = _instance.user;
    return local$user == null
        ? CopyWith$Mutation$SignUp$userSignUp$user.stub(_then(_instance))
        : CopyWith$Mutation$SignUp$userSignUp$user(
            local$user,
            (e) => call(user: e),
          );
  }

  CopyWith$Mutation$SignUp$userSignUp$problem<TRes> get problem {
    final local$problem = _instance.problem;
    return local$problem == null
        ? CopyWith$Mutation$SignUp$userSignUp$problem.stub(_then(_instance))
        : CopyWith$Mutation$SignUp$userSignUp$problem(
            local$problem,
            (e) => call(problem: e),
          );
  }
}

class _CopyWithStubImpl$Mutation$SignUp$userSignUp<TRes>
    implements CopyWith$Mutation$SignUp$userSignUp<TRes> {
  _CopyWithStubImpl$Mutation$SignUp$userSignUp(this._res);

  TRes _res;

  call({
    String? token,
    Mutation$SignUp$userSignUp$user? user,
    Mutation$SignUp$userSignUp$problem? problem,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$SignUp$userSignUp$user<TRes> get user =>
      CopyWith$Mutation$SignUp$userSignUp$user.stub(_res);

  CopyWith$Mutation$SignUp$userSignUp$problem<TRes> get problem =>
      CopyWith$Mutation$SignUp$userSignUp$problem.stub(_res);
}

class Mutation$SignUp$userSignUp$user {
  Mutation$SignUp$userSignUp$user({
    required this.id,
    required this.email,
    this.$__typename = 'UserModel',
  });

  factory Mutation$SignUp$userSignUp$user.fromJson(Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$email = json['email'];
    final l$$__typename = json['__typename'];
    return Mutation$SignUp$userSignUp$user(
      id: (l$id as String),
      email: (l$email as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String email;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$email = email;
    _resultData['email'] = l$email;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$email = email;
    final l$$__typename = $__typename;
    return Object.hashAll([l$id, l$email, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$SignUp$userSignUp$user ||
        runtimeType != other.runtimeType) {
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
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Mutation$SignUp$userSignUp$user
    on Mutation$SignUp$userSignUp$user {
  CopyWith$Mutation$SignUp$userSignUp$user<Mutation$SignUp$userSignUp$user>
  get copyWith => CopyWith$Mutation$SignUp$userSignUp$user(this, (i) => i);
}

abstract class CopyWith$Mutation$SignUp$userSignUp$user<TRes> {
  factory CopyWith$Mutation$SignUp$userSignUp$user(
    Mutation$SignUp$userSignUp$user instance,
    TRes Function(Mutation$SignUp$userSignUp$user) then,
  ) = _CopyWithImpl$Mutation$SignUp$userSignUp$user;

  factory CopyWith$Mutation$SignUp$userSignUp$user.stub(TRes res) =
      _CopyWithStubImpl$Mutation$SignUp$userSignUp$user;

  TRes call({String? id, String? email, String? $__typename});
}

class _CopyWithImpl$Mutation$SignUp$userSignUp$user<TRes>
    implements CopyWith$Mutation$SignUp$userSignUp$user<TRes> {
  _CopyWithImpl$Mutation$SignUp$userSignUp$user(this._instance, this._then);

  final Mutation$SignUp$userSignUp$user _instance;

  final TRes Function(Mutation$SignUp$userSignUp$user) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? email = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$SignUp$userSignUp$user(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      email: email == _undefined || email == null
          ? _instance.email
          : (email as String),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Mutation$SignUp$userSignUp$user<TRes>
    implements CopyWith$Mutation$SignUp$userSignUp$user<TRes> {
  _CopyWithStubImpl$Mutation$SignUp$userSignUp$user(this._res);

  TRes _res;

  call({String? id, String? email, String? $__typename}) => _res;
}

class Mutation$SignUp$userSignUp$problem {
  Mutation$SignUp$userSignUp$problem({
    required this.message,
    this.$__typename = 'EmailAlreadyUsedProblem',
  });

  factory Mutation$SignUp$userSignUp$problem.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$message = json['message'];
    final l$$__typename = json['__typename'];
    return Mutation$SignUp$userSignUp$problem(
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
    if (other is! Mutation$SignUp$userSignUp$problem ||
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

extension UtilityExtension$Mutation$SignUp$userSignUp$problem
    on Mutation$SignUp$userSignUp$problem {
  CopyWith$Mutation$SignUp$userSignUp$problem<
    Mutation$SignUp$userSignUp$problem
  >
  get copyWith => CopyWith$Mutation$SignUp$userSignUp$problem(this, (i) => i);
}

abstract class CopyWith$Mutation$SignUp$userSignUp$problem<TRes> {
  factory CopyWith$Mutation$SignUp$userSignUp$problem(
    Mutation$SignUp$userSignUp$problem instance,
    TRes Function(Mutation$SignUp$userSignUp$problem) then,
  ) = _CopyWithImpl$Mutation$SignUp$userSignUp$problem;

  factory CopyWith$Mutation$SignUp$userSignUp$problem.stub(TRes res) =
      _CopyWithStubImpl$Mutation$SignUp$userSignUp$problem;

  TRes call({String? message, String? $__typename});
}

class _CopyWithImpl$Mutation$SignUp$userSignUp$problem<TRes>
    implements CopyWith$Mutation$SignUp$userSignUp$problem<TRes> {
  _CopyWithImpl$Mutation$SignUp$userSignUp$problem(this._instance, this._then);

  final Mutation$SignUp$userSignUp$problem _instance;

  final TRes Function(Mutation$SignUp$userSignUp$problem) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? message = _undefined, Object? $__typename = _undefined}) =>
      _then(
        Mutation$SignUp$userSignUp$problem(
          message: message == _undefined || message == null
              ? _instance.message
              : (message as String),
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String),
        ),
      );
}

class _CopyWithStubImpl$Mutation$SignUp$userSignUp$problem<TRes>
    implements CopyWith$Mutation$SignUp$userSignUp$problem<TRes> {
  _CopyWithStubImpl$Mutation$SignUp$userSignUp$problem(this._res);

  TRes _res;

  call({String? message, String? $__typename}) => _res;
}
