import '../../../../graphql/schema.graphql.dart';
import 'package:gql/ast.dart';

class Variables$Query$FavouritePosts {
  factory Variables$Query$FavouritePosts({
    required Input$FindFavouritePostsRequest input,
  }) => Variables$Query$FavouritePosts._({r'input': input});

  Variables$Query$FavouritePosts._(this._$data);

  factory Variables$Query$FavouritePosts.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$input = data['input'];
    result$data['input'] = Input$FindFavouritePostsRequest.fromJson(
      (l$input as Map<String, dynamic>),
    );
    return Variables$Query$FavouritePosts._(result$data);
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

  CopyWith$Variables$Query$FavouritePosts<Variables$Query$FavouritePosts>
  get copyWith => CopyWith$Variables$Query$FavouritePosts(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$FavouritePosts ||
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

abstract class CopyWith$Variables$Query$FavouritePosts<TRes> {
  factory CopyWith$Variables$Query$FavouritePosts(
    Variables$Query$FavouritePosts instance,
    TRes Function(Variables$Query$FavouritePosts) then,
  ) = _CopyWithImpl$Variables$Query$FavouritePosts;

  factory CopyWith$Variables$Query$FavouritePosts.stub(TRes res) =
      _CopyWithStubImpl$Variables$Query$FavouritePosts;

  TRes call({Input$FindFavouritePostsRequest? input});
}

class _CopyWithImpl$Variables$Query$FavouritePosts<TRes>
    implements CopyWith$Variables$Query$FavouritePosts<TRes> {
  _CopyWithImpl$Variables$Query$FavouritePosts(this._instance, this._then);

  final Variables$Query$FavouritePosts _instance;

  final TRes Function(Variables$Query$FavouritePosts) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? input = _undefined}) => _then(
    Variables$Query$FavouritePosts._({
      ..._instance._$data,
      if (input != _undefined && input != null)
        'input': (input as Input$FindFavouritePostsRequest),
    }),
  );
}

class _CopyWithStubImpl$Variables$Query$FavouritePosts<TRes>
    implements CopyWith$Variables$Query$FavouritePosts<TRes> {
  _CopyWithStubImpl$Variables$Query$FavouritePosts(this._res);

  TRes _res;

  call({Input$FindFavouritePostsRequest? input}) => _res;
}

class Query$FavouritePosts {
  Query$FavouritePosts({
    required this.favouritePosts,
    this.$__typename = 'Query',
  });

  factory Query$FavouritePosts.fromJson(Map<String, dynamic> json) {
    final l$favouritePosts = json['favouritePosts'];
    final l$$__typename = json['__typename'];
    return Query$FavouritePosts(
      favouritePosts: Query$FavouritePosts$favouritePosts.fromJson(
        (l$favouritePosts as Map<String, dynamic>),
      ),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$FavouritePosts$favouritePosts favouritePosts;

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
    if (other is! Query$FavouritePosts || runtimeType != other.runtimeType) {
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

extension UtilityExtension$Query$FavouritePosts on Query$FavouritePosts {
  CopyWith$Query$FavouritePosts<Query$FavouritePosts> get copyWith =>
      CopyWith$Query$FavouritePosts(this, (i) => i);
}

abstract class CopyWith$Query$FavouritePosts<TRes> {
  factory CopyWith$Query$FavouritePosts(
    Query$FavouritePosts instance,
    TRes Function(Query$FavouritePosts) then,
  ) = _CopyWithImpl$Query$FavouritePosts;

  factory CopyWith$Query$FavouritePosts.stub(TRes res) =
      _CopyWithStubImpl$Query$FavouritePosts;

  TRes call({
    Query$FavouritePosts$favouritePosts? favouritePosts,
    String? $__typename,
  });
  CopyWith$Query$FavouritePosts$favouritePosts<TRes> get favouritePosts;
}

class _CopyWithImpl$Query$FavouritePosts<TRes>
    implements CopyWith$Query$FavouritePosts<TRes> {
  _CopyWithImpl$Query$FavouritePosts(this._instance, this._then);

  final Query$FavouritePosts _instance;

  final TRes Function(Query$FavouritePosts) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? favouritePosts = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$FavouritePosts(
      favouritePosts: favouritePosts == _undefined || favouritePosts == null
          ? _instance.favouritePosts
          : (favouritePosts as Query$FavouritePosts$favouritePosts),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Query$FavouritePosts$favouritePosts<TRes> get favouritePosts {
    final local$favouritePosts = _instance.favouritePosts;
    return CopyWith$Query$FavouritePosts$favouritePosts(
      local$favouritePosts,
      (e) => call(favouritePosts: e),
    );
  }
}

class _CopyWithStubImpl$Query$FavouritePosts<TRes>
    implements CopyWith$Query$FavouritePosts<TRes> {
  _CopyWithStubImpl$Query$FavouritePosts(this._res);

  TRes _res;

  call({
    Query$FavouritePosts$favouritePosts? favouritePosts,
    String? $__typename,
  }) => _res;

  CopyWith$Query$FavouritePosts$favouritePosts<TRes> get favouritePosts =>
      CopyWith$Query$FavouritePosts$favouritePosts.stub(_res);
}

const documentNodeQueryFavouritePosts = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'FavouritePosts'),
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
                        name: NameNode(value: 'perPage'),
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

class Query$FavouritePosts$favouritePosts {
  Query$FavouritePosts$favouritePosts({
    this.data,
    this.pageInfo,
    this.$__typename = 'FindFavouritePostsPaginationResponse',
  });

  factory Query$FavouritePosts$favouritePosts.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$data = json['data'];
    final l$pageInfo = json['pageInfo'];
    final l$$__typename = json['__typename'];
    return Query$FavouritePosts$favouritePosts(
      data: (l$data as List<dynamic>?)
          ?.map(
            (e) => Query$FavouritePosts$favouritePosts$data.fromJson(
              (e as Map<String, dynamic>),
            ),
          )
          .toList(),
      pageInfo: l$pageInfo == null
          ? null
          : Query$FavouritePosts$favouritePosts$pageInfo.fromJson(
              (l$pageInfo as Map<String, dynamic>),
            ),
      $__typename: (l$$__typename as String),
    );
  }

  final List<Query$FavouritePosts$favouritePosts$data>? data;

  final Query$FavouritePosts$favouritePosts$pageInfo? pageInfo;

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
    if (other is! Query$FavouritePosts$favouritePosts ||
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

extension UtilityExtension$Query$FavouritePosts$favouritePosts
    on Query$FavouritePosts$favouritePosts {
  CopyWith$Query$FavouritePosts$favouritePosts<
    Query$FavouritePosts$favouritePosts
  >
  get copyWith => CopyWith$Query$FavouritePosts$favouritePosts(this, (i) => i);
}

abstract class CopyWith$Query$FavouritePosts$favouritePosts<TRes> {
  factory CopyWith$Query$FavouritePosts$favouritePosts(
    Query$FavouritePosts$favouritePosts instance,
    TRes Function(Query$FavouritePosts$favouritePosts) then,
  ) = _CopyWithImpl$Query$FavouritePosts$favouritePosts;

  factory CopyWith$Query$FavouritePosts$favouritePosts.stub(TRes res) =
      _CopyWithStubImpl$Query$FavouritePosts$favouritePosts;

  TRes call({
    List<Query$FavouritePosts$favouritePosts$data>? data,
    Query$FavouritePosts$favouritePosts$pageInfo? pageInfo,
    String? $__typename,
  });
  TRes data(
    Iterable<Query$FavouritePosts$favouritePosts$data>? Function(
      Iterable<
        CopyWith$Query$FavouritePosts$favouritePosts$data<
          Query$FavouritePosts$favouritePosts$data
        >
      >?,
    )
    _fn,
  );
  CopyWith$Query$FavouritePosts$favouritePosts$pageInfo<TRes> get pageInfo;
}

class _CopyWithImpl$Query$FavouritePosts$favouritePosts<TRes>
    implements CopyWith$Query$FavouritePosts$favouritePosts<TRes> {
  _CopyWithImpl$Query$FavouritePosts$favouritePosts(this._instance, this._then);

  final Query$FavouritePosts$favouritePosts _instance;

  final TRes Function(Query$FavouritePosts$favouritePosts) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? data = _undefined,
    Object? pageInfo = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$FavouritePosts$favouritePosts(
      data: data == _undefined
          ? _instance.data
          : (data as List<Query$FavouritePosts$favouritePosts$data>?),
      pageInfo: pageInfo == _undefined
          ? _instance.pageInfo
          : (pageInfo as Query$FavouritePosts$favouritePosts$pageInfo?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  TRes data(
    Iterable<Query$FavouritePosts$favouritePosts$data>? Function(
      Iterable<
        CopyWith$Query$FavouritePosts$favouritePosts$data<
          Query$FavouritePosts$favouritePosts$data
        >
      >?,
    )
    _fn,
  ) => call(
    data: _fn(
      _instance.data?.map(
        (e) => CopyWith$Query$FavouritePosts$favouritePosts$data(e, (i) => i),
      ),
    )?.toList(),
  );

  CopyWith$Query$FavouritePosts$favouritePosts$pageInfo<TRes> get pageInfo {
    final local$pageInfo = _instance.pageInfo;
    return local$pageInfo == null
        ? CopyWith$Query$FavouritePosts$favouritePosts$pageInfo.stub(
            _then(_instance),
          )
        : CopyWith$Query$FavouritePosts$favouritePosts$pageInfo(
            local$pageInfo,
            (e) => call(pageInfo: e),
          );
  }
}

class _CopyWithStubImpl$Query$FavouritePosts$favouritePosts<TRes>
    implements CopyWith$Query$FavouritePosts$favouritePosts<TRes> {
  _CopyWithStubImpl$Query$FavouritePosts$favouritePosts(this._res);

  TRes _res;

  call({
    List<Query$FavouritePosts$favouritePosts$data>? data,
    Query$FavouritePosts$favouritePosts$pageInfo? pageInfo,
    String? $__typename,
  }) => _res;

  data(_fn) => _res;

  CopyWith$Query$FavouritePosts$favouritePosts$pageInfo<TRes> get pageInfo =>
      CopyWith$Query$FavouritePosts$favouritePosts$pageInfo.stub(_res);
}

class Query$FavouritePosts$favouritePosts$data {
  Query$FavouritePosts$favouritePosts$data({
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

  factory Query$FavouritePosts$favouritePosts$data.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$title = json['title'];
    final l$description = json['description'];
    final l$mediaUrl = json['mediaUrl'];
    final l$likesCount = json['likesCount'];
    final l$isLiked = json['isLiked'];
    final l$createdAt = json['createdAt'];
    final l$author = json['author'];
    final l$$__typename = json['__typename'];
    return Query$FavouritePosts$favouritePosts$data(
      id: (l$id as String),
      title: (l$title as String),
      description: (l$description as String),
      mediaUrl: (l$mediaUrl as String),
      likesCount: (l$likesCount as num).toDouble(),
      isLiked: (l$isLiked as bool),
      createdAt: (l$createdAt as String),
      author: Query$FavouritePosts$favouritePosts$data$author.fromJson(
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

  final Query$FavouritePosts$favouritePosts$data$author author;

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
    if (other is! Query$FavouritePosts$favouritePosts$data ||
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

extension UtilityExtension$Query$FavouritePosts$favouritePosts$data
    on Query$FavouritePosts$favouritePosts$data {
  CopyWith$Query$FavouritePosts$favouritePosts$data<
    Query$FavouritePosts$favouritePosts$data
  >
  get copyWith =>
      CopyWith$Query$FavouritePosts$favouritePosts$data(this, (i) => i);
}

abstract class CopyWith$Query$FavouritePosts$favouritePosts$data<TRes> {
  factory CopyWith$Query$FavouritePosts$favouritePosts$data(
    Query$FavouritePosts$favouritePosts$data instance,
    TRes Function(Query$FavouritePosts$favouritePosts$data) then,
  ) = _CopyWithImpl$Query$FavouritePosts$favouritePosts$data;

  factory CopyWith$Query$FavouritePosts$favouritePosts$data.stub(TRes res) =
      _CopyWithStubImpl$Query$FavouritePosts$favouritePosts$data;

  TRes call({
    String? id,
    String? title,
    String? description,
    String? mediaUrl,
    double? likesCount,
    bool? isLiked,
    String? createdAt,
    Query$FavouritePosts$favouritePosts$data$author? author,
    String? $__typename,
  });
  CopyWith$Query$FavouritePosts$favouritePosts$data$author<TRes> get author;
}

class _CopyWithImpl$Query$FavouritePosts$favouritePosts$data<TRes>
    implements CopyWith$Query$FavouritePosts$favouritePosts$data<TRes> {
  _CopyWithImpl$Query$FavouritePosts$favouritePosts$data(
    this._instance,
    this._then,
  );

  final Query$FavouritePosts$favouritePosts$data _instance;

  final TRes Function(Query$FavouritePosts$favouritePosts$data) _then;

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
    Query$FavouritePosts$favouritePosts$data(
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
          : (author as Query$FavouritePosts$favouritePosts$data$author),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Query$FavouritePosts$favouritePosts$data$author<TRes> get author {
    final local$author = _instance.author;
    return CopyWith$Query$FavouritePosts$favouritePosts$data$author(
      local$author,
      (e) => call(author: e),
    );
  }
}

class _CopyWithStubImpl$Query$FavouritePosts$favouritePosts$data<TRes>
    implements CopyWith$Query$FavouritePosts$favouritePosts$data<TRes> {
  _CopyWithStubImpl$Query$FavouritePosts$favouritePosts$data(this._res);

  TRes _res;

  call({
    String? id,
    String? title,
    String? description,
    String? mediaUrl,
    double? likesCount,
    bool? isLiked,
    String? createdAt,
    Query$FavouritePosts$favouritePosts$data$author? author,
    String? $__typename,
  }) => _res;

  CopyWith$Query$FavouritePosts$favouritePosts$data$author<TRes> get author =>
      CopyWith$Query$FavouritePosts$favouritePosts$data$author.stub(_res);
}

class Query$FavouritePosts$favouritePosts$data$author {
  Query$FavouritePosts$favouritePosts$data$author({
    required this.id,
    this.firstName,
    this.lastName,
    this.avatarUrl,
    this.$__typename = 'UserModel',
  });

  factory Query$FavouritePosts$favouritePosts$data$author.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$firstName = json['firstName'];
    final l$lastName = json['lastName'];
    final l$avatarUrl = json['avatarUrl'];
    final l$$__typename = json['__typename'];
    return Query$FavouritePosts$favouritePosts$data$author(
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
    if (other is! Query$FavouritePosts$favouritePosts$data$author ||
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

extension UtilityExtension$Query$FavouritePosts$favouritePosts$data$author
    on Query$FavouritePosts$favouritePosts$data$author {
  CopyWith$Query$FavouritePosts$favouritePosts$data$author<
    Query$FavouritePosts$favouritePosts$data$author
  >
  get copyWith =>
      CopyWith$Query$FavouritePosts$favouritePosts$data$author(this, (i) => i);
}

abstract class CopyWith$Query$FavouritePosts$favouritePosts$data$author<TRes> {
  factory CopyWith$Query$FavouritePosts$favouritePosts$data$author(
    Query$FavouritePosts$favouritePosts$data$author instance,
    TRes Function(Query$FavouritePosts$favouritePosts$data$author) then,
  ) = _CopyWithImpl$Query$FavouritePosts$favouritePosts$data$author;

  factory CopyWith$Query$FavouritePosts$favouritePosts$data$author.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$FavouritePosts$favouritePosts$data$author;

  TRes call({
    String? id,
    String? firstName,
    String? lastName,
    String? avatarUrl,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$FavouritePosts$favouritePosts$data$author<TRes>
    implements CopyWith$Query$FavouritePosts$favouritePosts$data$author<TRes> {
  _CopyWithImpl$Query$FavouritePosts$favouritePosts$data$author(
    this._instance,
    this._then,
  );

  final Query$FavouritePosts$favouritePosts$data$author _instance;

  final TRes Function(Query$FavouritePosts$favouritePosts$data$author) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? firstName = _undefined,
    Object? lastName = _undefined,
    Object? avatarUrl = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$FavouritePosts$favouritePosts$data$author(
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

class _CopyWithStubImpl$Query$FavouritePosts$favouritePosts$data$author<TRes>
    implements CopyWith$Query$FavouritePosts$favouritePosts$data$author<TRes> {
  _CopyWithStubImpl$Query$FavouritePosts$favouritePosts$data$author(this._res);

  TRes _res;

  call({
    String? id,
    String? firstName,
    String? lastName,
    String? avatarUrl,
    String? $__typename,
  }) => _res;
}

class Query$FavouritePosts$favouritePosts$pageInfo {
  Query$FavouritePosts$favouritePosts$pageInfo({
    this.afterCursor,
    required this.count,
    required this.perPage,
    this.$__typename = 'PageAfterCursorInfo',
  });

  factory Query$FavouritePosts$favouritePosts$pageInfo.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$afterCursor = json['afterCursor'];
    final l$count = json['count'];
    final l$perPage = json['perPage'];
    final l$$__typename = json['__typename'];
    return Query$FavouritePosts$favouritePosts$pageInfo(
      afterCursor: (l$afterCursor as String?),
      count: (l$count as num).toDouble(),
      perPage: (l$perPage as num).toDouble(),
      $__typename: (l$$__typename as String),
    );
  }

  final String? afterCursor;

  final double count;

  final double perPage;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$afterCursor = afterCursor;
    _resultData['afterCursor'] = l$afterCursor;
    final l$count = count;
    _resultData['count'] = l$count;
    final l$perPage = perPage;
    _resultData['perPage'] = l$perPage;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$afterCursor = afterCursor;
    final l$count = count;
    final l$perPage = perPage;
    final l$$__typename = $__typename;
    return Object.hashAll([l$afterCursor, l$count, l$perPage, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$FavouritePosts$favouritePosts$pageInfo ||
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
    final l$perPage = perPage;
    final lOther$perPage = other.perPage;
    if (l$perPage != lOther$perPage) {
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

extension UtilityExtension$Query$FavouritePosts$favouritePosts$pageInfo
    on Query$FavouritePosts$favouritePosts$pageInfo {
  CopyWith$Query$FavouritePosts$favouritePosts$pageInfo<
    Query$FavouritePosts$favouritePosts$pageInfo
  >
  get copyWith =>
      CopyWith$Query$FavouritePosts$favouritePosts$pageInfo(this, (i) => i);
}

abstract class CopyWith$Query$FavouritePosts$favouritePosts$pageInfo<TRes> {
  factory CopyWith$Query$FavouritePosts$favouritePosts$pageInfo(
    Query$FavouritePosts$favouritePosts$pageInfo instance,
    TRes Function(Query$FavouritePosts$favouritePosts$pageInfo) then,
  ) = _CopyWithImpl$Query$FavouritePosts$favouritePosts$pageInfo;

  factory CopyWith$Query$FavouritePosts$favouritePosts$pageInfo.stub(TRes res) =
      _CopyWithStubImpl$Query$FavouritePosts$favouritePosts$pageInfo;

  TRes call({
    String? afterCursor,
    double? count,
    double? perPage,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$FavouritePosts$favouritePosts$pageInfo<TRes>
    implements CopyWith$Query$FavouritePosts$favouritePosts$pageInfo<TRes> {
  _CopyWithImpl$Query$FavouritePosts$favouritePosts$pageInfo(
    this._instance,
    this._then,
  );

  final Query$FavouritePosts$favouritePosts$pageInfo _instance;

  final TRes Function(Query$FavouritePosts$favouritePosts$pageInfo) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? afterCursor = _undefined,
    Object? count = _undefined,
    Object? perPage = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$FavouritePosts$favouritePosts$pageInfo(
      afterCursor: afterCursor == _undefined
          ? _instance.afterCursor
          : (afterCursor as String?),
      count: count == _undefined || count == null
          ? _instance.count
          : (count as double),
      perPage: perPage == _undefined || perPage == null
          ? _instance.perPage
          : (perPage as double),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$FavouritePosts$favouritePosts$pageInfo<TRes>
    implements CopyWith$Query$FavouritePosts$favouritePosts$pageInfo<TRes> {
  _CopyWithStubImpl$Query$FavouritePosts$favouritePosts$pageInfo(this._res);

  TRes _res;

  call({
    String? afterCursor,
    double? count,
    double? perPage,
    String? $__typename,
  }) => _res;
}
