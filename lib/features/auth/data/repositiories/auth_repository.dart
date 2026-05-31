import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

import '../../../../graphql/schema.graphql.dart';
import '../auth_mutations.graphql.graphql.dart';
import '../auth_queries.graphql.graphql.dart';

class AuthRepository {
  final GraphQLClient _client;
  final _storage = const FlutterSecureStorage();

  AuthRepository(this._client);

  Future<String?> login(String email, String password) async {
    final result = await _client.mutate(
      MutationOptions(
        document: documentNodeMutationSignIn,
        variables: Variables$Mutation$SignIn(
          input: Input$SignInRequest(email: email, password: password),
        ).toJson(),
        parserFn: (data) => Mutation$SignIn.fromJson(data),
      ),
    );

    if (result.hasException) throw result.exception!;

    final response = result.parsedData?.userSignIn;
    if (response?.problem != null) throw Exception(response?.problem?.message);

    final token = response?.token;
    if (token != null) {
      await _storage.write(key: 'auth_token', value: token);
    }
    return token;
  }

  Future<String?> signUp({
    required String email,
    required String password,
    required String passwordConfirm,
  }) async {
    final result = await _client.mutate(
      MutationOptions(
        document: documentNodeMutationSignUp,
        variables: Variables$Mutation$SignUp(
          input: Input$SignUpRequest(
            email: email,
            password: password,
            passwordConfirm: passwordConfirm,
          ),
        ).toJson(),
        parserFn: (data) => Mutation$SignUp.fromJson(data),
      ),
    );

    if (result.hasException) throw result.exception!;

    final response = result.parsedData?.userSignUp;
    if (response?.problem != null) throw Exception(response?.problem?.message);

    final token = response?.token;
    if (token != null) {
      await _storage.write(key: 'auth_token', value: token);
    }
    return token;
  }

  Future<Query$userMe$userMe?> getCurrentUser() async {
    final result = await _client.query(
      QueryOptions(
        document: documentNodeQueryuserMe,
        fetchPolicy: FetchPolicy.networkOnly,
        parserFn: (data) => Query$userMe.fromJson(data),
      ),
    );

    if (result.hasException) {
      final isAuthError = result.exception?.graphqlErrors.any(
        (e) => e.extensions?['code'] == 'UNAUTHENTICATED' || e.message.contains('token'),
      ) ?? false;
      
      if (isAuthError) {
        await logout(); // Сразу удаляем плохой токен
        return null;
      }
      // Если это ошибка сети, а не авторизации, лучше вернуть null или пробросить ошибку
      return null;
    }

    return result.parsedData?.userMe;
  }

  Future<void> logout() async {
    await _storage.delete(key: 'auth_token');
  }

  Future<String?> getToken() async => await _storage.read(key: 'auth_token');
}
