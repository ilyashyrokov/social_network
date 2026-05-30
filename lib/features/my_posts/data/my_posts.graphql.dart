import '../../../graphql/schema.graphql.dart';
import 'package:gql/ast.dart';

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
            (e) => Query$GetMyPosts$myPosts$data.fromJson(
              (e as Map<String, dynamic>),
            ),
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

  final List<Query$GetMyPosts$myPosts$data>? data;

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
    List<Query$GetMyPosts$myPosts$data>? data,
    Query$GetMyPosts$myPosts$pageInfo? pageInfo,
    String? $__typename,
  });
  TRes data(
    Iterable<Query$GetMyPosts$myPosts$data>? Function(
      Iterable<
        CopyWith$Query$GetMyPosts$myPosts$data<Query$GetMyPosts$myPosts$data>
      >?,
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
          : (data as List<Query$GetMyPosts$myPosts$data>?),
      pageInfo: pageInfo == _undefined
          ? _instance.pageInfo
          : (pageInfo as Query$GetMyPosts$myPosts$pageInfo?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  TRes data(
    Iterable<Query$GetMyPosts$myPosts$data>? Function(
      Iterable<
        CopyWith$Query$GetMyPosts$myPosts$data<Query$GetMyPosts$myPosts$data>
      >?,
    )
    _fn,
  ) => call(
    data: _fn(
      _instance.data?.map(
        (e) => CopyWith$Query$GetMyPosts$myPosts$data(e, (i) => i),
      ),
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
    List<Query$GetMyPosts$myPosts$data>? data,
    Query$GetMyPosts$myPosts$pageInfo? pageInfo,
    String? $__typename,
  }) => _res;

  data(_fn) => _res;

  CopyWith$Query$GetMyPosts$myPosts$pageInfo<TRes> get pageInfo =>
      CopyWith$Query$GetMyPosts$myPosts$pageInfo.stub(_res);
}

class Query$GetMyPosts$myPosts$data {
  Query$GetMyPosts$myPosts$data({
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

  factory Query$GetMyPosts$myPosts$data.fromJson(Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$title = json['title'];
    final l$description = json['description'];
    final l$mediaUrl = json['mediaUrl'];
    final l$likesCount = json['likesCount'];
    final l$isLiked = json['isLiked'];
    final l$createdAt = json['createdAt'];
    final l$author = json['author'];
    final l$$__typename = json['__typename'];
    return Query$GetMyPosts$myPosts$data(
      id: (l$id as String),
      title: (l$title as String),
      description: (l$description as String),
      mediaUrl: (l$mediaUrl as String),
      likesCount: (l$likesCount as num).toDouble(),
      isLiked: (l$isLiked as bool),
      createdAt: (l$createdAt as String),
      author: Query$GetMyPosts$myPosts$data$author.fromJson(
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

  final Query$GetMyPosts$myPosts$data$author author;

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
    if (other is! Query$GetMyPosts$myPosts$data ||
        runtimeType != other.runtimeType) {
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

extension UtilityExtension$Query$GetMyPosts$myPosts$data
    on Query$GetMyPosts$myPosts$data {
  CopyWith$Query$GetMyPosts$myPosts$data<Query$GetMyPosts$myPosts$data>
  get copyWith => CopyWith$Query$GetMyPosts$myPosts$data(this, (i) => i);
}

abstract class CopyWith$Query$GetMyPosts$myPosts$data<TRes> {
  factory CopyWith$Query$GetMyPosts$myPosts$data(
    Query$GetMyPosts$myPosts$data instance,
    TRes Function(Query$GetMyPosts$myPosts$data) then,
  ) = _CopyWithImpl$Query$GetMyPosts$myPosts$data;

  factory CopyWith$Query$GetMyPosts$myPosts$data.stub(TRes res) =
      _CopyWithStubImpl$Query$GetMyPosts$myPosts$data;

  TRes call({
    String? id,
    String? title,
    String? description,
    String? mediaUrl,
    double? likesCount,
    bool? isLiked,
    String? createdAt,
    Query$GetMyPosts$myPosts$data$author? author,
    String? $__typename,
  });
  CopyWith$Query$GetMyPosts$myPosts$data$author<TRes> get author;
}

class _CopyWithImpl$Query$GetMyPosts$myPosts$data<TRes>
    implements CopyWith$Query$GetMyPosts$myPosts$data<TRes> {
  _CopyWithImpl$Query$GetMyPosts$myPosts$data(this._instance, this._then);

  final Query$GetMyPosts$myPosts$data _instance;

  final TRes Function(Query$GetMyPosts$myPosts$data) _then;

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
    Query$GetMyPosts$myPosts$data(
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
          : (author as Query$GetMyPosts$myPosts$data$author),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Query$GetMyPosts$myPosts$data$author<TRes> get author {
    final local$author = _instance.author;
    return CopyWith$Query$GetMyPosts$myPosts$data$author(
      local$author,
      (e) => call(author: e),
    );
  }
}

class _CopyWithStubImpl$Query$GetMyPosts$myPosts$data<TRes>
    implements CopyWith$Query$GetMyPosts$myPosts$data<TRes> {
  _CopyWithStubImpl$Query$GetMyPosts$myPosts$data(this._res);

  TRes _res;

  call({
    String? id,
    String? title,
    String? description,
    String? mediaUrl,
    double? likesCount,
    bool? isLiked,
    String? createdAt,
    Query$GetMyPosts$myPosts$data$author? author,
    String? $__typename,
  }) => _res;

  CopyWith$Query$GetMyPosts$myPosts$data$author<TRes> get author =>
      CopyWith$Query$GetMyPosts$myPosts$data$author.stub(_res);
}

class Query$GetMyPosts$myPosts$data$author {
  Query$GetMyPosts$myPosts$data$author({
    required this.id,
    this.firstName,
    this.lastName,
    this.avatarUrl,
    this.$__typename = 'UserModel',
  });

  factory Query$GetMyPosts$myPosts$data$author.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$firstName = json['firstName'];
    final l$lastName = json['lastName'];
    final l$avatarUrl = json['avatarUrl'];
    final l$$__typename = json['__typename'];
    return Query$GetMyPosts$myPosts$data$author(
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
    if (other is! Query$GetMyPosts$myPosts$data$author ||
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

extension UtilityExtension$Query$GetMyPosts$myPosts$data$author
    on Query$GetMyPosts$myPosts$data$author {
  CopyWith$Query$GetMyPosts$myPosts$data$author<
    Query$GetMyPosts$myPosts$data$author
  >
  get copyWith => CopyWith$Query$GetMyPosts$myPosts$data$author(this, (i) => i);
}

abstract class CopyWith$Query$GetMyPosts$myPosts$data$author<TRes> {
  factory CopyWith$Query$GetMyPosts$myPosts$data$author(
    Query$GetMyPosts$myPosts$data$author instance,
    TRes Function(Query$GetMyPosts$myPosts$data$author) then,
  ) = _CopyWithImpl$Query$GetMyPosts$myPosts$data$author;

  factory CopyWith$Query$GetMyPosts$myPosts$data$author.stub(TRes res) =
      _CopyWithStubImpl$Query$GetMyPosts$myPosts$data$author;

  TRes call({
    String? id,
    String? firstName,
    String? lastName,
    String? avatarUrl,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$GetMyPosts$myPosts$data$author<TRes>
    implements CopyWith$Query$GetMyPosts$myPosts$data$author<TRes> {
  _CopyWithImpl$Query$GetMyPosts$myPosts$data$author(
    this._instance,
    this._then,
  );

  final Query$GetMyPosts$myPosts$data$author _instance;

  final TRes Function(Query$GetMyPosts$myPosts$data$author) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? firstName = _undefined,
    Object? lastName = _undefined,
    Object? avatarUrl = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetMyPosts$myPosts$data$author(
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

class _CopyWithStubImpl$Query$GetMyPosts$myPosts$data$author<TRes>
    implements CopyWith$Query$GetMyPosts$myPosts$data$author<TRes> {
  _CopyWithStubImpl$Query$GetMyPosts$myPosts$data$author(this._res);

  TRes _res;

  call({
    String? id,
    String? firstName,
    String? lastName,
    String? avatarUrl,
    String? $__typename,
  }) => _res;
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
