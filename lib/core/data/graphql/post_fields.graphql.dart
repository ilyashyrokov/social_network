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
