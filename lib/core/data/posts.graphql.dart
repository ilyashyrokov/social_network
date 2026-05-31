import '../../graphql/schema.graphql.dart';
import 'graphql/post_fields.graphql.dart';
import 'package:gql/ast.dart';

class Fragment$PostFields {
  Fragment$PostFields({
    required this.id,
    required this.title,
    required this.description,
    required this.mediaUrl,
    required this.likesCount,
    required this.isLiked,
    required this.createdAt,
    required this.author,
    this.$__typename = 'PostModel',
  });

  factory Fragment$PostFields.fromJson(Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$title = json['title'];
    final l$description = json['description'];
    final l$mediaUrl = json['mediaUrl'];
    final l$likesCount = json['likesCount'];
    final l$isLiked = json['isLiked'];
    final l$createdAt = json['createdAt'];
    final l$author = json['author'];
    final l$$__typename = json['__typename'];
    return Fragment$PostFields(
      id: (l$id as String),
      title: (l$title as String),
      description: (l$description as String),
      mediaUrl: (l$mediaUrl as String),
      likesCount: (l$likesCount as num).toDouble(),
      isLiked: (l$isLiked as bool),
      createdAt: (l$createdAt as String),
      author: Fragment$PostFields$author.fromJson(
        (l$author as Map<String, dynamic>),
      ),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String title;

  final String description;

  final String mediaUrl;

  final double likesCount;

  final bool isLiked;

  final String createdAt;

  final Fragment$PostFields$author author;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$title = title;
    _resultData['title'] = l$title;
    final l$description = description;
    _resultData['description'] = l$description;
    final l$mediaUrl = mediaUrl;
    _resultData['mediaUrl'] = l$mediaUrl;
    final l$likesCount = likesCount;
    _resultData['likesCount'] = l$likesCount;
    final l$isLiked = isLiked;
    _resultData['isLiked'] = l$isLiked;
    final l$createdAt = createdAt;
    _resultData['createdAt'] = l$createdAt;
    final l$author = author;
    _resultData['author'] = l$author.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$title = title;
    final l$description = description;
    final l$mediaUrl = mediaUrl;
    final l$likesCount = likesCount;
    final l$isLiked = isLiked;
    final l$createdAt = createdAt;
    final l$author = author;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$title,
      l$description,
      l$mediaUrl,
      l$likesCount,
      l$isLiked,
      l$createdAt,
      l$author,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$PostFields || runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$title = title;
    final lOther$title = other.title;
    if (l$title != lOther$title) {
      return false;
    }
    final l$description = description;
    final lOther$description = other.description;
    if (l$description != lOther$description) {
      return false;
    }
    final l$mediaUrl = mediaUrl;
    final lOther$mediaUrl = other.mediaUrl;
    if (l$mediaUrl != lOther$mediaUrl) {
      return false;
    }
    final l$likesCount = likesCount;
    final lOther$likesCount = other.likesCount;
    if (l$likesCount != lOther$likesCount) {
      return false;
    }
    final l$isLiked = isLiked;
    final lOther$isLiked = other.isLiked;
    if (l$isLiked != lOther$isLiked) {
      return false;
    }
    final l$createdAt = createdAt;
    final lOther$createdAt = other.createdAt;
    if (l$createdAt != lOther$createdAt) {
      return false;
    }
    final l$author = author;
    final lOther$author = other.author;
    if (l$author != lOther$author) {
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

extension UtilityExtension$Fragment$PostFields on Fragment$PostFields {
  CopyWith$Fragment$PostFields<Fragment$PostFields> get copyWith =>
      CopyWith$Fragment$PostFields(this, (i) => i);
}

abstract class CopyWith$Fragment$PostFields<TRes> {
  factory CopyWith$Fragment$PostFields(
    Fragment$PostFields instance,
    TRes Function(Fragment$PostFields) then,
  ) = _CopyWithImpl$Fragment$PostFields;

  factory CopyWith$Fragment$PostFields.stub(TRes res) =
      _CopyWithStubImpl$Fragment$PostFields;

  TRes call({
    String? id,
    String? title,
    String? description,
    String? mediaUrl,
    double? likesCount,
    bool? isLiked,
    String? createdAt,
    Fragment$PostFields$author? author,
    String? $__typename,
  });
  CopyWith$Fragment$PostFields$author<TRes> get author;
}

class _CopyWithImpl$Fragment$PostFields<TRes>
    implements CopyWith$Fragment$PostFields<TRes> {
  _CopyWithImpl$Fragment$PostFields(this._instance, this._then);

  final Fragment$PostFields _instance;

  final TRes Function(Fragment$PostFields) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? title = _undefined,
    Object? description = _undefined,
    Object? mediaUrl = _undefined,
    Object? likesCount = _undefined,
    Object? isLiked = _undefined,
    Object? createdAt = _undefined,
    Object? author = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Fragment$PostFields(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      title: title == _undefined || title == null
          ? _instance.title
          : (title as String),
      description: description == _undefined || description == null
          ? _instance.description
          : (description as String),
      mediaUrl: mediaUrl == _undefined || mediaUrl == null
          ? _instance.mediaUrl
          : (mediaUrl as String),
      likesCount: likesCount == _undefined || likesCount == null
          ? _instance.likesCount
          : (likesCount as double),
      isLiked: isLiked == _undefined || isLiked == null
          ? _instance.isLiked
          : (isLiked as bool),
      createdAt: createdAt == _undefined || createdAt == null
          ? _instance.createdAt
          : (createdAt as String),
      author: author == _undefined || author == null
          ? _instance.author
          : (author as Fragment$PostFields$author),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Fragment$PostFields$author<TRes> get author {
    final local$author = _instance.author;
    return CopyWith$Fragment$PostFields$author(
      local$author,
      (e) => call(author: e),
    );
  }
}

class _CopyWithStubImpl$Fragment$PostFields<TRes>
    implements CopyWith$Fragment$PostFields<TRes> {
  _CopyWithStubImpl$Fragment$PostFields(this._res);

  TRes _res;

  call({
    String? id,
    String? title,
    String? description,
    String? mediaUrl,
    double? likesCount,
    bool? isLiked,
    String? createdAt,
    Fragment$PostFields$author? author,
    String? $__typename,
  }) => _res;

  CopyWith$Fragment$PostFields$author<TRes> get author =>
      CopyWith$Fragment$PostFields$author.stub(_res);
}

const fragmentDefinitionPostFields = FragmentDefinitionNode(
  name: NameNode(value: 'PostFields'),
  typeCondition: TypeConditionNode(
    on: NamedTypeNode(name: NameNode(value: 'PostModel'), isNonNull: false),
  ),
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
        name: NameNode(value: 'title'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'description'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'mediaUrl'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'likesCount'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'isLiked'),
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
        name: NameNode(value: 'author'),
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
);
const documentNodeFragmentPostFields = DocumentNode(
  definitions: [fragmentDefinitionPostFields],
);

class Fragment$PostFields$author {
  Fragment$PostFields$author({
    required this.id,
    this.firstName,
    this.lastName,
    this.avatarUrl,
    this.$__typename = 'UserModel',
  });

  factory Fragment$PostFields$author.fromJson(Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$firstName = json['firstName'];
    final l$lastName = json['lastName'];
    final l$avatarUrl = json['avatarUrl'];
    final l$$__typename = json['__typename'];
    return Fragment$PostFields$author(
      id: (l$id as String),
      firstName: (l$firstName as String?),
      lastName: (l$lastName as String?),
      avatarUrl: (l$avatarUrl as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String? firstName;

  final String? lastName;

  final String? avatarUrl;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$firstName = firstName;
    _resultData['firstName'] = l$firstName;
    final l$lastName = lastName;
    _resultData['lastName'] = l$lastName;
    final l$avatarUrl = avatarUrl;
    _resultData['avatarUrl'] = l$avatarUrl;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$firstName = firstName;
    final l$lastName = lastName;
    final l$avatarUrl = avatarUrl;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$firstName,
      l$lastName,
      l$avatarUrl,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$PostFields$author ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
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
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Fragment$PostFields$author
    on Fragment$PostFields$author {
  CopyWith$Fragment$PostFields$author<Fragment$PostFields$author>
  get copyWith => CopyWith$Fragment$PostFields$author(this, (i) => i);
}

abstract class CopyWith$Fragment$PostFields$author<TRes> {
  factory CopyWith$Fragment$PostFields$author(
    Fragment$PostFields$author instance,
    TRes Function(Fragment$PostFields$author) then,
  ) = _CopyWithImpl$Fragment$PostFields$author;

  factory CopyWith$Fragment$PostFields$author.stub(TRes res) =
      _CopyWithStubImpl$Fragment$PostFields$author;

  TRes call({
    String? id,
    String? firstName,
    String? lastName,
    String? avatarUrl,
    String? $__typename,
  });
}

class _CopyWithImpl$Fragment$PostFields$author<TRes>
    implements CopyWith$Fragment$PostFields$author<TRes> {
  _CopyWithImpl$Fragment$PostFields$author(this._instance, this._then);

  final Fragment$PostFields$author _instance;

  final TRes Function(Fragment$PostFields$author) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? firstName = _undefined,
    Object? lastName = _undefined,
    Object? avatarUrl = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Fragment$PostFields$author(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      firstName: firstName == _undefined
          ? _instance.firstName
          : (firstName as String?),
      lastName: lastName == _undefined
          ? _instance.lastName
          : (lastName as String?),
      avatarUrl: avatarUrl == _undefined
          ? _instance.avatarUrl
          : (avatarUrl as String?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Fragment$PostFields$author<TRes>
    implements CopyWith$Fragment$PostFields$author<TRes> {
  _CopyWithStubImpl$Fragment$PostFields$author(this._res);

  TRes _res;

  call({
    String? id,
    String? firstName,
    String? lastName,
    String? avatarUrl,
    String? $__typename,
  }) => _res;
}

class Variables$Query$GetPosts {
  factory Variables$Query$GetPosts({required Input$FindPostsRequest input}) =>
      Variables$Query$GetPosts._({r'input': input});

  Variables$Query$GetPosts._(this._$data);

  factory Variables$Query$GetPosts.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$input = data['input'];
    result$data['input'] = Input$FindPostsRequest.fromJson(
      (l$input as Map<String, dynamic>),
    );
    return Variables$Query$GetPosts._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$FindPostsRequest get input =>
      (_$data['input'] as Input$FindPostsRequest);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$input = input;
    result$data['input'] = l$input.toJson();
    return result$data;
  }

  CopyWith$Variables$Query$GetPosts<Variables$Query$GetPosts> get copyWith =>
      CopyWith$Variables$Query$GetPosts(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$GetPosts ||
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

abstract class CopyWith$Variables$Query$GetPosts<TRes> {
  factory CopyWith$Variables$Query$GetPosts(
    Variables$Query$GetPosts instance,
    TRes Function(Variables$Query$GetPosts) then,
  ) = _CopyWithImpl$Variables$Query$GetPosts;

  factory CopyWith$Variables$Query$GetPosts.stub(TRes res) =
      _CopyWithStubImpl$Variables$Query$GetPosts;

  TRes call({Input$FindPostsRequest? input});
}

class _CopyWithImpl$Variables$Query$GetPosts<TRes>
    implements CopyWith$Variables$Query$GetPosts<TRes> {
  _CopyWithImpl$Variables$Query$GetPosts(this._instance, this._then);

  final Variables$Query$GetPosts _instance;

  final TRes Function(Variables$Query$GetPosts) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? input = _undefined}) => _then(
    Variables$Query$GetPosts._({
      ..._instance._$data,
      if (input != _undefined && input != null)
        'input': (input as Input$FindPostsRequest),
    }),
  );
}

class _CopyWithStubImpl$Variables$Query$GetPosts<TRes>
    implements CopyWith$Variables$Query$GetPosts<TRes> {
  _CopyWithStubImpl$Variables$Query$GetPosts(this._res);

  TRes _res;

  call({Input$FindPostsRequest? input}) => _res;
}

class Query$GetPosts {
  Query$GetPosts({required this.posts, this.$__typename = 'Query'});

  factory Query$GetPosts.fromJson(Map<String, dynamic> json) {
    final l$posts = json['posts'];
    final l$$__typename = json['__typename'];
    return Query$GetPosts(
      posts: Query$GetPosts$posts.fromJson((l$posts as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$GetPosts$posts posts;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$posts = posts;
    _resultData['posts'] = l$posts.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$posts = posts;
    final l$$__typename = $__typename;
    return Object.hashAll([l$posts, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetPosts || runtimeType != other.runtimeType) {
      return false;
    }
    final l$posts = posts;
    final lOther$posts = other.posts;
    if (l$posts != lOther$posts) {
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

extension UtilityExtension$Query$GetPosts on Query$GetPosts {
  CopyWith$Query$GetPosts<Query$GetPosts> get copyWith =>
      CopyWith$Query$GetPosts(this, (i) => i);
}

abstract class CopyWith$Query$GetPosts<TRes> {
  factory CopyWith$Query$GetPosts(
    Query$GetPosts instance,
    TRes Function(Query$GetPosts) then,
  ) = _CopyWithImpl$Query$GetPosts;

  factory CopyWith$Query$GetPosts.stub(TRes res) =
      _CopyWithStubImpl$Query$GetPosts;

  TRes call({Query$GetPosts$posts? posts, String? $__typename});
  CopyWith$Query$GetPosts$posts<TRes> get posts;
}

class _CopyWithImpl$Query$GetPosts<TRes>
    implements CopyWith$Query$GetPosts<TRes> {
  _CopyWithImpl$Query$GetPosts(this._instance, this._then);

  final Query$GetPosts _instance;

  final TRes Function(Query$GetPosts) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? posts = _undefined, Object? $__typename = _undefined}) =>
      _then(
        Query$GetPosts(
          posts: posts == _undefined || posts == null
              ? _instance.posts
              : (posts as Query$GetPosts$posts),
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String),
        ),
      );

  CopyWith$Query$GetPosts$posts<TRes> get posts {
    final local$posts = _instance.posts;
    return CopyWith$Query$GetPosts$posts(local$posts, (e) => call(posts: e));
  }
}

class _CopyWithStubImpl$Query$GetPosts<TRes>
    implements CopyWith$Query$GetPosts<TRes> {
  _CopyWithStubImpl$Query$GetPosts(this._res);

  TRes _res;

  call({Query$GetPosts$posts? posts, String? $__typename}) => _res;

  CopyWith$Query$GetPosts$posts<TRes> get posts =>
      CopyWith$Query$GetPosts$posts.stub(_res);
}

const documentNodeQueryGetPosts = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'GetPosts'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'input')),
          type: NamedTypeNode(
            name: NameNode(value: 'FindPostsRequest'),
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
            name: NameNode(value: 'posts'),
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
                  name: NameNode(value: 'data'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FragmentSpreadNode(
                        name: NameNode(value: 'PostFields'),
                        directives: [],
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
                  name: NameNode(value: 'pageInfo'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'afterCursor'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'count'),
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
    fragmentDefinitionPostFields,
  ],
);

class Query$GetPosts$posts {
  Query$GetPosts$posts({
    this.data,
    this.pageInfo,
    this.$__typename = 'FindPostsPaginationResponse',
  });

  factory Query$GetPosts$posts.fromJson(Map<String, dynamic> json) {
    final l$data = json['data'];
    final l$pageInfo = json['pageInfo'];
    final l$$__typename = json['__typename'];
    return Query$GetPosts$posts(
      data: (l$data as List<dynamic>?)
          ?.map(
            (e) => Fragment$PostFields.fromJson((e as Map<String, dynamic>)),
          )
          .toList(),
      pageInfo: l$pageInfo == null
          ? null
          : Query$GetPosts$posts$pageInfo.fromJson(
              (l$pageInfo as Map<String, dynamic>),
            ),
      $__typename: (l$$__typename as String),
    );
  }

  final List<Fragment$PostFields>? data;

  final Query$GetPosts$posts$pageInfo? pageInfo;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$data = data;
    _resultData['data'] = l$data?.map((e) => e.toJson()).toList();
    final l$pageInfo = pageInfo;
    _resultData['pageInfo'] = l$pageInfo?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$data = data;
    final l$pageInfo = pageInfo;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$data == null ? null : Object.hashAll(l$data.map((v) => v)),
      l$pageInfo,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetPosts$posts || runtimeType != other.runtimeType) {
      return false;
    }
    final l$data = data;
    final lOther$data = other.data;
    if (l$data != null && lOther$data != null) {
      if (l$data.length != lOther$data.length) {
        return false;
      }
      for (int i = 0; i < l$data.length; i++) {
        final l$data$entry = l$data[i];
        final lOther$data$entry = lOther$data[i];
        if (l$data$entry != lOther$data$entry) {
          return false;
        }
      }
    } else if (l$data != lOther$data) {
      return false;
    }
    final l$pageInfo = pageInfo;
    final lOther$pageInfo = other.pageInfo;
    if (l$pageInfo != lOther$pageInfo) {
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

extension UtilityExtension$Query$GetPosts$posts on Query$GetPosts$posts {
  CopyWith$Query$GetPosts$posts<Query$GetPosts$posts> get copyWith =>
      CopyWith$Query$GetPosts$posts(this, (i) => i);
}

abstract class CopyWith$Query$GetPosts$posts<TRes> {
  factory CopyWith$Query$GetPosts$posts(
    Query$GetPosts$posts instance,
    TRes Function(Query$GetPosts$posts) then,
  ) = _CopyWithImpl$Query$GetPosts$posts;

  factory CopyWith$Query$GetPosts$posts.stub(TRes res) =
      _CopyWithStubImpl$Query$GetPosts$posts;

  TRes call({
    List<Fragment$PostFields>? data,
    Query$GetPosts$posts$pageInfo? pageInfo,
    String? $__typename,
  });
  TRes data(
    Iterable<Fragment$PostFields>? Function(
      Iterable<CopyWith$Fragment$PostFields<Fragment$PostFields>>?,
    )
    _fn,
  );
  CopyWith$Query$GetPosts$posts$pageInfo<TRes> get pageInfo;
}

class _CopyWithImpl$Query$GetPosts$posts<TRes>
    implements CopyWith$Query$GetPosts$posts<TRes> {
  _CopyWithImpl$Query$GetPosts$posts(this._instance, this._then);

  final Query$GetPosts$posts _instance;

  final TRes Function(Query$GetPosts$posts) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? data = _undefined,
    Object? pageInfo = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetPosts$posts(
      data: data == _undefined
          ? _instance.data
          : (data as List<Fragment$PostFields>?),
      pageInfo: pageInfo == _undefined
          ? _instance.pageInfo
          : (pageInfo as Query$GetPosts$posts$pageInfo?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  TRes data(
    Iterable<Fragment$PostFields>? Function(
      Iterable<CopyWith$Fragment$PostFields<Fragment$PostFields>>?,
    )
    _fn,
  ) => call(
    data: _fn(
      _instance.data?.map((e) => CopyWith$Fragment$PostFields(e, (i) => i)),
    )?.toList(),
  );

  CopyWith$Query$GetPosts$posts$pageInfo<TRes> get pageInfo {
    final local$pageInfo = _instance.pageInfo;
    return local$pageInfo == null
        ? CopyWith$Query$GetPosts$posts$pageInfo.stub(_then(_instance))
        : CopyWith$Query$GetPosts$posts$pageInfo(
            local$pageInfo,
            (e) => call(pageInfo: e),
          );
  }
}

class _CopyWithStubImpl$Query$GetPosts$posts<TRes>
    implements CopyWith$Query$GetPosts$posts<TRes> {
  _CopyWithStubImpl$Query$GetPosts$posts(this._res);

  TRes _res;

  call({
    List<Fragment$PostFields>? data,
    Query$GetPosts$posts$pageInfo? pageInfo,
    String? $__typename,
  }) => _res;

  data(_fn) => _res;

  CopyWith$Query$GetPosts$posts$pageInfo<TRes> get pageInfo =>
      CopyWith$Query$GetPosts$posts$pageInfo.stub(_res);
}

class Query$GetPosts$posts$pageInfo {
  Query$GetPosts$posts$pageInfo({
    this.afterCursor,
    required this.count,
    this.$__typename = 'PageAfterCursorInfo',
  });

  factory Query$GetPosts$posts$pageInfo.fromJson(Map<String, dynamic> json) {
    final l$afterCursor = json['afterCursor'];
    final l$count = json['count'];
    final l$$__typename = json['__typename'];
    return Query$GetPosts$posts$pageInfo(
      afterCursor: (l$afterCursor as String?),
      count: (l$count as num).toDouble(),
      $__typename: (l$$__typename as String),
    );
  }

  final String? afterCursor;

  final double count;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$afterCursor = afterCursor;
    _resultData['afterCursor'] = l$afterCursor;
    final l$count = count;
    _resultData['count'] = l$count;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$afterCursor = afterCursor;
    final l$count = count;
    final l$$__typename = $__typename;
    return Object.hashAll([l$afterCursor, l$count, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetPosts$posts$pageInfo ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$afterCursor = afterCursor;
    final lOther$afterCursor = other.afterCursor;
    if (l$afterCursor != lOther$afterCursor) {
      return false;
    }
    final l$count = count;
    final lOther$count = other.count;
    if (l$count != lOther$count) {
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

extension UtilityExtension$Query$GetPosts$posts$pageInfo
    on Query$GetPosts$posts$pageInfo {
  CopyWith$Query$GetPosts$posts$pageInfo<Query$GetPosts$posts$pageInfo>
  get copyWith => CopyWith$Query$GetPosts$posts$pageInfo(this, (i) => i);
}

abstract class CopyWith$Query$GetPosts$posts$pageInfo<TRes> {
  factory CopyWith$Query$GetPosts$posts$pageInfo(
    Query$GetPosts$posts$pageInfo instance,
    TRes Function(Query$GetPosts$posts$pageInfo) then,
  ) = _CopyWithImpl$Query$GetPosts$posts$pageInfo;

  factory CopyWith$Query$GetPosts$posts$pageInfo.stub(TRes res) =
      _CopyWithStubImpl$Query$GetPosts$posts$pageInfo;

  TRes call({String? afterCursor, double? count, String? $__typename});
}

class _CopyWithImpl$Query$GetPosts$posts$pageInfo<TRes>
    implements CopyWith$Query$GetPosts$posts$pageInfo<TRes> {
  _CopyWithImpl$Query$GetPosts$posts$pageInfo(this._instance, this._then);

  final Query$GetPosts$posts$pageInfo _instance;

  final TRes Function(Query$GetPosts$posts$pageInfo) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? afterCursor = _undefined,
    Object? count = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetPosts$posts$pageInfo(
      afterCursor: afterCursor == _undefined
          ? _instance.afterCursor
          : (afterCursor as String?),
      count: count == _undefined || count == null
          ? _instance.count
          : (count as double),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$GetPosts$posts$pageInfo<TRes>
    implements CopyWith$Query$GetPosts$posts$pageInfo<TRes> {
  _CopyWithStubImpl$Query$GetPosts$posts$pageInfo(this._res);

  TRes _res;

  call({String? afterCursor, double? count, String? $__typename}) => _res;
}

class Variables$Query$GetMyPosts {
  factory Variables$Query$GetMyPosts({
    required Input$FindMyPostsRequest input,
  }) => Variables$Query$GetMyPosts._({r'input': input});

  Variables$Query$GetMyPosts._(this._$data);

  factory Variables$Query$GetMyPosts.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$input = data['input'];
    result$data['input'] = Input$FindMyPostsRequest.fromJson(
      (l$input as Map<String, dynamic>),
    );
    return Variables$Query$GetMyPosts._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$FindMyPostsRequest get input =>
      (_$data['input'] as Input$FindMyPostsRequest);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$input = input;
    result$data['input'] = l$input.toJson();
    return result$data;
  }

  CopyWith$Variables$Query$GetMyPosts<Variables$Query$GetMyPosts>
  get copyWith => CopyWith$Variables$Query$GetMyPosts(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$GetMyPosts ||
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

abstract class CopyWith$Variables$Query$GetMyPosts<TRes> {
  factory CopyWith$Variables$Query$GetMyPosts(
    Variables$Query$GetMyPosts instance,
    TRes Function(Variables$Query$GetMyPosts) then,
  ) = _CopyWithImpl$Variables$Query$GetMyPosts;

  factory CopyWith$Variables$Query$GetMyPosts.stub(TRes res) =
      _CopyWithStubImpl$Variables$Query$GetMyPosts;

  TRes call({Input$FindMyPostsRequest? input});
}

class _CopyWithImpl$Variables$Query$GetMyPosts<TRes>
    implements CopyWith$Variables$Query$GetMyPosts<TRes> {
  _CopyWithImpl$Variables$Query$GetMyPosts(this._instance, this._then);

  final Variables$Query$GetMyPosts _instance;

  final TRes Function(Variables$Query$GetMyPosts) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? input = _undefined}) => _then(
    Variables$Query$GetMyPosts._({
      ..._instance._$data,
      if (input != _undefined && input != null)
        'input': (input as Input$FindMyPostsRequest),
    }),
  );
}

class _CopyWithStubImpl$Variables$Query$GetMyPosts<TRes>
    implements CopyWith$Variables$Query$GetMyPosts<TRes> {
  _CopyWithStubImpl$Variables$Query$GetMyPosts(this._res);

  TRes _res;

  call({Input$FindMyPostsRequest? input}) => _res;
}

class Query$GetMyPosts {
  Query$GetMyPosts({required this.myPosts, this.$__typename = 'Query'});

  factory Query$GetMyPosts.fromJson(Map<String, dynamic> json) {
    final l$myPosts = json['myPosts'];
    final l$$__typename = json['__typename'];
    return Query$GetMyPosts(
      myPosts: Query$GetMyPosts$myPosts.fromJson(
        (l$myPosts as Map<String, dynamic>),
      ),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$GetMyPosts$myPosts myPosts;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$myPosts = myPosts;
    _resultData['myPosts'] = l$myPosts.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$myPosts = myPosts;
    final l$$__typename = $__typename;
    return Object.hashAll([l$myPosts, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetMyPosts || runtimeType != other.runtimeType) {
      return false;
    }
    final l$myPosts = myPosts;
    final lOther$myPosts = other.myPosts;
    if (l$myPosts != lOther$myPosts) {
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

extension UtilityExtension$Query$GetMyPosts on Query$GetMyPosts {
  CopyWith$Query$GetMyPosts<Query$GetMyPosts> get copyWith =>
      CopyWith$Query$GetMyPosts(this, (i) => i);
}

abstract class CopyWith$Query$GetMyPosts<TRes> {
  factory CopyWith$Query$GetMyPosts(
    Query$GetMyPosts instance,
    TRes Function(Query$GetMyPosts) then,
  ) = _CopyWithImpl$Query$GetMyPosts;

  factory CopyWith$Query$GetMyPosts.stub(TRes res) =
      _CopyWithStubImpl$Query$GetMyPosts;

  TRes call({Query$GetMyPosts$myPosts? myPosts, String? $__typename});
  CopyWith$Query$GetMyPosts$myPosts<TRes> get myPosts;
}

class _CopyWithImpl$Query$GetMyPosts<TRes>
    implements CopyWith$Query$GetMyPosts<TRes> {
  _CopyWithImpl$Query$GetMyPosts(this._instance, this._then);

  final Query$GetMyPosts _instance;

  final TRes Function(Query$GetMyPosts) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? myPosts = _undefined, Object? $__typename = _undefined}) =>
      _then(
        Query$GetMyPosts(
          myPosts: myPosts == _undefined || myPosts == null
              ? _instance.myPosts
              : (myPosts as Query$GetMyPosts$myPosts),
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String),
        ),
      );

  CopyWith$Query$GetMyPosts$myPosts<TRes> get myPosts {
    final local$myPosts = _instance.myPosts;
    return CopyWith$Query$GetMyPosts$myPosts(
      local$myPosts,
      (e) => call(myPosts: e),
    );
  }
}

class _CopyWithStubImpl$Query$GetMyPosts<TRes>
    implements CopyWith$Query$GetMyPosts<TRes> {
  _CopyWithStubImpl$Query$GetMyPosts(this._res);

  TRes _res;

  call({Query$GetMyPosts$myPosts? myPosts, String? $__typename}) => _res;

  CopyWith$Query$GetMyPosts$myPosts<TRes> get myPosts =>
      CopyWith$Query$GetMyPosts$myPosts.stub(_res);
}

const documentNodeQueryGetMyPosts = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'GetMyPosts'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'input')),
          type: NamedTypeNode(
            name: NameNode(value: 'FindMyPostsRequest'),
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
            name: NameNode(value: 'myPosts'),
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
                  name: NameNode(value: 'data'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FragmentSpreadNode(
                        name: NameNode(value: 'PostFields'),
                        directives: [],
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
                  name: NameNode(value: 'pageInfo'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'afterCursor'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'count'),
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
    fragmentDefinitionPostFields,
  ],
);

class Query$GetMyPosts$myPosts {
  Query$GetMyPosts$myPosts({
    this.data,
    this.pageInfo,
    this.$__typename = 'FindMyPostsPaginationResponse',
  });

  factory Query$GetMyPosts$myPosts.fromJson(Map<String, dynamic> json) {
    final l$data = json['data'];
    final l$pageInfo = json['pageInfo'];
    final l$$__typename = json['__typename'];
    return Query$GetMyPosts$myPosts(
      data: (l$data as List<dynamic>?)
          ?.map(
            (e) => Fragment$PostFields.fromJson((e as Map<String, dynamic>)),
          )
          .toList(),
      pageInfo: l$pageInfo == null
          ? null
          : Query$GetMyPosts$myPosts$pageInfo.fromJson(
              (l$pageInfo as Map<String, dynamic>),
            ),
      $__typename: (l$$__typename as String),
    );
  }

  final List<Fragment$PostFields>? data;

  final Query$GetMyPosts$myPosts$pageInfo? pageInfo;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$data = data;
    _resultData['data'] = l$data?.map((e) => e.toJson()).toList();
    final l$pageInfo = pageInfo;
    _resultData['pageInfo'] = l$pageInfo?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$data = data;
    final l$pageInfo = pageInfo;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$data == null ? null : Object.hashAll(l$data.map((v) => v)),
      l$pageInfo,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetMyPosts$myPosts ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$data = data;
    final lOther$data = other.data;
    if (l$data != null && lOther$data != null) {
      if (l$data.length != lOther$data.length) {
        return false;
      }
      for (int i = 0; i < l$data.length; i++) {
        final l$data$entry = l$data[i];
        final lOther$data$entry = lOther$data[i];
        if (l$data$entry != lOther$data$entry) {
          return false;
        }
      }
    } else if (l$data != lOther$data) {
      return false;
    }
    final l$pageInfo = pageInfo;
    final lOther$pageInfo = other.pageInfo;
    if (l$pageInfo != lOther$pageInfo) {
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

extension UtilityExtension$Query$GetMyPosts$myPosts
    on Query$GetMyPosts$myPosts {
  CopyWith$Query$GetMyPosts$myPosts<Query$GetMyPosts$myPosts> get copyWith =>
      CopyWith$Query$GetMyPosts$myPosts(this, (i) => i);
}

abstract class CopyWith$Query$GetMyPosts$myPosts<TRes> {
  factory CopyWith$Query$GetMyPosts$myPosts(
    Query$GetMyPosts$myPosts instance,
    TRes Function(Query$GetMyPosts$myPosts) then,
  ) = _CopyWithImpl$Query$GetMyPosts$myPosts;

  factory CopyWith$Query$GetMyPosts$myPosts.stub(TRes res) =
      _CopyWithStubImpl$Query$GetMyPosts$myPosts;

  TRes call({
    List<Fragment$PostFields>? data,
    Query$GetMyPosts$myPosts$pageInfo? pageInfo,
    String? $__typename,
  });
  TRes data(
    Iterable<Fragment$PostFields>? Function(
      Iterable<CopyWith$Fragment$PostFields<Fragment$PostFields>>?,
    )
    _fn,
  );
  CopyWith$Query$GetMyPosts$myPosts$pageInfo<TRes> get pageInfo;
}

class _CopyWithImpl$Query$GetMyPosts$myPosts<TRes>
    implements CopyWith$Query$GetMyPosts$myPosts<TRes> {
  _CopyWithImpl$Query$GetMyPosts$myPosts(this._instance, this._then);

  final Query$GetMyPosts$myPosts _instance;

  final TRes Function(Query$GetMyPosts$myPosts) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? data = _undefined,
    Object? pageInfo = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetMyPosts$myPosts(
      data: data == _undefined
          ? _instance.data
          : (data as List<Fragment$PostFields>?),
      pageInfo: pageInfo == _undefined
          ? _instance.pageInfo
          : (pageInfo as Query$GetMyPosts$myPosts$pageInfo?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  TRes data(
    Iterable<Fragment$PostFields>? Function(
      Iterable<CopyWith$Fragment$PostFields<Fragment$PostFields>>?,
    )
    _fn,
  ) => call(
    data: _fn(
      _instance.data?.map((e) => CopyWith$Fragment$PostFields(e, (i) => i)),
    )?.toList(),
  );

  CopyWith$Query$GetMyPosts$myPosts$pageInfo<TRes> get pageInfo {
    final local$pageInfo = _instance.pageInfo;
    return local$pageInfo == null
        ? CopyWith$Query$GetMyPosts$myPosts$pageInfo.stub(_then(_instance))
        : CopyWith$Query$GetMyPosts$myPosts$pageInfo(
            local$pageInfo,
            (e) => call(pageInfo: e),
          );
  }
}

class _CopyWithStubImpl$Query$GetMyPosts$myPosts<TRes>
    implements CopyWith$Query$GetMyPosts$myPosts<TRes> {
  _CopyWithStubImpl$Query$GetMyPosts$myPosts(this._res);

  TRes _res;

  call({
    List<Fragment$PostFields>? data,
    Query$GetMyPosts$myPosts$pageInfo? pageInfo,
    String? $__typename,
  }) => _res;

  data(_fn) => _res;

  CopyWith$Query$GetMyPosts$myPosts$pageInfo<TRes> get pageInfo =>
      CopyWith$Query$GetMyPosts$myPosts$pageInfo.stub(_res);
}

class Query$GetMyPosts$myPosts$pageInfo {
  Query$GetMyPosts$myPosts$pageInfo({
    this.afterCursor,
    required this.count,
    this.$__typename = 'PageAfterCursorInfo',
  });

  factory Query$GetMyPosts$myPosts$pageInfo.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$afterCursor = json['afterCursor'];
    final l$count = json['count'];
    final l$$__typename = json['__typename'];
    return Query$GetMyPosts$myPosts$pageInfo(
      afterCursor: (l$afterCursor as String?),
      count: (l$count as num).toDouble(),
      $__typename: (l$$__typename as String),
    );
  }

  final String? afterCursor;

  final double count;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$afterCursor = afterCursor;
    _resultData['afterCursor'] = l$afterCursor;
    final l$count = count;
    _resultData['count'] = l$count;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$afterCursor = afterCursor;
    final l$count = count;
    final l$$__typename = $__typename;
    return Object.hashAll([l$afterCursor, l$count, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetMyPosts$myPosts$pageInfo ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$afterCursor = afterCursor;
    final lOther$afterCursor = other.afterCursor;
    if (l$afterCursor != lOther$afterCursor) {
      return false;
    }
    final l$count = count;
    final lOther$count = other.count;
    if (l$count != lOther$count) {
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

extension UtilityExtension$Query$GetMyPosts$myPosts$pageInfo
    on Query$GetMyPosts$myPosts$pageInfo {
  CopyWith$Query$GetMyPosts$myPosts$pageInfo<Query$GetMyPosts$myPosts$pageInfo>
  get copyWith => CopyWith$Query$GetMyPosts$myPosts$pageInfo(this, (i) => i);
}

abstract class CopyWith$Query$GetMyPosts$myPosts$pageInfo<TRes> {
  factory CopyWith$Query$GetMyPosts$myPosts$pageInfo(
    Query$GetMyPosts$myPosts$pageInfo instance,
    TRes Function(Query$GetMyPosts$myPosts$pageInfo) then,
  ) = _CopyWithImpl$Query$GetMyPosts$myPosts$pageInfo;

  factory CopyWith$Query$GetMyPosts$myPosts$pageInfo.stub(TRes res) =
      _CopyWithStubImpl$Query$GetMyPosts$myPosts$pageInfo;

  TRes call({String? afterCursor, double? count, String? $__typename});
}

class _CopyWithImpl$Query$GetMyPosts$myPosts$pageInfo<TRes>
    implements CopyWith$Query$GetMyPosts$myPosts$pageInfo<TRes> {
  _CopyWithImpl$Query$GetMyPosts$myPosts$pageInfo(this._instance, this._then);

  final Query$GetMyPosts$myPosts$pageInfo _instance;

  final TRes Function(Query$GetMyPosts$myPosts$pageInfo) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? afterCursor = _undefined,
    Object? count = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetMyPosts$myPosts$pageInfo(
      afterCursor: afterCursor == _undefined
          ? _instance.afterCursor
          : (afterCursor as String?),
      count: count == _undefined || count == null
          ? _instance.count
          : (count as double),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$GetMyPosts$myPosts$pageInfo<TRes>
    implements CopyWith$Query$GetMyPosts$myPosts$pageInfo<TRes> {
  _CopyWithStubImpl$Query$GetMyPosts$myPosts$pageInfo(this._res);

  TRes _res;

  call({String? afterCursor, double? count, String? $__typename}) => _res;
}

class Variables$Query$GetFavouritePosts {
  factory Variables$Query$GetFavouritePosts({
    required Input$FindFavouritePostsRequest input,
  }) => Variables$Query$GetFavouritePosts._({r'input': input});

  Variables$Query$GetFavouritePosts._(this._$data);

  factory Variables$Query$GetFavouritePosts.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$input = data['input'];
    result$data['input'] = Input$FindFavouritePostsRequest.fromJson(
      (l$input as Map<String, dynamic>),
    );
    return Variables$Query$GetFavouritePosts._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$FindFavouritePostsRequest get input =>
      (_$data['input'] as Input$FindFavouritePostsRequest);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$input = input;
    result$data['input'] = l$input.toJson();
    return result$data;
  }

  CopyWith$Variables$Query$GetFavouritePosts<Variables$Query$GetFavouritePosts>
  get copyWith => CopyWith$Variables$Query$GetFavouritePosts(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$GetFavouritePosts ||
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

abstract class CopyWith$Variables$Query$GetFavouritePosts<TRes> {
  factory CopyWith$Variables$Query$GetFavouritePosts(
    Variables$Query$GetFavouritePosts instance,
    TRes Function(Variables$Query$GetFavouritePosts) then,
  ) = _CopyWithImpl$Variables$Query$GetFavouritePosts;

  factory CopyWith$Variables$Query$GetFavouritePosts.stub(TRes res) =
      _CopyWithStubImpl$Variables$Query$GetFavouritePosts;

  TRes call({Input$FindFavouritePostsRequest? input});
}

class _CopyWithImpl$Variables$Query$GetFavouritePosts<TRes>
    implements CopyWith$Variables$Query$GetFavouritePosts<TRes> {
  _CopyWithImpl$Variables$Query$GetFavouritePosts(this._instance, this._then);

  final Variables$Query$GetFavouritePosts _instance;

  final TRes Function(Variables$Query$GetFavouritePosts) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? input = _undefined}) => _then(
    Variables$Query$GetFavouritePosts._({
      ..._instance._$data,
      if (input != _undefined && input != null)
        'input': (input as Input$FindFavouritePostsRequest),
    }),
  );
}

class _CopyWithStubImpl$Variables$Query$GetFavouritePosts<TRes>
    implements CopyWith$Variables$Query$GetFavouritePosts<TRes> {
  _CopyWithStubImpl$Variables$Query$GetFavouritePosts(this._res);

  TRes _res;

  call({Input$FindFavouritePostsRequest? input}) => _res;
}

class Query$GetFavouritePosts {
  Query$GetFavouritePosts({
    required this.favouritePosts,
    this.$__typename = 'Query',
  });

  factory Query$GetFavouritePosts.fromJson(Map<String, dynamic> json) {
    final l$favouritePosts = json['favouritePosts'];
    final l$$__typename = json['__typename'];
    return Query$GetFavouritePosts(
      favouritePosts: Query$GetFavouritePosts$favouritePosts.fromJson(
        (l$favouritePosts as Map<String, dynamic>),
      ),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$GetFavouritePosts$favouritePosts favouritePosts;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$favouritePosts = favouritePosts;
    _resultData['favouritePosts'] = l$favouritePosts.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$favouritePosts = favouritePosts;
    final l$$__typename = $__typename;
    return Object.hashAll([l$favouritePosts, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetFavouritePosts || runtimeType != other.runtimeType) {
      return false;
    }
    final l$favouritePosts = favouritePosts;
    final lOther$favouritePosts = other.favouritePosts;
    if (l$favouritePosts != lOther$favouritePosts) {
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

extension UtilityExtension$Query$GetFavouritePosts on Query$GetFavouritePosts {
  CopyWith$Query$GetFavouritePosts<Query$GetFavouritePosts> get copyWith =>
      CopyWith$Query$GetFavouritePosts(this, (i) => i);
}

abstract class CopyWith$Query$GetFavouritePosts<TRes> {
  factory CopyWith$Query$GetFavouritePosts(
    Query$GetFavouritePosts instance,
    TRes Function(Query$GetFavouritePosts) then,
  ) = _CopyWithImpl$Query$GetFavouritePosts;

  factory CopyWith$Query$GetFavouritePosts.stub(TRes res) =
      _CopyWithStubImpl$Query$GetFavouritePosts;

  TRes call({
    Query$GetFavouritePosts$favouritePosts? favouritePosts,
    String? $__typename,
  });
  CopyWith$Query$GetFavouritePosts$favouritePosts<TRes> get favouritePosts;
}

class _CopyWithImpl$Query$GetFavouritePosts<TRes>
    implements CopyWith$Query$GetFavouritePosts<TRes> {
  _CopyWithImpl$Query$GetFavouritePosts(this._instance, this._then);

  final Query$GetFavouritePosts _instance;

  final TRes Function(Query$GetFavouritePosts) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? favouritePosts = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetFavouritePosts(
      favouritePosts: favouritePosts == _undefined || favouritePosts == null
          ? _instance.favouritePosts
          : (favouritePosts as Query$GetFavouritePosts$favouritePosts),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Query$GetFavouritePosts$favouritePosts<TRes> get favouritePosts {
    final local$favouritePosts = _instance.favouritePosts;
    return CopyWith$Query$GetFavouritePosts$favouritePosts(
      local$favouritePosts,
      (e) => call(favouritePosts: e),
    );
  }
}

class _CopyWithStubImpl$Query$GetFavouritePosts<TRes>
    implements CopyWith$Query$GetFavouritePosts<TRes> {
  _CopyWithStubImpl$Query$GetFavouritePosts(this._res);

  TRes _res;

  call({
    Query$GetFavouritePosts$favouritePosts? favouritePosts,
    String? $__typename,
  }) => _res;

  CopyWith$Query$GetFavouritePosts$favouritePosts<TRes> get favouritePosts =>
      CopyWith$Query$GetFavouritePosts$favouritePosts.stub(_res);
}

const documentNodeQueryGetFavouritePosts = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'GetFavouritePosts'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'input')),
          type: NamedTypeNode(
            name: NameNode(value: 'FindFavouritePostsRequest'),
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
            name: NameNode(value: 'favouritePosts'),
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
                  name: NameNode(value: 'data'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FragmentSpreadNode(
                        name: NameNode(value: 'PostFields'),
                        directives: [],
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
                  name: NameNode(value: 'pageInfo'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'afterCursor'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'count'),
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
    fragmentDefinitionPostFields,
  ],
);

class Query$GetFavouritePosts$favouritePosts {
  Query$GetFavouritePosts$favouritePosts({
    this.data,
    this.pageInfo,
    this.$__typename = 'FindFavouritePostsPaginationResponse',
  });

  factory Query$GetFavouritePosts$favouritePosts.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$data = json['data'];
    final l$pageInfo = json['pageInfo'];
    final l$$__typename = json['__typename'];
    return Query$GetFavouritePosts$favouritePosts(
      data: (l$data as List<dynamic>?)
          ?.map(
            (e) => Fragment$PostFields.fromJson((e as Map<String, dynamic>)),
          )
          .toList(),
      pageInfo: l$pageInfo == null
          ? null
          : Query$GetFavouritePosts$favouritePosts$pageInfo.fromJson(
              (l$pageInfo as Map<String, dynamic>),
            ),
      $__typename: (l$$__typename as String),
    );
  }

  final List<Fragment$PostFields>? data;

  final Query$GetFavouritePosts$favouritePosts$pageInfo? pageInfo;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$data = data;
    _resultData['data'] = l$data?.map((e) => e.toJson()).toList();
    final l$pageInfo = pageInfo;
    _resultData['pageInfo'] = l$pageInfo?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$data = data;
    final l$pageInfo = pageInfo;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$data == null ? null : Object.hashAll(l$data.map((v) => v)),
      l$pageInfo,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetFavouritePosts$favouritePosts ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$data = data;
    final lOther$data = other.data;
    if (l$data != null && lOther$data != null) {
      if (l$data.length != lOther$data.length) {
        return false;
      }
      for (int i = 0; i < l$data.length; i++) {
        final l$data$entry = l$data[i];
        final lOther$data$entry = lOther$data[i];
        if (l$data$entry != lOther$data$entry) {
          return false;
        }
      }
    } else if (l$data != lOther$data) {
      return false;
    }
    final l$pageInfo = pageInfo;
    final lOther$pageInfo = other.pageInfo;
    if (l$pageInfo != lOther$pageInfo) {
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

extension UtilityExtension$Query$GetFavouritePosts$favouritePosts
    on Query$GetFavouritePosts$favouritePosts {
  CopyWith$Query$GetFavouritePosts$favouritePosts<
    Query$GetFavouritePosts$favouritePosts
  >
  get copyWith =>
      CopyWith$Query$GetFavouritePosts$favouritePosts(this, (i) => i);
}

abstract class CopyWith$Query$GetFavouritePosts$favouritePosts<TRes> {
  factory CopyWith$Query$GetFavouritePosts$favouritePosts(
    Query$GetFavouritePosts$favouritePosts instance,
    TRes Function(Query$GetFavouritePosts$favouritePosts) then,
  ) = _CopyWithImpl$Query$GetFavouritePosts$favouritePosts;

  factory CopyWith$Query$GetFavouritePosts$favouritePosts.stub(TRes res) =
      _CopyWithStubImpl$Query$GetFavouritePosts$favouritePosts;

  TRes call({
    List<Fragment$PostFields>? data,
    Query$GetFavouritePosts$favouritePosts$pageInfo? pageInfo,
    String? $__typename,
  });
  TRes data(
    Iterable<Fragment$PostFields>? Function(
      Iterable<CopyWith$Fragment$PostFields<Fragment$PostFields>>?,
    )
    _fn,
  );
  CopyWith$Query$GetFavouritePosts$favouritePosts$pageInfo<TRes> get pageInfo;
}

class _CopyWithImpl$Query$GetFavouritePosts$favouritePosts<TRes>
    implements CopyWith$Query$GetFavouritePosts$favouritePosts<TRes> {
  _CopyWithImpl$Query$GetFavouritePosts$favouritePosts(
    this._instance,
    this._then,
  );

  final Query$GetFavouritePosts$favouritePosts _instance;

  final TRes Function(Query$GetFavouritePosts$favouritePosts) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? data = _undefined,
    Object? pageInfo = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetFavouritePosts$favouritePosts(
      data: data == _undefined
          ? _instance.data
          : (data as List<Fragment$PostFields>?),
      pageInfo: pageInfo == _undefined
          ? _instance.pageInfo
          : (pageInfo as Query$GetFavouritePosts$favouritePosts$pageInfo?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  TRes data(
    Iterable<Fragment$PostFields>? Function(
      Iterable<CopyWith$Fragment$PostFields<Fragment$PostFields>>?,
    )
    _fn,
  ) => call(
    data: _fn(
      _instance.data?.map((e) => CopyWith$Fragment$PostFields(e, (i) => i)),
    )?.toList(),
  );

  CopyWith$Query$GetFavouritePosts$favouritePosts$pageInfo<TRes> get pageInfo {
    final local$pageInfo = _instance.pageInfo;
    return local$pageInfo == null
        ? CopyWith$Query$GetFavouritePosts$favouritePosts$pageInfo.stub(
            _then(_instance),
          )
        : CopyWith$Query$GetFavouritePosts$favouritePosts$pageInfo(
            local$pageInfo,
            (e) => call(pageInfo: e),
          );
  }
}

class _CopyWithStubImpl$Query$GetFavouritePosts$favouritePosts<TRes>
    implements CopyWith$Query$GetFavouritePosts$favouritePosts<TRes> {
  _CopyWithStubImpl$Query$GetFavouritePosts$favouritePosts(this._res);

  TRes _res;

  call({
    List<Fragment$PostFields>? data,
    Query$GetFavouritePosts$favouritePosts$pageInfo? pageInfo,
    String? $__typename,
  }) => _res;

  data(_fn) => _res;

  CopyWith$Query$GetFavouritePosts$favouritePosts$pageInfo<TRes> get pageInfo =>
      CopyWith$Query$GetFavouritePosts$favouritePosts$pageInfo.stub(_res);
}

class Query$GetFavouritePosts$favouritePosts$pageInfo {
  Query$GetFavouritePosts$favouritePosts$pageInfo({
    this.afterCursor,
    required this.count,
    this.$__typename = 'PageAfterCursorInfo',
  });

  factory Query$GetFavouritePosts$favouritePosts$pageInfo.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$afterCursor = json['afterCursor'];
    final l$count = json['count'];
    final l$$__typename = json['__typename'];
    return Query$GetFavouritePosts$favouritePosts$pageInfo(
      afterCursor: (l$afterCursor as String?),
      count: (l$count as num).toDouble(),
      $__typename: (l$$__typename as String),
    );
  }

  final String? afterCursor;

  final double count;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$afterCursor = afterCursor;
    _resultData['afterCursor'] = l$afterCursor;
    final l$count = count;
    _resultData['count'] = l$count;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$afterCursor = afterCursor;
    final l$count = count;
    final l$$__typename = $__typename;
    return Object.hashAll([l$afterCursor, l$count, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetFavouritePosts$favouritePosts$pageInfo ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$afterCursor = afterCursor;
    final lOther$afterCursor = other.afterCursor;
    if (l$afterCursor != lOther$afterCursor) {
      return false;
    }
    final l$count = count;
    final lOther$count = other.count;
    if (l$count != lOther$count) {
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

extension UtilityExtension$Query$GetFavouritePosts$favouritePosts$pageInfo
    on Query$GetFavouritePosts$favouritePosts$pageInfo {
  CopyWith$Query$GetFavouritePosts$favouritePosts$pageInfo<
    Query$GetFavouritePosts$favouritePosts$pageInfo
  >
  get copyWith =>
      CopyWith$Query$GetFavouritePosts$favouritePosts$pageInfo(this, (i) => i);
}

abstract class CopyWith$Query$GetFavouritePosts$favouritePosts$pageInfo<TRes> {
  factory CopyWith$Query$GetFavouritePosts$favouritePosts$pageInfo(
    Query$GetFavouritePosts$favouritePosts$pageInfo instance,
    TRes Function(Query$GetFavouritePosts$favouritePosts$pageInfo) then,
  ) = _CopyWithImpl$Query$GetFavouritePosts$favouritePosts$pageInfo;

  factory CopyWith$Query$GetFavouritePosts$favouritePosts$pageInfo.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetFavouritePosts$favouritePosts$pageInfo;

  TRes call({String? afterCursor, double? count, String? $__typename});
}

class _CopyWithImpl$Query$GetFavouritePosts$favouritePosts$pageInfo<TRes>
    implements CopyWith$Query$GetFavouritePosts$favouritePosts$pageInfo<TRes> {
  _CopyWithImpl$Query$GetFavouritePosts$favouritePosts$pageInfo(
    this._instance,
    this._then,
  );

  final Query$GetFavouritePosts$favouritePosts$pageInfo _instance;

  final TRes Function(Query$GetFavouritePosts$favouritePosts$pageInfo) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? afterCursor = _undefined,
    Object? count = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetFavouritePosts$favouritePosts$pageInfo(
      afterCursor: afterCursor == _undefined
          ? _instance.afterCursor
          : (afterCursor as String?),
      count: count == _undefined || count == null
          ? _instance.count
          : (count as double),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$GetFavouritePosts$favouritePosts$pageInfo<TRes>
    implements CopyWith$Query$GetFavouritePosts$favouritePosts$pageInfo<TRes> {
  _CopyWithStubImpl$Query$GetFavouritePosts$favouritePosts$pageInfo(this._res);

  TRes _res;

  call({String? afterCursor, double? count, String? $__typename}) => _res;
}

class Variables$Mutation$CreatePost {
  factory Variables$Mutation$CreatePost({
    required Input$CreatePostRequest input,
  }) => Variables$Mutation$CreatePost._({r'input': input});

  Variables$Mutation$CreatePost._(this._$data);

  factory Variables$Mutation$CreatePost.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$input = data['input'];
    result$data['input'] = Input$CreatePostRequest.fromJson(
      (l$input as Map<String, dynamic>),
    );
    return Variables$Mutation$CreatePost._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$CreatePostRequest get input =>
      (_$data['input'] as Input$CreatePostRequest);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$input = input;
    result$data['input'] = l$input.toJson();
    return result$data;
  }

  CopyWith$Variables$Mutation$CreatePost<Variables$Mutation$CreatePost>
  get copyWith => CopyWith$Variables$Mutation$CreatePost(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$CreatePost ||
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

abstract class CopyWith$Variables$Mutation$CreatePost<TRes> {
  factory CopyWith$Variables$Mutation$CreatePost(
    Variables$Mutation$CreatePost instance,
    TRes Function(Variables$Mutation$CreatePost) then,
  ) = _CopyWithImpl$Variables$Mutation$CreatePost;

  factory CopyWith$Variables$Mutation$CreatePost.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$CreatePost;

  TRes call({Input$CreatePostRequest? input});
}

class _CopyWithImpl$Variables$Mutation$CreatePost<TRes>
    implements CopyWith$Variables$Mutation$CreatePost<TRes> {
  _CopyWithImpl$Variables$Mutation$CreatePost(this._instance, this._then);

  final Variables$Mutation$CreatePost _instance;

  final TRes Function(Variables$Mutation$CreatePost) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? input = _undefined}) => _then(
    Variables$Mutation$CreatePost._({
      ..._instance._$data,
      if (input != _undefined && input != null)
        'input': (input as Input$CreatePostRequest),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$CreatePost<TRes>
    implements CopyWith$Variables$Mutation$CreatePost<TRes> {
  _CopyWithStubImpl$Variables$Mutation$CreatePost(this._res);

  TRes _res;

  call({Input$CreatePostRequest? input}) => _res;
}

class Mutation$CreatePost {
  Mutation$CreatePost({
    required this.postCreate,
    this.$__typename = 'Mutation',
  });

  factory Mutation$CreatePost.fromJson(Map<String, dynamic> json) {
    final l$postCreate = json['postCreate'];
    final l$$__typename = json['__typename'];
    return Mutation$CreatePost(
      postCreate: Fragment$PostFields.fromJson(
        (l$postCreate as Map<String, dynamic>),
      ),
      $__typename: (l$$__typename as String),
    );
  }

  final Fragment$PostFields postCreate;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$postCreate = postCreate;
    _resultData['postCreate'] = l$postCreate.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$postCreate = postCreate;
    final l$$__typename = $__typename;
    return Object.hashAll([l$postCreate, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$CreatePost || runtimeType != other.runtimeType) {
      return false;
    }
    final l$postCreate = postCreate;
    final lOther$postCreate = other.postCreate;
    if (l$postCreate != lOther$postCreate) {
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

extension UtilityExtension$Mutation$CreatePost on Mutation$CreatePost {
  CopyWith$Mutation$CreatePost<Mutation$CreatePost> get copyWith =>
      CopyWith$Mutation$CreatePost(this, (i) => i);
}

abstract class CopyWith$Mutation$CreatePost<TRes> {
  factory CopyWith$Mutation$CreatePost(
    Mutation$CreatePost instance,
    TRes Function(Mutation$CreatePost) then,
  ) = _CopyWithImpl$Mutation$CreatePost;

  factory CopyWith$Mutation$CreatePost.stub(TRes res) =
      _CopyWithStubImpl$Mutation$CreatePost;

  TRes call({Fragment$PostFields? postCreate, String? $__typename});
  CopyWith$Fragment$PostFields<TRes> get postCreate;
}

class _CopyWithImpl$Mutation$CreatePost<TRes>
    implements CopyWith$Mutation$CreatePost<TRes> {
  _CopyWithImpl$Mutation$CreatePost(this._instance, this._then);

  final Mutation$CreatePost _instance;

  final TRes Function(Mutation$CreatePost) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? postCreate = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$CreatePost(
      postCreate: postCreate == _undefined || postCreate == null
          ? _instance.postCreate
          : (postCreate as Fragment$PostFields),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Fragment$PostFields<TRes> get postCreate {
    final local$postCreate = _instance.postCreate;
    return CopyWith$Fragment$PostFields(
      local$postCreate,
      (e) => call(postCreate: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$CreatePost<TRes>
    implements CopyWith$Mutation$CreatePost<TRes> {
  _CopyWithStubImpl$Mutation$CreatePost(this._res);

  TRes _res;

  call({Fragment$PostFields? postCreate, String? $__typename}) => _res;

  CopyWith$Fragment$PostFields<TRes> get postCreate =>
      CopyWith$Fragment$PostFields.stub(_res);
}

const documentNodeMutationCreatePost = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'CreatePost'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'input')),
          type: NamedTypeNode(
            name: NameNode(value: 'CreatePostRequest'),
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
            name: NameNode(value: 'postCreate'),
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
                FragmentSpreadNode(
                  name: NameNode(value: 'PostFields'),
                  directives: [],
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
    fragmentDefinitionPostFields,
  ],
);

class Variables$Mutation$LikePost {
  factory Variables$Mutation$LikePost({required Input$PostIdRequest input}) =>
      Variables$Mutation$LikePost._({r'input': input});

  Variables$Mutation$LikePost._(this._$data);

  factory Variables$Mutation$LikePost.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$input = data['input'];
    result$data['input'] = Input$PostIdRequest.fromJson(
      (l$input as Map<String, dynamic>),
    );
    return Variables$Mutation$LikePost._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$PostIdRequest get input => (_$data['input'] as Input$PostIdRequest);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$input = input;
    result$data['input'] = l$input.toJson();
    return result$data;
  }

  CopyWith$Variables$Mutation$LikePost<Variables$Mutation$LikePost>
  get copyWith => CopyWith$Variables$Mutation$LikePost(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$LikePost ||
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

abstract class CopyWith$Variables$Mutation$LikePost<TRes> {
  factory CopyWith$Variables$Mutation$LikePost(
    Variables$Mutation$LikePost instance,
    TRes Function(Variables$Mutation$LikePost) then,
  ) = _CopyWithImpl$Variables$Mutation$LikePost;

  factory CopyWith$Variables$Mutation$LikePost.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$LikePost;

  TRes call({Input$PostIdRequest? input});
}

class _CopyWithImpl$Variables$Mutation$LikePost<TRes>
    implements CopyWith$Variables$Mutation$LikePost<TRes> {
  _CopyWithImpl$Variables$Mutation$LikePost(this._instance, this._then);

  final Variables$Mutation$LikePost _instance;

  final TRes Function(Variables$Mutation$LikePost) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? input = _undefined}) => _then(
    Variables$Mutation$LikePost._({
      ..._instance._$data,
      if (input != _undefined && input != null)
        'input': (input as Input$PostIdRequest),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$LikePost<TRes>
    implements CopyWith$Variables$Mutation$LikePost<TRes> {
  _CopyWithStubImpl$Variables$Mutation$LikePost(this._res);

  TRes _res;

  call({Input$PostIdRequest? input}) => _res;
}

class Mutation$LikePost {
  Mutation$LikePost({required this.postLike, this.$__typename = 'Mutation'});

  factory Mutation$LikePost.fromJson(Map<String, dynamic> json) {
    final l$postLike = json['postLike'];
    final l$$__typename = json['__typename'];
    return Mutation$LikePost(
      postLike: Mutation$LikePost$postLike.fromJson(
        (l$postLike as Map<String, dynamic>),
      ),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$LikePost$postLike postLike;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$postLike = postLike;
    _resultData['postLike'] = l$postLike.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$postLike = postLike;
    final l$$__typename = $__typename;
    return Object.hashAll([l$postLike, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$LikePost || runtimeType != other.runtimeType) {
      return false;
    }
    final l$postLike = postLike;
    final lOther$postLike = other.postLike;
    if (l$postLike != lOther$postLike) {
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

extension UtilityExtension$Mutation$LikePost on Mutation$LikePost {
  CopyWith$Mutation$LikePost<Mutation$LikePost> get copyWith =>
      CopyWith$Mutation$LikePost(this, (i) => i);
}

abstract class CopyWith$Mutation$LikePost<TRes> {
  factory CopyWith$Mutation$LikePost(
    Mutation$LikePost instance,
    TRes Function(Mutation$LikePost) then,
  ) = _CopyWithImpl$Mutation$LikePost;

  factory CopyWith$Mutation$LikePost.stub(TRes res) =
      _CopyWithStubImpl$Mutation$LikePost;

  TRes call({Mutation$LikePost$postLike? postLike, String? $__typename});
  CopyWith$Mutation$LikePost$postLike<TRes> get postLike;
}

class _CopyWithImpl$Mutation$LikePost<TRes>
    implements CopyWith$Mutation$LikePost<TRes> {
  _CopyWithImpl$Mutation$LikePost(this._instance, this._then);

  final Mutation$LikePost _instance;

  final TRes Function(Mutation$LikePost) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? postLike = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$LikePost(
      postLike: postLike == _undefined || postLike == null
          ? _instance.postLike
          : (postLike as Mutation$LikePost$postLike),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$LikePost$postLike<TRes> get postLike {
    final local$postLike = _instance.postLike;
    return CopyWith$Mutation$LikePost$postLike(
      local$postLike,
      (e) => call(postLike: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$LikePost<TRes>
    implements CopyWith$Mutation$LikePost<TRes> {
  _CopyWithStubImpl$Mutation$LikePost(this._res);

  TRes _res;

  call({Mutation$LikePost$postLike? postLike, String? $__typename}) => _res;

  CopyWith$Mutation$LikePost$postLike<TRes> get postLike =>
      CopyWith$Mutation$LikePost$postLike.stub(_res);
}

const documentNodeMutationLikePost = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'LikePost'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'input')),
          type: NamedTypeNode(
            name: NameNode(value: 'PostIdRequest'),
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
            name: NameNode(value: 'postLike'),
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
                  name: NameNode(value: 'id'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'isLiked'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'likesCount'),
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

class Mutation$LikePost$postLike {
  Mutation$LikePost$postLike({
    required this.id,
    required this.isLiked,
    required this.likesCount,
    this.$__typename = 'PostModel',
  });

  factory Mutation$LikePost$postLike.fromJson(Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$isLiked = json['isLiked'];
    final l$likesCount = json['likesCount'];
    final l$$__typename = json['__typename'];
    return Mutation$LikePost$postLike(
      id: (l$id as String),
      isLiked: (l$isLiked as bool),
      likesCount: (l$likesCount as num).toDouble(),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final bool isLiked;

  final double likesCount;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$isLiked = isLiked;
    _resultData['isLiked'] = l$isLiked;
    final l$likesCount = likesCount;
    _resultData['likesCount'] = l$likesCount;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$isLiked = isLiked;
    final l$likesCount = likesCount;
    final l$$__typename = $__typename;
    return Object.hashAll([l$id, l$isLiked, l$likesCount, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$LikePost$postLike ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$isLiked = isLiked;
    final lOther$isLiked = other.isLiked;
    if (l$isLiked != lOther$isLiked) {
      return false;
    }
    final l$likesCount = likesCount;
    final lOther$likesCount = other.likesCount;
    if (l$likesCount != lOther$likesCount) {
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

extension UtilityExtension$Mutation$LikePost$postLike
    on Mutation$LikePost$postLike {
  CopyWith$Mutation$LikePost$postLike<Mutation$LikePost$postLike>
  get copyWith => CopyWith$Mutation$LikePost$postLike(this, (i) => i);
}

abstract class CopyWith$Mutation$LikePost$postLike<TRes> {
  factory CopyWith$Mutation$LikePost$postLike(
    Mutation$LikePost$postLike instance,
    TRes Function(Mutation$LikePost$postLike) then,
  ) = _CopyWithImpl$Mutation$LikePost$postLike;

  factory CopyWith$Mutation$LikePost$postLike.stub(TRes res) =
      _CopyWithStubImpl$Mutation$LikePost$postLike;

  TRes call({
    String? id,
    bool? isLiked,
    double? likesCount,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$LikePost$postLike<TRes>
    implements CopyWith$Mutation$LikePost$postLike<TRes> {
  _CopyWithImpl$Mutation$LikePost$postLike(this._instance, this._then);

  final Mutation$LikePost$postLike _instance;

  final TRes Function(Mutation$LikePost$postLike) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? isLiked = _undefined,
    Object? likesCount = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$LikePost$postLike(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      isLiked: isLiked == _undefined || isLiked == null
          ? _instance.isLiked
          : (isLiked as bool),
      likesCount: likesCount == _undefined || likesCount == null
          ? _instance.likesCount
          : (likesCount as double),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Mutation$LikePost$postLike<TRes>
    implements CopyWith$Mutation$LikePost$postLike<TRes> {
  _CopyWithStubImpl$Mutation$LikePost$postLike(this._res);

  TRes _res;

  call({String? id, bool? isLiked, double? likesCount, String? $__typename}) =>
      _res;
}

class Variables$Mutation$UnlikePost {
  factory Variables$Mutation$UnlikePost({required Input$PostIdRequest input}) =>
      Variables$Mutation$UnlikePost._({r'input': input});

  Variables$Mutation$UnlikePost._(this._$data);

  factory Variables$Mutation$UnlikePost.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$input = data['input'];
    result$data['input'] = Input$PostIdRequest.fromJson(
      (l$input as Map<String, dynamic>),
    );
    return Variables$Mutation$UnlikePost._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$PostIdRequest get input => (_$data['input'] as Input$PostIdRequest);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$input = input;
    result$data['input'] = l$input.toJson();
    return result$data;
  }

  CopyWith$Variables$Mutation$UnlikePost<Variables$Mutation$UnlikePost>
  get copyWith => CopyWith$Variables$Mutation$UnlikePost(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$UnlikePost ||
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

abstract class CopyWith$Variables$Mutation$UnlikePost<TRes> {
  factory CopyWith$Variables$Mutation$UnlikePost(
    Variables$Mutation$UnlikePost instance,
    TRes Function(Variables$Mutation$UnlikePost) then,
  ) = _CopyWithImpl$Variables$Mutation$UnlikePost;

  factory CopyWith$Variables$Mutation$UnlikePost.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$UnlikePost;

  TRes call({Input$PostIdRequest? input});
}

class _CopyWithImpl$Variables$Mutation$UnlikePost<TRes>
    implements CopyWith$Variables$Mutation$UnlikePost<TRes> {
  _CopyWithImpl$Variables$Mutation$UnlikePost(this._instance, this._then);

  final Variables$Mutation$UnlikePost _instance;

  final TRes Function(Variables$Mutation$UnlikePost) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? input = _undefined}) => _then(
    Variables$Mutation$UnlikePost._({
      ..._instance._$data,
      if (input != _undefined && input != null)
        'input': (input as Input$PostIdRequest),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$UnlikePost<TRes>
    implements CopyWith$Variables$Mutation$UnlikePost<TRes> {
  _CopyWithStubImpl$Variables$Mutation$UnlikePost(this._res);

  TRes _res;

  call({Input$PostIdRequest? input}) => _res;
}

class Mutation$UnlikePost {
  Mutation$UnlikePost({
    required this.postUnlike,
    this.$__typename = 'Mutation',
  });

  factory Mutation$UnlikePost.fromJson(Map<String, dynamic> json) {
    final l$postUnlike = json['postUnlike'];
    final l$$__typename = json['__typename'];
    return Mutation$UnlikePost(
      postUnlike: Mutation$UnlikePost$postUnlike.fromJson(
        (l$postUnlike as Map<String, dynamic>),
      ),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$UnlikePost$postUnlike postUnlike;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$postUnlike = postUnlike;
    _resultData['postUnlike'] = l$postUnlike.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$postUnlike = postUnlike;
    final l$$__typename = $__typename;
    return Object.hashAll([l$postUnlike, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$UnlikePost || runtimeType != other.runtimeType) {
      return false;
    }
    final l$postUnlike = postUnlike;
    final lOther$postUnlike = other.postUnlike;
    if (l$postUnlike != lOther$postUnlike) {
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

extension UtilityExtension$Mutation$UnlikePost on Mutation$UnlikePost {
  CopyWith$Mutation$UnlikePost<Mutation$UnlikePost> get copyWith =>
      CopyWith$Mutation$UnlikePost(this, (i) => i);
}

abstract class CopyWith$Mutation$UnlikePost<TRes> {
  factory CopyWith$Mutation$UnlikePost(
    Mutation$UnlikePost instance,
    TRes Function(Mutation$UnlikePost) then,
  ) = _CopyWithImpl$Mutation$UnlikePost;

  factory CopyWith$Mutation$UnlikePost.stub(TRes res) =
      _CopyWithStubImpl$Mutation$UnlikePost;

  TRes call({Mutation$UnlikePost$postUnlike? postUnlike, String? $__typename});
  CopyWith$Mutation$UnlikePost$postUnlike<TRes> get postUnlike;
}

class _CopyWithImpl$Mutation$UnlikePost<TRes>
    implements CopyWith$Mutation$UnlikePost<TRes> {
  _CopyWithImpl$Mutation$UnlikePost(this._instance, this._then);

  final Mutation$UnlikePost _instance;

  final TRes Function(Mutation$UnlikePost) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? postUnlike = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$UnlikePost(
      postUnlike: postUnlike == _undefined || postUnlike == null
          ? _instance.postUnlike
          : (postUnlike as Mutation$UnlikePost$postUnlike),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$UnlikePost$postUnlike<TRes> get postUnlike {
    final local$postUnlike = _instance.postUnlike;
    return CopyWith$Mutation$UnlikePost$postUnlike(
      local$postUnlike,
      (e) => call(postUnlike: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$UnlikePost<TRes>
    implements CopyWith$Mutation$UnlikePost<TRes> {
  _CopyWithStubImpl$Mutation$UnlikePost(this._res);

  TRes _res;

  call({Mutation$UnlikePost$postUnlike? postUnlike, String? $__typename}) =>
      _res;

  CopyWith$Mutation$UnlikePost$postUnlike<TRes> get postUnlike =>
      CopyWith$Mutation$UnlikePost$postUnlike.stub(_res);
}

const documentNodeMutationUnlikePost = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'UnlikePost'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'input')),
          type: NamedTypeNode(
            name: NameNode(value: 'PostIdRequest'),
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
            name: NameNode(value: 'postUnlike'),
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
                  name: NameNode(value: 'id'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'isLiked'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'likesCount'),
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

class Mutation$UnlikePost$postUnlike {
  Mutation$UnlikePost$postUnlike({
    required this.id,
    required this.isLiked,
    required this.likesCount,
    this.$__typename = 'PostModel',
  });

  factory Mutation$UnlikePost$postUnlike.fromJson(Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$isLiked = json['isLiked'];
    final l$likesCount = json['likesCount'];
    final l$$__typename = json['__typename'];
    return Mutation$UnlikePost$postUnlike(
      id: (l$id as String),
      isLiked: (l$isLiked as bool),
      likesCount: (l$likesCount as num).toDouble(),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final bool isLiked;

  final double likesCount;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$isLiked = isLiked;
    _resultData['isLiked'] = l$isLiked;
    final l$likesCount = likesCount;
    _resultData['likesCount'] = l$likesCount;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$isLiked = isLiked;
    final l$likesCount = likesCount;
    final l$$__typename = $__typename;
    return Object.hashAll([l$id, l$isLiked, l$likesCount, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$UnlikePost$postUnlike ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$isLiked = isLiked;
    final lOther$isLiked = other.isLiked;
    if (l$isLiked != lOther$isLiked) {
      return false;
    }
    final l$likesCount = likesCount;
    final lOther$likesCount = other.likesCount;
    if (l$likesCount != lOther$likesCount) {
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

extension UtilityExtension$Mutation$UnlikePost$postUnlike
    on Mutation$UnlikePost$postUnlike {
  CopyWith$Mutation$UnlikePost$postUnlike<Mutation$UnlikePost$postUnlike>
  get copyWith => CopyWith$Mutation$UnlikePost$postUnlike(this, (i) => i);
}

abstract class CopyWith$Mutation$UnlikePost$postUnlike<TRes> {
  factory CopyWith$Mutation$UnlikePost$postUnlike(
    Mutation$UnlikePost$postUnlike instance,
    TRes Function(Mutation$UnlikePost$postUnlike) then,
  ) = _CopyWithImpl$Mutation$UnlikePost$postUnlike;

  factory CopyWith$Mutation$UnlikePost$postUnlike.stub(TRes res) =
      _CopyWithStubImpl$Mutation$UnlikePost$postUnlike;

  TRes call({
    String? id,
    bool? isLiked,
    double? likesCount,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$UnlikePost$postUnlike<TRes>
    implements CopyWith$Mutation$UnlikePost$postUnlike<TRes> {
  _CopyWithImpl$Mutation$UnlikePost$postUnlike(this._instance, this._then);

  final Mutation$UnlikePost$postUnlike _instance;

  final TRes Function(Mutation$UnlikePost$postUnlike) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? isLiked = _undefined,
    Object? likesCount = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$UnlikePost$postUnlike(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      isLiked: isLiked == _undefined || isLiked == null
          ? _instance.isLiked
          : (isLiked as bool),
      likesCount: likesCount == _undefined || likesCount == null
          ? _instance.likesCount
          : (likesCount as double),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Mutation$UnlikePost$postUnlike<TRes>
    implements CopyWith$Mutation$UnlikePost$postUnlike<TRes> {
  _CopyWithStubImpl$Mutation$UnlikePost$postUnlike(this._res);

  TRes _res;

  call({String? id, bool? isLiked, double? likesCount, String? $__typename}) =>
      _res;
}

class Variables$Mutation$DeletePost {
  factory Variables$Mutation$DeletePost({required Input$PostIdRequest input}) =>
      Variables$Mutation$DeletePost._({r'input': input});

  Variables$Mutation$DeletePost._(this._$data);

  factory Variables$Mutation$DeletePost.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$input = data['input'];
    result$data['input'] = Input$PostIdRequest.fromJson(
      (l$input as Map<String, dynamic>),
    );
    return Variables$Mutation$DeletePost._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$PostIdRequest get input => (_$data['input'] as Input$PostIdRequest);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$input = input;
    result$data['input'] = l$input.toJson();
    return result$data;
  }

  CopyWith$Variables$Mutation$DeletePost<Variables$Mutation$DeletePost>
  get copyWith => CopyWith$Variables$Mutation$DeletePost(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$DeletePost ||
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

abstract class CopyWith$Variables$Mutation$DeletePost<TRes> {
  factory CopyWith$Variables$Mutation$DeletePost(
    Variables$Mutation$DeletePost instance,
    TRes Function(Variables$Mutation$DeletePost) then,
  ) = _CopyWithImpl$Variables$Mutation$DeletePost;

  factory CopyWith$Variables$Mutation$DeletePost.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$DeletePost;

  TRes call({Input$PostIdRequest? input});
}

class _CopyWithImpl$Variables$Mutation$DeletePost<TRes>
    implements CopyWith$Variables$Mutation$DeletePost<TRes> {
  _CopyWithImpl$Variables$Mutation$DeletePost(this._instance, this._then);

  final Variables$Mutation$DeletePost _instance;

  final TRes Function(Variables$Mutation$DeletePost) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? input = _undefined}) => _then(
    Variables$Mutation$DeletePost._({
      ..._instance._$data,
      if (input != _undefined && input != null)
        'input': (input as Input$PostIdRequest),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$DeletePost<TRes>
    implements CopyWith$Variables$Mutation$DeletePost<TRes> {
  _CopyWithStubImpl$Variables$Mutation$DeletePost(this._res);

  TRes _res;

  call({Input$PostIdRequest? input}) => _res;
}

class Mutation$DeletePost {
  Mutation$DeletePost({
    required this.postDelete,
    this.$__typename = 'Mutation',
  });

  factory Mutation$DeletePost.fromJson(Map<String, dynamic> json) {
    final l$postDelete = json['postDelete'];
    final l$$__typename = json['__typename'];
    return Mutation$DeletePost(
      postDelete: Mutation$DeletePost$postDelete.fromJson(
        (l$postDelete as Map<String, dynamic>),
      ),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$DeletePost$postDelete postDelete;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$postDelete = postDelete;
    _resultData['postDelete'] = l$postDelete.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$postDelete = postDelete;
    final l$$__typename = $__typename;
    return Object.hashAll([l$postDelete, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$DeletePost || runtimeType != other.runtimeType) {
      return false;
    }
    final l$postDelete = postDelete;
    final lOther$postDelete = other.postDelete;
    if (l$postDelete != lOther$postDelete) {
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

extension UtilityExtension$Mutation$DeletePost on Mutation$DeletePost {
  CopyWith$Mutation$DeletePost<Mutation$DeletePost> get copyWith =>
      CopyWith$Mutation$DeletePost(this, (i) => i);
}

abstract class CopyWith$Mutation$DeletePost<TRes> {
  factory CopyWith$Mutation$DeletePost(
    Mutation$DeletePost instance,
    TRes Function(Mutation$DeletePost) then,
  ) = _CopyWithImpl$Mutation$DeletePost;

  factory CopyWith$Mutation$DeletePost.stub(TRes res) =
      _CopyWithStubImpl$Mutation$DeletePost;

  TRes call({Mutation$DeletePost$postDelete? postDelete, String? $__typename});
  CopyWith$Mutation$DeletePost$postDelete<TRes> get postDelete;
}

class _CopyWithImpl$Mutation$DeletePost<TRes>
    implements CopyWith$Mutation$DeletePost<TRes> {
  _CopyWithImpl$Mutation$DeletePost(this._instance, this._then);

  final Mutation$DeletePost _instance;

  final TRes Function(Mutation$DeletePost) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? postDelete = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$DeletePost(
      postDelete: postDelete == _undefined || postDelete == null
          ? _instance.postDelete
          : (postDelete as Mutation$DeletePost$postDelete),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$DeletePost$postDelete<TRes> get postDelete {
    final local$postDelete = _instance.postDelete;
    return CopyWith$Mutation$DeletePost$postDelete(
      local$postDelete,
      (e) => call(postDelete: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$DeletePost<TRes>
    implements CopyWith$Mutation$DeletePost<TRes> {
  _CopyWithStubImpl$Mutation$DeletePost(this._res);

  TRes _res;

  call({Mutation$DeletePost$postDelete? postDelete, String? $__typename}) =>
      _res;

  CopyWith$Mutation$DeletePost$postDelete<TRes> get postDelete =>
      CopyWith$Mutation$DeletePost$postDelete.stub(_res);
}

const documentNodeMutationDeletePost = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'DeletePost'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'input')),
          type: NamedTypeNode(
            name: NameNode(value: 'PostIdRequest'),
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
            name: NameNode(value: 'postDelete'),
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
                  name: NameNode(value: 'id'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'ok'),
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

class Mutation$DeletePost$postDelete {
  Mutation$DeletePost$postDelete({
    required this.id,
    required this.ok,
    this.$__typename = 'DeletePostResponse',
  });

  factory Mutation$DeletePost$postDelete.fromJson(Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$ok = json['ok'];
    final l$$__typename = json['__typename'];
    return Mutation$DeletePost$postDelete(
      id: (l$id as String),
      ok: (l$ok as bool),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final bool ok;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$ok = ok;
    _resultData['ok'] = l$ok;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$ok = ok;
    final l$$__typename = $__typename;
    return Object.hashAll([l$id, l$ok, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$DeletePost$postDelete ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$ok = ok;
    final lOther$ok = other.ok;
    if (l$ok != lOther$ok) {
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

extension UtilityExtension$Mutation$DeletePost$postDelete
    on Mutation$DeletePost$postDelete {
  CopyWith$Mutation$DeletePost$postDelete<Mutation$DeletePost$postDelete>
  get copyWith => CopyWith$Mutation$DeletePost$postDelete(this, (i) => i);
}

abstract class CopyWith$Mutation$DeletePost$postDelete<TRes> {
  factory CopyWith$Mutation$DeletePost$postDelete(
    Mutation$DeletePost$postDelete instance,
    TRes Function(Mutation$DeletePost$postDelete) then,
  ) = _CopyWithImpl$Mutation$DeletePost$postDelete;

  factory CopyWith$Mutation$DeletePost$postDelete.stub(TRes res) =
      _CopyWithStubImpl$Mutation$DeletePost$postDelete;

  TRes call({String? id, bool? ok, String? $__typename});
}

class _CopyWithImpl$Mutation$DeletePost$postDelete<TRes>
    implements CopyWith$Mutation$DeletePost$postDelete<TRes> {
  _CopyWithImpl$Mutation$DeletePost$postDelete(this._instance, this._then);

  final Mutation$DeletePost$postDelete _instance;

  final TRes Function(Mutation$DeletePost$postDelete) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? ok = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$DeletePost$postDelete(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      ok: ok == _undefined || ok == null ? _instance.ok : (ok as bool),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Mutation$DeletePost$postDelete<TRes>
    implements CopyWith$Mutation$DeletePost$postDelete<TRes> {
  _CopyWithStubImpl$Mutation$DeletePost$postDelete(this._res);

  TRes _res;

  call({String? id, bool? ok, String? $__typename}) => _res;
}
