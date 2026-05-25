import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

class GraphqlClient {
  // 'https://internship-social-media.purrweb.net/graphql';

  static final HttpLink httpLink = HttpLink(
    'https://internship-social-media.purrweb.net/graphql',
  );
  static String? token;

  static final authLink = AuthLink(
    getToken: () async {
      const storage = FlutterSecureStorage();
      final token = await storage.read(key: 'auth_token');
      return token != null ? 'Bearer $token' : null;
    },
  );
  static Link link = authLink.concat(httpLink);

  static GraphQLClient client = GraphQLClient(
    cache: GraphQLCache(),
    link: link,
  );
}
