import 'package:graphql_flutter/graphql_flutter.dart';
import '../../../../graphql/generated/schema.graphql.dart';

class ProfileRepository {
  final GraphQLClient _client;

  ProfileRepository(this._client);

  Future<QueryResult> updateProfile(Input$EditProfileRequest input) async {
    const String updateProfileMutation = r'''
      mutation EditProfile($input: EditProfileRequest!) {
        userEditProfile(input: $input) {
          __typename
          user {
            __typename
            id
            email
            firstName
            lastName
            middleName
            phone
            birthDate
            country
            gender
            avatarUrl
            createdAt
            updatedAt
          }
          problem {
            __typename
            ... on EmailAlreadyUsedProblem {
              __typename
              message
            }
            ... on PhoneAlreadyUsedProblem {
              __typename
              message
            }
          }
        }
      }
    ''';

    return await _client.mutate(
      MutationOptions(
        document: gql(updateProfileMutation),
        variables: {
          'input': input.toJson(),
        },
      ),
    );
  }
}
